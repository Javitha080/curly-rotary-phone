"""B0b -- verify 62078 (lockdownd) and 57498 (rapportd) on 192.168.8.102, and
confirm a 16-byte zero frame to 57498 times out WITHOUT an RST.

Distinction:
  ConnectionResetError / ECONNRESET -> RST (bad)
  recv() == b""                     -> FIN / clean close (server hung up)
  socket.timeout                    -> no reply, connection still open (expected)

Evidence: lab/logs/b0_verify.txt
"""
from __future__ import annotations

import datetime as dt
import pathlib
import plistlib
import socket
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

HOST = "192.168.8.102"
LOG = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\b0_verify.txt")
lines: list[str] = []


def log(s: str = "") -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8", errors="replace")


def recv_until(s: socket.socket, timeout: float) -> tuple[str, bytes]:
    """Return (outcome, data). outcome in {DATA, FIN, TIMEOUT, RESET}."""
    s.settimeout(timeout)
    chunks: list[bytes] = []
    try:
        while True:
            b = s.recv(4096)
            if not b:
                return ("FIN" if not chunks else "DATA+FIN"), b"".join(chunks)
            chunks.append(b)
            if len(chunks) > 1:
                s.settimeout(1.5)
    except socket.timeout:
        return ("TIMEOUT" if not chunks else "DATA+TIMEOUT"), b"".join(chunks)
    except ConnectionResetError:
        return "RESET", b"".join(chunks)
    except OSError as e:
        if getattr(e, "errno", None) in (10054, 104):
            return "RESET", b"".join(chunks)
        return f"ERR:{e}", b"".join(chunks)


def probe_tcp(port: int, tag: str) -> None:
    log(f"-- {tag} :{port} connect --")
    try:
        s = socket.create_connection((HOST, port), timeout=6)
    except Exception as e:  # noqa: BLE001
        log(f"    CONNECT FAIL {type(e).__name__}: {e}")
        return
    log(f"    connected local={s.getsockname()} peer={s.getsockname()}")
    s.close()


def probe_62078() -> None:
    log("-- 62078 lockdownd QueryType --")
    try:
        s = socket.create_connection((HOST, 62078), timeout=6)
        s.sendall(plistlib.dumps({"Request": "QueryType", "Label": "b0"},
                                 fmt=plistlib.FMT_BINARY))
        outcome, data = recv_until(s, 6.0)
        log(f"    outcome={outcome} {len(data)}B")
        if data:
            try:
                log(f"    -> {plistlib.loads(data)!r}")
            except Exception:  # noqa: BLE001
                log(f"    raw={data[:200]!r}")
        s.close()
    except Exception as e:  # noqa: BLE001
        log(f"    {type(e).__name__}: {e}")


def probe_57498_zero() -> None:
    log("-- 57498 16-byte zero frame (baseline: expect TIMEOUT, no RST) --")
    try:
        s = socket.create_connection((HOST, 57498), timeout=6)
    except Exception as e:  # noqa: BLE001
        log(f"    CONNECT FAIL {type(e).__name__}: {e}")
        return
    try:
        s.sendall(b"\x00" * 16)
        log("    sent 16 zero bytes")
        outcome, data = recv_until(s, 8.0)
        log(f"    outcome={outcome} data={len(data)}B")
        if outcome == "TIMEOUT":
            log("    VERDICT: timeout, no RST  (as expected)")
        elif outcome == "RESET":
            log("    VERDICT: *** RST RECEIVED *** (unexpected)")
        elif outcome == "FIN":
            log("    VERDICT: server closed (FIN)  (unexpected)")
    finally:
        try:
            s.close()
        except Exception:  # noqa: BLE001
            pass


def probe_57498_banner() -> None:
    log("-- 57498 banner only (no bytes sent) --")
    try:
        s = socket.create_connection((HOST, 57498), timeout=6)
        outcome, data = recv_until(s, 4.0)
        log(f"    outcome={outcome} data={len(data)}B {data[:80]!r}")
        s.close()
    except Exception as e:  # noqa: BLE001
        log(f"    {type(e).__name__}: {e}")


def main() -> int:
    log(f"B0 verify {dt.datetime.now().isoformat(timespec='seconds')} -> {HOST}")
    probe_tcp(62078, "tcp")
    probe_tcp(57498, "tcp")
    probe_62078()
    probe_57498_banner()
    probe_57498_zero()
    log("done")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
