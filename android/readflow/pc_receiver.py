#!/usr/bin/env python3
"""ReadFlow PC push receiver. Start before using the test APK.
ADB: adb reverse tcp:8765 tcp:8765
Python: python pc_receiver.py --dest Z:\ReadFlow
Only binds to IPv4 loopback; no polling and no device-side deletion here.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import socketserver
import struct
import tempfile
import threading

ID = re.compile(r"[1-9][0-9]{0,9}\Z")
CHUNK = 1024 * 1024
MAX_FILE = 32 * 1024**3
LOCKS = [threading.Lock() for _ in range(257)]

def read_exact(stream, n):
    data = bytearray()
    while len(data) < n:
        chunk = stream.read(n - len(data))
        if not chunk:
            raise EOFError("connection closed")
        data.extend(chunk)
    return bytes(data)

def number(stream, fmt):
    return struct.unpack(fmt, read_exact(stream, struct.calcsize(fmt)))[0]

def ascii_field(stream):
    n = number(stream, ">H")
    if not 0 < n <= 128:
        raise ValueError("invalid field length")
    return read_exact(stream, n).decode("ascii")

def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(CHUNK), b""):
            h.update(chunk)
    return h.digest()

def check_manifest(directory, exam, names):
    marker = json.loads((directory / "complete.json").read_text(encoding="utf-8"))
    if str(marker["examNo"]) != exam or not isinstance(marker["pdf"], bool):
        raise ValueError("invalid completion marker")
    expected = {exam + ".json": marker["jsonBytes"],
                exam + ".questions.json": marker["questionBytes"]}
    if marker["pdf"]:
        expected[exam + ".pdf"] = marker["pdfBytes"]
    if names != set(expected) | {"complete.json"}:
        raise ValueError("unexpected file set")
    for name, size in expected.items():
        if type(size) is not int or size <= 0 or (directory / name).stat().st_size != size:
            raise ValueError("manifest size mismatch: " + name)
    if marker["pdf"]:
        with (directory / (exam + ".pdf")).open("rb") as f:
            if f.read(5) != b"%PDF-":
                raise ValueError("invalid PDF header")

class Handler(socketserver.StreamRequestHandler):
    def handle(self):
        self.connection.settimeout(120)
        staging = None
        exam = "?"
        try:
            if read_exact(self.rfile, 4) != b"RF01":
                raise ValueError("bad protocol")
            exam = ascii_field(self.rfile)
            if not ID.fullmatch(exam) or int(exam) > 2147483647:
                raise ValueError("invalid exam ID")
            count = number(self.rfile, ">I")
            if count not in (3, 4):
                raise ValueError("invalid file count")
            allowed = {exam+".pdf", exam+".json", exam+".questions.json", "complete.json"}
            dest = self.server.dest
            staging = Path(tempfile.mkdtemp(prefix=".rf-" + exam + "-", dir=dest))
            hashes = {}
            for _ in range(count):
                name = ascii_field(self.rfile)
                size = number(self.rfile, ">Q")
                if name not in allowed or name in hashes or not 0 < size <= MAX_FILE:
                    raise ValueError("invalid file name or size")
                if shutil.disk_usage(dest).free < size:
                    raise OSError("insufficient destination space")
                path = staging / name
                h = hashlib.sha256()
                with path.open("xb") as f:
                    remaining = size
                    while remaining:
                        chunk = read_exact(self.rfile, min(CHUNK, remaining))
                        f.write(chunk)
                        h.update(chunk)
                        remaining -= len(chunk)
                    f.flush()
                    os.fsync(f.fileno())
                expected = read_exact(self.rfile, 32)
                if h.digest() != expected or digest(path) != expected:
                    raise ValueError("SHA256 mismatch: " + name)
                hashes[name] = expected
            check_manifest(staging, exam, set(hashes))
            with LOCKS[int(exam) % len(LOCKS)]:
                target = dest / exam
                if target.is_symlink() or (target.exists() and not target.is_dir()):
                    raise ValueError("unsafe destination")
                if not target.exists():
                    os.rename(staging, target)
                    staging = None
                else:
                    # Do not overwrite a different backup; idempotent retry or
                    # fill missing files only. Check all conflicts before moving.
                    for name, expected in hashes.items():
                        p = target / name
                        if p.is_symlink() or (p.exists() and
                            (not p.is_file() or digest(p) != expected)):
                            raise ValueError("existing backup differs: " + name)
                    for name in sorted(hashes, key=lambda n: n == "complete.json"):
                        p = target / name
                        if not p.exists():
                            os.rename(staging / name, p)
                for name, expected in hashes.items():
                    if digest(target / name) != expected:
                        raise ValueError("final verification failed: " + name)
                check_manifest(target, exam, set(hashes))
            self.wfile.write(b"\x01")
            self.wfile.flush()
            print("PC_SAVED", exam, sum((target / n).stat().st_size for n in hashes), flush=True)
        except Exception as exc:
            print("FAILED", exam, repr(exc), flush=True)
            try:
                self.wfile.write(b"\x00")
                self.wfile.flush()
            except OSError:
                pass
        finally:
            if staging is not None:
                shutil.rmtree(staging, ignore_errors=True)

class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--dest", default=r"Z:\ReadFlow")
    p.add_argument("--port", type=int, default=8765)
    args = p.parse_args()
    dest = Path(args.dest)
    if not dest.is_absolute() or not dest.parent.exists():
        p.error("destination parent does not exist; check the external drive")
    dest.mkdir(exist_ok=True)
    with Server(("127.0.0.1", args.port), Handler) as server:
        server.dest = dest.resolve()
        print("LISTEN", server.server_address, "DEST", server.dest, flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass

if __name__ == "__main__":
    main()
