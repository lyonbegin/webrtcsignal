#!/usr/bin/env python3
"""Scribd PC receiver v2. Existing APK/SC01/ADB port 8765 unchanged."""
import argparse
import hashlib
import logging
import os
from pathlib import Path
import socket
import socketserver
import struct
import sys
import tempfile
import threading
import time

VERSION = "Scribd-PC-Receiver-2"
LOCKS = [threading.Lock() for _ in range(257)]
MAX_FILE = 32 * 1024**3
LOG = logging.getLogger("scribd_receiver")
LOG.setLevel(logging.INFO)
LOG.addHandler(logging.NullHandler())

def report(event, **fields):
    text = event + " " + " ".join(f"{key}={value!r}" for key, value in fields.items())
    # A closed console must never convert a successful file commit into a NACK.
    try:
        LOG.info(text)
    except Exception:
        pass

def read_exact(stream, count):
    result = bytearray()
    while len(result) < count:
        chunk = stream.read(count - len(result))
        if not chunk:
            raise EOFError(f"peer closed: expected={count}, received={len(result)}")
        result.extend(chunk)
    return bytes(result)

def retry_io(operation):
    # Windows antivirus/indexing can briefly lock a newly written file.
    for attempt in range(5):
        try:
            return operation()
        except PermissionError:
            if attempt == 4:
                raise
            time.sleep(0.1 * (2 ** attempt))

def digest(path):
    def read():
        result = hashlib.sha256()
        with path.open("rb") as source:
            for chunk in iter(lambda: source.read(1024 * 1024), b""):
                result.update(chunk)
        return result.digest()
    return retry_io(read)

def verify(path, size, expected):
    if path.is_symlink() or not path.is_file():
        raise ValueError("destination is not a regular file")
    if path.stat().st_size != size or digest(path) != expected:
        raise ValueError("existing PDF differs; existing file preserved")

class Handler(socketserver.StreamRequestHandler):
    def handle(self):
        self.connection.settimeout(120)
        part = None
        document = 0
        received_bytes = 0
        stage = "HEADER"
        started = time.monotonic()
        report("CONNECT", peer=self.client_address, version=VERSION)
        try:
            magic = read_exact(self.rfile, 4)
            if magic != b"SC01":
                raise ValueError(f"protocol mismatch: expected SC01, received {magic!r}")
            stage = "METADATA"
            document, size = struct.unpack(">IQ", read_exact(self.rfile, 12))
            if not 0 < document <= 2147483647 or not 5 <= size <= MAX_FILE:
                raise ValueError(f"invalid metadata: document={document}, size={size}")
            dest = self.server.dest
            report("RECEIVE_BEGIN", document=document, bytes=size, dest=str(dest))
            stage = "CREATE_TEMP"
            fd, name = tempfile.mkstemp(prefix=f".scribd-{document}-", suffix=".part", dir=dest)
            part = Path(name)
            received = hashlib.sha256()
            header = bytearray()
            stage = "WRITE_PDF"
            last_report = time.monotonic()
            with os.fdopen(fd, "wb") as output:
                remaining = size
                while remaining:
                    chunk = read_exact(self.rfile, min(1024 * 1024, remaining))
                    if len(header) < 5:
                        header.extend(chunk[:5-len(header)])
                    output.write(chunk)
                    received.update(chunk)
                    remaining -= len(chunk)
                    received_bytes += len(chunk)
                    if time.monotonic() - last_report >= 2:
                        report("RECEIVING", document=document, received=received_bytes, total=size)
                        last_report = time.monotonic()
                output.flush()
                os.fsync(output.fileno())
            stage = "READ_HASH"
            expected = read_exact(self.rfile, 32)
            stage = "VERIFY_TEMP"
            if received.digest() != expected or digest(part) != expected:
                raise ValueError("SHA256 mismatch")
            if bytes(header) != b"%PDF-":
                raise ValueError("PDF header missing")
            target = dest / f"{document}.pdf"
            stage = "COMMIT_PDF"
            with LOCKS[document % len(LOCKS)]:
                if target.is_symlink():
                    raise ValueError("destination is a symbolic link")
                if target.exists():
                    verify(target, size, expected)
                    report("ALREADY_SAVED", document=document, path=str(target))
                else:
                    try:
                        retry_io(lambda: os.rename(part, target))
                        part = None
                    except FileExistsError:
                        verify(target, size, expected)
                    if os.name != "nt":
                        directory_fd = os.open(dest, os.O_RDONLY)
                        try:
                            os.fsync(directory_fd)
                        finally:
                            os.close(directory_fd)
                verify(target, size, expected)
            stage = "SEND_ACK"
            # Exact existing APK contract: byte 1 followed by the 32-byte SHA256.
            self.connection.sendall(b"\x01" + expected)
            report("PC_SAVED", document=document, bytes=size, path=str(target),
                   seconds=round(time.monotonic()-started, 3))
        except Exception as error:
            report("FAILED", document=document, stage=stage, received=received_bytes,
                   error=type(error).__name__, detail=str(error),
                   winerror=getattr(error, "winerror", None))
            try:
                # Do not append text: existing APK expects this one-byte failure reply.
                self.connection.sendall(b"\x00")
            except OSError:
                pass
        finally:
            if part is not None:
                try:
                    retry_io(lambda: part.unlink(missing_ok=True))
                except OSError as error:
                    report("TEMP_CLEANUP_FAILED", path=str(part), detail=str(error))

class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True

def configure_logging(path):
    formatter = logging.Formatter("%(asctime)s %(message)s", "%Y-%m-%d %H:%M:%S")
    file_handler = logging.FileHandler(path, encoding="utf-8")
    file_handler.setFormatter(formatter)
    console = logging.StreamHandler(sys.stdout)
    console.setFormatter(formatter)
    LOG.handlers.clear()
    LOG.addHandler(file_handler)
    LOG.addHandler(console)
    # logging itself must not dump internal tracebacks when a launcher closes stdout.
    logging.raiseExceptions = False

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dest", default=r"D:\Scribd")
    parser.add_argument("--port", type=int, default=8765)
    args = parser.parse_args()
    dest = Path(args.dest)
    if not dest.is_absolute() or not dest.parent.is_dir():
        parser.error("destination parent does not exist; check D: drive")
    try:
        dest.mkdir(exist_ok=True)
        configure_logging(dest / "scribd_receiver.log")
        # Verify actual write and fsync access before advertising readiness.
        fd, name = tempfile.mkstemp(prefix=".scribd-write-check-", dir=dest)
        try:
            with os.fdopen(fd, "wb") as check:
                check.write(b"Scribd receiver write check")
                check.flush()
                os.fsync(check.fileno())
        finally:
            Path(name).unlink(missing_ok=True)
        report("START", version=VERSION, pid=os.getpid(), script=str(Path(__file__).resolve()),
               python=sys.version.split()[0], dest=str(dest.resolve()))
        server = Server(("127.0.0.1", args.port), Handler)
    except Exception as error:
        report("START_FAILED", detail=str(error))
        parser.error(f"receiver could not start: {error}")
    with server:
        server.dest = dest.resolve()
        report("LISTEN", address=f"127.0.0.1:{args.port}", dest=str(server.dest),
               protocol="SC01", log=str(server.dest / "scribd_receiver.log"))
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            report("STOP")

if __name__ == "__main__":
    main()
