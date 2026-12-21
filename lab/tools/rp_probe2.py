"""Measure Rapport TCP 49152 accept behavior and try first-frame variants.

For each payload: connect, send immediately, then read until EOF/timeout.
A control case sends nothing and records time-to-EOF.
"""
import plistlib
import socket
import struct
import sys
import time

HOST = sys.argv[1] if len(sys.argv) > 1 else "192.168.8.102"
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 49152


def attempt(tag, payload, wait=3.0):
    t0 = time.time()
    try:
        s = socket.create_connection((HOST, PORT), timeout=4)
    except OSError as e:
        print(f"[{tag}] connect failed: {e}")
        return
    s.settimeout(wait)
    sent = None
    if payload is not None:
        try:
            s.sendall(payload)
            sent = time.time() - t0
        except OSError as e:
            print(f"[{tag}] send failed after {time.time()-t0:.3f}s: {e}")
    chunks = []
    closed_at = None
    try:
        while True:
            b = s.recv(4096)
            if not b:
                closed_at = time.time() - t0
                break
            chunks.append(b)
    except socket.timeout:
        pass
    except OSError as e:
        chunks.append(f"<{e}>".encode())
    finally:
        s.close()
    out = b"".join(chunks)
    print(f"[{tag}] connect={t0 and ''}sent={sent} firstbyte={time.time()-t0:.3f}s "
          f"closed={closed_at} got={len(out)}B {out[:120]!r}")
    if out:
        print(f"[{tag}] hex={out[:120].hex()}")


def main():
    bplist_empty = plistlib.dumps({}, fmt=plistlib.FMT_BINARY)
    bplist_ver = plistlib.dumps({"rpve": 1, "rpfl": 0}, fmt=plistlib.FMT_BINARY)
    cases = (
        ("control-none", None),
        ("be-len0", struct.pack(">I", 0)),
        ("be-len2-{}", struct.pack(">I", 2) + b"{}"),
        ("be-len16-zeros", struct.pack(">I", 16) + b"\0" * 16),
        ("be-ping", struct.pack(">I", 4) + b"ping"),
        ("be-bplist-empty", struct.pack(">I", len(bplist_empty)) + bplist_empty),
        ("be-bplist-ver", struct.pack(">I", len(bplist_ver)) + bplist_ver),
        ("le-len2-{}", struct.pack("<I", 2) + b"{}"),
        ("raw-bplist", bplist_ver),
        ("http", b"GET / HTTP/1.0\r\n\r\n"),
    )
    for tag, payload in cases:
        attempt(tag, payload)


if __name__ == "__main__":
    main()
