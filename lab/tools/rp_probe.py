"""Non-destructive Rapport TCP 49152 handshake probe.

Phases:
 1. connect, wait for server greeting
 2. send 4-byte BE zero-length frame
 3. send 4-byte BE length 2 + b"{}"
 4. send 4-byte BE length 5 + b"hello"
 5. send 8-byte LE length 0
Each phase prints raw bytes read.
"""
import socket
import struct
import sys
import time

HOST = sys.argv[1] if len(sys.argv) > 1 else "192.168.8.102"
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 49152


def rd(s, wait=2.0):
    s.settimeout(wait)
    chunks = []
    end = time.time() + wait
    while time.time() < end:
        try:
            b = s.recv(4096)
        except socket.timeout:
            break
        if not b:
            chunks.append(b"<EOF>")
            break
        chunks.append(b)
        end = time.time() + 0.4
    return b"".join(chunks)


def show(tag, data):
    print(f"[{tag}] {len(data)} bytes: {data[:160].hex()}")
    print(f"[{tag}] ascii: {data[:160]!r}")


with socket.create_connection((HOST, PORT), timeout=5) as s:
    show("greeting", rd(s, 3.0))

with socket.create_connection((HOST, PORT), timeout=5) as s:
    s.sendall(struct.pack(">I", 0))
    show("be-zero", rd(s, 2.5))

with socket.create_connection((HOST, PORT), timeout=5) as s:
    s.sendall(struct.pack(">I", 2) + b"{}")
    show("be-{}", rd(s, 2.5))

with socket.create_connection((HOST, PORT), timeout=5) as s:
    s.sendall(struct.pack(">I", 5) + b"hello")
    show("be-hello", rd(s, 2.5))

with socket.create_connection((HOST, PORT), timeout=5) as s:
    s.sendall(struct.pack("<Q", 0))
    show("le-zero", rd(s, 2.5))
