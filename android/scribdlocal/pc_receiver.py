#!/usr/bin/env python3
"""Scribd PDF receiver: adb reverse tcp:8765 tcp:8765; default D:\\Scribd."""
import argparse
import hashlib
import os
from pathlib import Path
import socketserver
import struct
import tempfile
import threading

LOCKS = [threading.Lock() for _ in range(257)]
MAX_FILE = 32 * 1024**3

def read_exact(stream, count):
    result = bytearray()
    while len(result) < count:
        chunk = stream.read(count - len(result))
        if not chunk:
            raise EOFError("connection closed")
        result.extend(chunk)
    return bytes(result)

def digest(path):
    result = hashlib.sha256()
    with path.open("rb") as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b""):
            result.update(chunk)
    return result.digest()

class Handler(socketserver.StreamRequestHandler):
    def handle(self):
        self.connection.settimeout(120)
        part = None
        document = 0
        try:
            if read_exact(self.rfile, 4) != b"SC01":
                raise ValueError("Scribd protocol required (SC01)")
            document, size = struct.unpack(">IQ", read_exact(self.rfile, 12))
            if not 0 < document <= 2147483647 or not 5 <= size <= MAX_FILE:
                raise ValueError("invalid document ID or length")
            dest = self.server.dest
            fd, name = tempfile.mkstemp(prefix=f".scribd-{document}-", suffix=".part", dir=dest)
            part = Path(name)
            received = hashlib.sha256()
            with os.fdopen(fd, "wb") as output:
                remaining = size
                while remaining:
                    chunk = read_exact(self.rfile, min(1024 * 1024, remaining))
                    output.write(chunk)
                    received.update(chunk)
                    remaining -= len(chunk)
                output.flush()
                os.fsync(output.fileno())
            expected = read_exact(self.rfile, 32)
            if received.digest() != expected or digest(part) != expected:
                raise ValueError("SHA256 mismatch")
            with part.open("rb") as pdf:
                if pdf.read(5) != b"%PDF-":
                    raise ValueError("PDF header missing")
            target = dest / f"{document}.pdf"
            with LOCKS[document % len(LOCKS)]:
                if target.is_symlink():
                    raise ValueError("destination is a symbolic link")
                if target.exists():
                    if not target.is_file() or target.stat().st_size != size or digest(target) != expected:
                        raise ValueError("existing PDF differs; preserved existing file")
                else:
                    os.rename(part, target)
                    part = None
                    if os.name != "nt":
                        directory_fd = os.open(dest, os.O_RDONLY)
                        try:
                            os.fsync(directory_fd)
                        finally:
                            os.close(directory_fd)
                if target.stat().st_size != size or digest(target) != expected:
                    raise ValueError("final file verification failed")
            self.wfile.write(b"\x01" + expected)
            self.wfile.flush()
            print(f"PC_SAVED {document} {size} {target}", flush=True)
        except Exception as error:
            print(f"FAILED {document} {error!r}", flush=True)
            try:
                self.wfile.write(b"\x00")
                self.wfile.flush()
            except OSError:
                pass
        finally:
            if part is not None:
                part.unlink(missing_ok=True)

class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dest", default=r"D:\Scribd")
    parser.add_argument("--port", type=int, default=8765)
    args = parser.parse_args()
    dest = Path(args.dest)
    if not dest.is_absolute() or not dest.parent.is_dir():
        parser.error("destination parent does not exist; check D: drive")
    dest.mkdir(exist_ok=True)
    try:
        server = Server(("127.0.0.1", args.port), Handler)
    except OSError as error:
        parser.error(f"cannot listen on {args.port}; close the previous receiver first: {error}")
    with server:
        server.dest = dest.resolve()
        print(f"LISTEN 127.0.0.1:{args.port} DEST {server.dest}", flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass

if __name__ == "__main__":
    main()
