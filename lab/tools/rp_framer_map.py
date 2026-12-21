"""Map the 49152 framer header acceptance: vary type/error/length, single segment."""
import socket
import struct
import sys
import time

HOST = sys.argv[1] if len(sys.argv) > 1 else "192.168.8.102"
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 49152
WAIT = float(sys.argv[3]) if len(sys.argv) > 3 else 0.6


def attempt(tag, payload, wait=WAIT):
    t0 = time.time()
    try:
        s = socket.create_connection((HOST, PORT), timeout=4)
    except OSError as e:
        print(f"[{tag}] connect failed: {e}")
        return
    s.settimeout(wait)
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
    except ConnectionResetError:
        how, t_end = "RST", time.time() - t0
    except socket.timeout:
        pass
    except OSError as e:
        how, t_end = f"ERR:{e}", time.time() - t0
    s.close()
    print(f"[{tag}] {how}@{t_end if t_end is None else round(t_end,3)} rx={len(data)} {data[:48]!r}")


def h(t, n, e=0):
    return struct.pack("<QQ", (t & 0xFF) | ((e & 0xFF) << 8), n)


def main():
    for t in range(0, 9):
        attempt(f"type{t}-len0", h(t, 0))
    attempt("type255-len0", h(0xFF, 0))
    for e in (1, 2, 0xFF):
        attempt(f"type1-err{e}", h(1, 0, e))
    for n in (1, 2, 8, 16):
        attempt(f"type1-len{n}-body", h(1, n) + b"A" * n)
        attempt(f"type0-len{n}-body", h(0, n) + b"A" * n)
    for k in (1, 4, 7, 8, 9, 12, 15, 16):
        attempt(f"prefix{k}", h(1, 0)[:k])
    # first type=1 len=0 then a data message
    s = socket.create_connection((HOST, PORT), timeout=4)
    s.settimeout(0.8)
    t0 = time.time()
    s.sendall(h(1, 0))
    time.sleep(0.05)
    try:
        s.sendall(h(2, 2, 1))
        sent2 = True
    except OSError as e:
        sent2 = f"fail:{e}"
    try:
        b = s.recv(4096)
        print(f"[seq] second_send={sent2} recv={b!r}@{round(time.time()-t0,3)}")
    except ConnectionResetError:
        print(f"[seq] second_send={sent2} RST@{round(time.time()-t0,3)}")
    except socket.timeout:
        print(f"[seq] second_send={sent2} timeout@{round(time.time()-t0,3)}")
    s.close()


if __name__ == "__main__":
    main()
