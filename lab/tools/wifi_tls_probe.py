"""Identify the phone's Wi-Fi listeners: TLS behaviour and plaintext banners.

Ports 62078 (lockdown) and 49152 (dynamic, open). Prints the first bytes the
server sends, then attempts a TLS handshake without verification and reports
the peer certificate or the exact alert.

Evidence: lab/snapshots/wifi-tls-<stamp>.json
"""
from __future__ import annotations

import json
import pathlib
import socket
import ssl
import sys
import time

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

HOST = "192.168.8.102"


def plain(port: int) -> dict:
    out: dict = {}
    try:
        s = socket.create_connection((HOST, port), timeout=4)
    except Exception as exc:  # noqa: BLE001
        return {"connect": f"{type(exc).__name__}: {exc}"}
    with s:
        s.settimeout(2.0)
        try:
            data = s.recv(256)
            out["server_first"] = data.hex()
            out["server_first_len"] = len(data)
        except socket.timeout:
            out["server_first"] = "<timeout: silent>"
        except Exception as exc:  # noqa: BLE001
            out["server_first"] = f"{type(exc).__name__}: {exc}"
    return out


def tls(port: int) -> dict:
    out: dict = {}
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE
    try:
        raw = socket.create_connection((HOST, port), timeout=4)
    except Exception as exc:  # noqa: BLE001
        return {"connect": f"{type(exc).__name__}: {exc}"}
    try:
        s = ctx.wrap_socket(raw, server_hostname=None)
    except Exception as exc:  # noqa: BLE001
        try:
            raw.close()
        except Exception:  # noqa: BLE001
            pass
        return {"handshake": f"{type(exc).__name__}: {exc}"}
    with s:
        out["version"] = s.version()
        out["cipher"] = s.cipher()
        cert = s.getpeercert(binary_form=True)
        out["peer_cert_len"] = len(cert) if cert else None
        if cert:
            try:
                from cryptography import x509
                c = x509.load_der_x509_certificate(cert)
                out["peer_subject"] = c.subject.rfc4514_string()
                out["peer_issuer"] = c.issuer.rfc4514_string()
                out["peer_serial"] = hex(c.serial_number)
            except Exception as exc:  # noqa: BLE001
                out["peer_parse"] = f"{type(exc).__name__}: {exc}"
    return out


def main() -> int:
    snap = {"host": HOST, "started": C.now_iso(), "ports": {}}
    for port in (62078, 49152):
        snap["ports"][str(port)] = {"plain": plain(port), "tls": tls(port)}
        print(f"port {port}: plain={snap['ports'][str(port)]['plain']}")
        print(f"port {port}: tls  ={snap['ports'][str(port)]['tls']}")
    path = C.SNAPSHOTS / f"wifi-tls-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(main())
