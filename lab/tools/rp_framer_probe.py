"""Probe the rapportd 49152 framer with structured 16-byte header candidates.

Header hypothesis from __text @0x100074ef4 / 0x100075b74:
    u64  type/error/flags   (type = DATA 0, HANDSHAKE 1, ERROR 2, CLOSE 3)
    u64  body length
followed by `length` body bytes.

Measures accept time, close time, and whether close was RST or FIN.
"""
import socket
import struct
import sys
import time

HOST = sys.argv[1] if len(sys.argv) > 1 else "192.168.8.102"
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 49152
WAIT = float(sys.argv[3]) if len(sys.argv) > 3 else 2.0

TYPES = {"DATA": 0, "HANDSHAKE": 1, "ERROR": 2, "CLOSE": 3, "INVALID": 4}


def hdr(t, length, error=0):
    first = (t & 0xFF) | ((error & 0xFF) << 8)
    return struct.pack("<QQ", first, length)


def hdr_be(t, length, error=0):
    first = ((t & 0xFF) << 8) | (error & 0xFF)
    return struct.pack(">QQ", first, length)


def attempt(tag, chunks, wait=WAIT):
    t0 = time.time()
    try:
        s = socket.create_connection((HOST, PORT), timeout=4)
    except OSError as e:
        print(f"[{tag}] connect failed: {e}")
        return
    s.settimeout(wait)
    sent_at = None
    try:
        for c in chunks:
            s.sendall(c)
            if sent_at is None:
                sent_at = time.time() - t0
    except OSError as e:
        print(f"[{tag}] send failed at {time.time()-t0:.3f}: {e}")
    t_end = None
    how = "timeout"
    data = b""
    try:
        while True:
            b = s.recv(4096)
            if not b:
                t_end = time.time() - t0
                how = "FIN"
                break
            data += b
            if len(data) > 4096:
                break
    except ConnectionResetError:
        t_end = time.time() - t0
        how = "RST"
    except socket.timeout:
        pass
    except OSError as e:
        t_end = time.time() - t0
        how = f"ERR:{e}"
    finally:
        s.close()
    print(f"[{tag}] sent@{sent_at if sent_at is None else round(sent_at,3)} "
          f"close={how}@{t_end if t_end is None else round(t_end,3)} "
          f"rx={len(data)}B {data[:64]!r}")


def main():
    body16 = b"RPNW_CONTROL_HANDSHAKE"[:16].ljust(16, b"\0")
    cases = [
        ("idle", []),
        ("hshake-len0", [hdr(TYPES["HANDSHAKE"], 0)]),
        ("hshake-len16-zeros", [hdr(TYPES["HANDSHAKE"], 16), b"\0" * 16]),
        ("hshake-len16-ascii", [hdr(TYPES["HANDSHAKE"], 16), body16]),
        ("data-len0", [hdr(TYPES["DATA"], 0)]),
        ("close-len0", [hdr(TYPES["CLOSE"], 0)]),
        ("invalid-len0", [hdr(TYPES["INVALID"], 0)]),
        ("err-len0", [hdr(TYPES["ERROR"], 0, 1)]),
        ("hshake-be-len0", [hdr_be(TYPES["HANDSHAKE"], 0)]),
        ("rp-ver-hshake", [struct.pack("<Q", 1), b"rp-ver26"]),
        ("hshake-split", [hdr(TYPES["HANDSHAKE"], 0)[:8]]),
        ("data-split", [hdr(TYPES["DATA"], 0)[:8]]),
        ("magic-hshake", [b"RPNW" + struct.pack("<I", 1) + b"\0" * 8]),
        ("magic-hshake-len0", [b"RPNW" + struct.pack("<B", 1) + b"\0" * 11]),
        ("hshake-len0-then-wait", [hdr(TYPES["HANDSHAKE"], 0)]),
    ]
    for tag, chunks in cases:
        attempt(tag, chunks)
        time.sleep(0.2)


if __name__ == "__main__":
    main()
