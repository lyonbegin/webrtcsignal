import concurrent.futures
import hashlib
import importlib.util
import os
from pathlib import Path
import socket
import struct
import subprocess
import tempfile
import threading
import unittest
from unittest.mock import patch

MODULE = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("receiver", MODULE / "pc_receiver.py")
receiver = importlib.util.module_from_spec(spec)
spec.loader.exec_module(receiver)
PAYLOAD = b"%PDF-1.7\n" + bytes(range(256)) * 8192 + b"\n%%EOF\n"

class TransferTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.temp = tempfile.TemporaryDirectory()
        cls.root = Path(cls.temp.name)
        cls.dest = cls.root / "received"
        cls.dest.mkdir()
        cls.pdf = cls.root / "source.pdf"
        cls.pdf.write_bytes(PAYLOAD)
        cls.server = receiver.Server(("127.0.0.1", 0), receiver.Handler)
        cls.server.dest = cls.dest
        cls.port = cls.server.server_address[1]
        cls.thread = threading.Thread(target=cls.server.serve_forever, daemon=True)
        cls.thread.start()

    @classmethod
    def tearDownClass(cls):
        cls.server.shutdown()
        cls.server.server_close()
        cls.thread.join()
        cls.temp.cleanup()

    def java(self, doc, port=None, timeout=5000):
        return subprocess.run([os.environ.get("JAVA", "java"), "-cp", os.environ["PC_TEST_CLASSES"],
            "com.hitel.scribdlocal.PcWireProbe", str(doc), str(self.pdf), str(port or self.port), str(timeout)],
            capture_output=True, text=True, timeout=15)

    def send(self, doc, payload=PAYLOAD, hash_override=None, prefix=b"SC01", read_ack=True):
        with socket.create_connection(("127.0.0.1", self.port), timeout=5) as connection:
            connection.sendall(prefix + struct.pack(">IQ", doc, len(payload)) + payload +
                (hash_override if hash_override is not None else hashlib.sha256(payload).digest()))
            if not read_ack:
                return
            with connection.makefile("rb") as stream:
                ack = stream.read(1)
                if ack == b"\x01":
                    return ack + receiver.read_exact(stream, 32)
                return ack

    def test_01_real_java_sender(self):
        result = self.java(101)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout.strip(), hashlib.sha256(PAYLOAD).hexdigest())
        self.assertEqual((self.dest / "101.pdf").read_bytes(), PAYLOAD)

    def test_02_duplicate_ack_loss(self):
        self.send(102, read_ack=False)
        result = self.java(102)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual((self.dest / "102.pdf").read_bytes(), PAYLOAD)
        self.assertEqual(len(list(self.dest.glob("102.pdf"))), 1)

    def test_03_hash_mismatch_not_published(self):
        self.assertEqual(self.send(103, hash_override=b"\0" * 32), b"\0")
        self.assertFalse((self.dest / "103.pdf").exists())

    def test_04_not_pdf_rejected(self):
        self.assertEqual(self.send(104, payload=b"not a PDF file"), b"\0")
        self.assertFalse((self.dest / "104.pdf").exists())

    def test_05_conflicting_file_preserved(self):
        old = b"%PDF-1.4\nprevious valid backup"
        (self.dest / "105.pdf").write_bytes(old)
        self.assertEqual(self.send(105), b"\0")
        self.assertEqual((self.dest / "105.pdf").read_bytes(), old)

    def test_06_truncated_stream_retry(self):
        with socket.create_connection(("127.0.0.1", self.port), timeout=5) as connection:
            connection.sendall(b"SC01" + struct.pack(">IQ", 106, len(PAYLOAD)) + PAYLOAD[:500])
            connection.shutdown(socket.SHUT_WR)
            self.assertEqual(connection.recv(1), b"\0")
        self.assertFalse((self.dest / "106.pdf").exists())
        self.assertEqual(self.java(106).returncode, 0)

    def test_07_concurrent_duplicate(self):
        with concurrent.futures.ThreadPoolExecutor(max_workers=5) as pool:
            results = list(pool.map(lambda _: self.send(107), range(5)))
        self.assertTrue(all(r == b"\x01" + hashlib.sha256(PAYLOAD).digest() for r in results))
        self.assertEqual((self.dest / "107.pdf").read_bytes(), PAYLOAD)

    def fake_receiver(self, behavior):
        listener = socket.socket()
        listener.bind(("127.0.0.1", 0))
        listener.listen()
        port = listener.getsockname()[1]
        def serve():
            try:
                conn, _ = listener.accept()
                with conn:
                    conn.settimeout(3)
                    with conn.makefile("rb") as stream:
                        receiver.read_exact(stream, 16 + len(PAYLOAD) + 32)
                        behavior(conn)
            finally:
                listener.close()
        thread = threading.Thread(target=serve, daemon=True)
        thread.start()
        return port, thread

    def test_08_wrong_ack_hash(self):
        port, thread = self.fake_receiver(lambda conn: conn.sendall(b"\x01" + b"\0" * 32))
        result = self.java(108, port)
        thread.join(5)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("PC_ACK_HASH_MISMATCH", result.stderr)

    def test_09_missing_ack_not_success(self):
        port, thread = self.fake_receiver(lambda conn: None)
        result = self.java(109, port)
        thread.join(5)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("PC_ACK_NOT_RECEIVED", result.stderr)

    def test_10_overall_deadline(self):
        release = threading.Event()
        port, thread = self.fake_receiver(lambda conn: release.wait(3))
        try:
            result = self.java(110, port, 500)
            self.assertNotEqual(result.returncode, 0)
        finally:
            release.set()
            thread.join(5)


    def test_11_large_pdf_real_log_size(self):
        large = b"%PDF-" + b"x" * (16205859 - 5)
        self.assertEqual(self.send(111, payload=large), b"\x01" + hashlib.sha256(large).digest())
        self.assertEqual((self.dest / "111.pdf").stat().st_size, 16205859)

    def test_12_transient_windows_file_lock(self):
        calls = []
        def operation():
            calls.append(1)
            if len(calls) < 3:
                raise PermissionError("temporary file lock")
            return "ok"
        with patch.object(receiver.time, "sleep"):
            self.assertEqual(receiver.retry_io(operation), "ok")
        self.assertEqual(len(calls), 3)

    def test_13_persistent_error_has_stage_log(self):
        log = self.root / "receiver-test.log"
        previous = receiver.LOG.handlers[:]
        try:
            receiver.configure_logging(log)
            self.assertEqual(self.send(113, hash_override=b"\0" * 32), b"\0")
            text = log.read_text(encoding="utf-8")
            self.assertIn("CONNECT", text)
            self.assertIn("RECEIVE_BEGIN", text)
            self.assertIn("VERIFY_TEMP", text)
            self.assertIn("SHA256 mismatch", text)
        finally:
            for handler in receiver.LOG.handlers:
                handler.close()
            receiver.LOG.handlers[:] = previous

    def test_14_nack_distinguished(self):
        port, thread = self.fake_receiver(lambda conn: conn.sendall(b"\x00"))
        result = self.java(114, port)
        thread.join(5)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("PC_NACK", result.stderr)

    def test_15_invalid_status(self):
        port, thread = self.fake_receiver(lambda conn: conn.sendall(b"\x02"))
        result = self.java(115, port)
        thread.join(5)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("PC_ACK_INVALID_STATUS", result.stderr)

    def test_16_truncated_ack_hash(self):
        port, thread = self.fake_receiver(lambda conn: conn.sendall(b"\x01abc"))
        result = self.java(116, port)
        thread.join(5)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("PC_ACK_TRUNCATED", result.stderr)

    def test_17_usb_reverse_restore(self):
        stop = threading.Event()
        from types import SimpleNamespace
        calls = []
        def run(args, **kwargs):
            calls.append(args)
            if args[-1] == "get-state":
                return SimpleNamespace(returncode=0,stdout="device\n",stderr="")
            if args[-1] == "--list":
                return SimpleNamespace(returncode=0,stdout="",stderr="")
            stop.set()
            return SimpleNamespace(returncode=0,stdout="",stderr="")
        with patch.object(receiver.subprocess, "run", side_effect=run):
            receiver.adb_monitor("adb", "test-device", 8765, stop)
        self.assertEqual(calls[-1], ["adb","-s","test-device","reverse","tcp:8765","tcp:8765"])

if __name__ == "__main__":
    unittest.main(verbosity=2)
