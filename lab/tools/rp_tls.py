"""TLS and framing oracle against a Rapport listener."""
import socket
import ssl
import struct
import sys
import time

HOST = sys.argv[1] if len(sys.argv) > 1 else "192.168.8.102"
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 49152


def raw_case(tag, payload, wait=1.0, delay=None):
    t0 = time.time()
    try:
        s = socket.create_connection((HOST, PORT), timeout=3)
    except OSError as e:
        print(f"[{tag}] connect fail {e}")
        return
    s.settimeout(wait)
    if delay:
        time.sleep(delay)
    if payload:
        try:
            s.sendall(payload)
        except OSError as e:
            print(f"[{tag}] send fail {e}")
            s.close()
            return
    t_send = time.time() - t0
    res = "timeout"
    data = b""
    try:
        while True:
            b = s.recv(4096)
            if not b:
                res = "FIN"
                break
            data += b
    except socket.timeout:
        pass
    except ConnectionResetError:
        res = "RST"
    except OSError as e:
        res = f"ERR {e}"
    t_end = time.time() - t0
    s.close()
    print(f"[{tag}] prefix={len(payload) if payload else 0}B send@{t_send:.3f}s -> {res} @{t_end:.3f}s "
          f"got {len(data)}B {data[:80]!r}")


def tls_case(tag, minv, maxv):
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE
    try:
        ctx.minimum_version = minv
        ctx.maximum_version = maxv
    except Exception as e:
        print(f"[{tag}] ctx setup: {e}")
        return
    t0 = time.time()
    try:
        raw = socket.create_connection((HOST, PORT), timeout=3)
        raw.settimeout(3)
        with ctx.wrap_socket(raw, server_hostname="iPhone.local") as s:
            print(f"[{tag}] handshake OK {s.version()} {s.cipher()} in {time.time()-t0:.3f}s "
                  f"cert={s.getpeercert(True)[:24].hex() if s.getpeercert(True) else None}")
    except Exception as e:
        print(f"[{tag}] {type(e).__name__}: {e} after {time.time()-t0:.3f}s")


print("--- raw framing oracle")
raw_case("none", None)
for n in (1, 2, 3, 4, 8, 16):
    raw_case(f"zeros{n}", b"\0" * n)
raw_case("be4-len2-{}", struct.pack(">I", 2) + b"{}")
raw_case("be4-len6-{}", struct.pack(">I", 6) + b"{}")
raw_case("be4-len2+4-{}", struct.pack(">I", 6) + b"{}")
raw_case("be4-len6-{}again", struct.pack(">I", 6) + b"{}")
raw_case("be8-len2-{}", struct.pack(">Q", 2) + b"{}")
raw_case("le4-len2-{}", struct.pack("<I", 2) + b"{}")
raw_case("bplist-empty", b"bplist00" + b"\xd0\x08\x00\x00\x00\x00\x00\x00\x01\x01\x00\x00\x00\x00\x00\x00\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x09")
raw_case("rp-ver26", struct.pack(">I", 2) + b"\x00\x1a")

print("--- tls oracle")
tls_case("tls13", ssl.TLSVersion.TLSv1_3, ssl.TLSVersion.TLSv1_3)
tls_case("tls12", ssl.TLSVersion.TLSv1_2, ssl.TLSVersion.TLSv1_2)
