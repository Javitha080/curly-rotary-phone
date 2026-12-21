"""Probe an open rapport-ish TCP port with candidate first frames.

Keeps the socket open for `WAIT` seconds, records any server bytes and close mode.
"""
import socket
import struct
import sys
import time

HOST = sys.argv[1] if len(sys.argv) > 1 else "192.168.8.102"
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 57498
WAIT = float(sys.argv[3]) if len(sys.argv) > 3 else 1.2


def attempt(tag, payload, wait=WAIT):
    t0 = time.time()
    try:
        s = socket.create_connection((HOST, PORT), timeout=4)
    except OSError as e:
        print(f"[{tag}] connect failed: {e}")
        return
    s.settimeout(wait)
    if payload:
        try:
            s.sendall(payload)
        except OSError as e:
            print(f"[{tag}] send failed: {e}")
            s.close()
            return
    how, t_end, data = "timeout", None, b""
    try:
        while True:
            b = s.recv(4096)
            if not b:
                how, t_end = "FIN", time.time() - t0
                break
            data += b
            if len(data) > 4096:
                break
    except ConnectionResetError:
        how, t_end = "RST", time.time() - t0
    except socket.timeout:
        pass
    except OSError as e:
        how, t_end = f"ERR:{e}", time.time() - t0
    s.close()
    print(f"[{tag}] {how}@{'%.3f' % t_end if t_end else '-'} rx={len(data)} {data[:80]!r}")


def h(t, n, e=0):
    return struct.pack("<QQ", (t & 0xFF) | ((e & 0xFF) << 8), n)


def main():
    cases = [("idle", b"")]
    for t in (0, 1, 2, 3, 4):
        cases.append((f"hdr-type{t}-len0", h(t, 0)))
    cases += [
        ("hdr-type1-len1", h(1, 1) + b"A"),
        ("hdr-type0-len1", h(0, 1) + b"A"),
        ("hdr-type0-len4", h(0, 4) + b"ping"),
        ("be4-len0", struct.pack(">I", 0)),
        ("be4-len2", struct.pack(">I", 2) + b"{}"),
        ("be4-len16", struct.pack(">I", 16) + b"\0" * 16),
        ("be8-len0", struct.pack(">Q", 0)),
        ("be8-len2", struct.pack(">Q", 2) + b"{}"),
        ("le8-len2", struct.pack("<Q", 2) + b"{}"),
        ("rp-ver26", b"rp-ver26"),
        ("RPNW", b"RPNW"),
        ("RPNW-magic", b"RPNW" + b"\0" * 12),
        ("http", b"GET / HTTP/1.0\r\n\r\n"),
        ("tls13", bytes.fromhex(
            "16030100c4010000c00303" + "00" * 32 + "00"
            "000a1301130213031304" "0100"
            "0000" "0000" "0000" "0000" "0000")),
    ]
    for tag, p in cases:
        attempt(tag, p)


if __name__ == "__main__":
    main()
