"""Probe unknown high ports on the phone: banner, TLS cert, raw framing.

Read-only: connects, reads, sends inert probes only.
"""
from __future__ import annotations

import json
import pathlib
import socket
import ssl
import struct
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

HOST = "192.168.8.102"
PORTS = [49152, 57141, 62078, 32498]


def recv_some(sock: socket.socket, wait: float = 2.0) -> bytes:
    sock.settimeout(wait)
    chunks = []
    try:
        while True:
            b = sock.recv(4096)
            if not b:
                break
            chunks.append(b)
            if sum(len(c) for c in chunks) > 65536:
                break
    except (socket.timeout, ConnectionResetError, OSError):
        pass
    return b"".join(chunks)


def probe_plain(port: int) -> dict:
    out: dict = {"port": port}
    # 1) silent connect: does the peer talk first?
    try:
        s = socket.create_connection((HOST, port), timeout=5)
        banner = recv_some(s, 2.5)
        out["banner"] = banner[:400].hex() if banner else ""
        out["banner_txt"] = banner[:400].decode("utf-8", "replace") if banner else ""
        s.close()
    except Exception as e:  # noqa: BLE001
        out["connect_err"] = f"{type(e).__name__}: {e}"
        return out

    # 2) inert probes: newline, empty, and an XPC-pipe-ish header
    probes = {
        "crlf": b"\r\n",
        "nul4": b"\x00\x00\x00\x00",
        # xpc pipe style: BE length + small dict-ish blob
        "xpc_len": struct.pack(">I", 8) + b"\x00\x00\x00\x00\x00\x00\x00\x00",
        # lockdown plist hello (unencrypted, in case it's a raw lockdown port)
        "lockdown_plist": (b"plist0000\x00\x00\x01\x5f"
                           + b'<?xml version="1.0" encoding="UTF-8"?>'
                           b'<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" '
                           b'"http://www.apple.com/DTDs/PropertyList-1.0.dtd">'
                           b'<plist version="1.0"><dict>'
                           b'<key>Label</key><string>probe</string>'
                           b'<key>Request</key><string>QueryType</string>'
                           b'</dict></plist>'),
    }
    out["probes"] = {}
    for name, payload in probes.items():
        try:
            s = socket.create_connection((HOST, port), timeout=5)
            s.sendall(payload)
            r = recv_some(s, 2.0)
            out["probes"][name] = r[:300].hex() if r else "<no reply>"
            s.close()
        except Exception as e:  # noqa: BLE001
            out["probes"][name] = f"{type(e).__name__}: {e}"
    return out


def probe_tls(port: int) -> dict:
    out: dict = {"port": port}
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE
    try:
        raw = socket.create_connection((HOST, port), timeout=6)
        with ctx.wrap_socket(raw, server_hostname=HOST) as ts:
            out["tls_version"] = ts.version()
            cert = ts.getpeercert(binary_form=True)
            out["cert_len"] = len(cert) if cert else 0
            if cert:
                from cryptography import x509
                from cryptography.hazmat.backends import default_backend
                c = x509.load_der_x509_certificate(cert, default_backend())
                out["subject"] = str(c.subject.rfc4514_string())
                out["issuer"] = str(c.issuer.rfc4514_string())
                try:
                    san = c.extensions.get_extension_for_class(x509.SubjectAlternativeName)
                    out["san"] = san.value.get_values_for_type(x509.DNSName)
                except Exception:  # noqa: BLE001
                    out["san"] = []
            # after handshake, read any server-first data
            out["post_hs"] = recv_some(ts, 1.5).hex()[:300]
    except Exception as e:  # noqa: BLE001
        out["tls_err"] = f"{type(e).__name__}: {e}"
    return out


def main() -> int:
    report = {"host": HOST, "plain": [], "tls": []}
    for p in PORTS:
        print(f"== plain {p} ==")
        r = probe_plain(p)
        report["plain"].append(r)
        print(json.dumps(r, indent=1, default=str)[:900])
        print(f"== tls {p} ==")
        t = probe_tls(p)
        report["tls"].append(t)
        print(json.dumps(t, indent=1, default=str)[:900])
    path = C.SNAPSHOTS / f"xpc-port-probe-{C.stamp()}.json"
    path.write_text(json.dumps(report, indent=1, default=str), encoding="utf-8")
    print("[*] evidence:", path)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
