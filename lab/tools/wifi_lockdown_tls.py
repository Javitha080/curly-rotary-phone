"""TLS probe of Wi-Fi lockdown (62078) using the USB pair record's host identity.

Wi-Fi lockdownd speaks TLS from the first byte, with the host presenting the
certificate from the pair record. The USB pair record carries HostCertificate
and HostPrivateKey, so the same identity can be offered on the network. This
prints the TLS result and, if the handshake completes, sends QueryType and
GetValue inside the tunnel.

Evidence: lab/snapshots/wifi-lockdown-tls-<stamp>.json
"""
from __future__ import annotations

import json
import pathlib
import plistlib
import socket
import ssl
import struct
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

HOST = "192.168.8.102"
PAIR = pathlib.Path(r"C:\ProgramData\Apple\Lockdown\<DEVICE_UDID>.plist")


def load_material(rec: dict) -> tuple[bytes, bytes]:
    """Return (cert_pem, key_pem) from the pair record, accepting raw DER too."""
    cert = rec["HostCertificate"]
    key = rec["HostPrivateKey"]
    if b"BEGIN CERTIFICATE" not in cert:
        import base64
        cert = (b"-----BEGIN CERTIFICATE-----\n" +
                base64.encodebytes(cert).replace(b"\n", b"\n") +
                b"-----END CERTIFICATE-----\n")
    if b"BEGIN" not in key:
        import base64
        key = (b"-----BEGIN RSA PRIVATE KEY-----\n" +
               base64.encodebytes(key) +
               b"-----END RSA PRIVATE KEY-----\n")
    return cert, key


def recv_exact(s: ssl.SSLSocket, n: int) -> bytes:
    buf = b""
    while len(buf) < n:
        chunk = s.recv(n - len(buf))
        if not chunk:
            raise ConnectionError(f"closed after {len(buf)}/{n}")
        buf += chunk
    return buf


def exchange(s: ssl.SSLSocket, payload: dict) -> dict | bytes | str:
    blob = plistlib.dumps(payload)
    s.sendall(struct.pack(">I", len(blob)) + blob)
    try:
        (length,) = struct.unpack(">I", recv_exact(s, 4))
        data = recv_exact(s, length)
    except Exception as exc:  # noqa: BLE001
        return f"<{type(exc).__name__}: {exc}>"
    try:
        return plistlib.loads(data)
    except Exception:  # noqa: BLE001
        return data


def main() -> int:
    rec = plistlib.loads(PAIR.read_bytes())
    cert_pem, key_pem = load_material(rec)
    tmp = C.ROOT / "lab" / "pulled" / "wifi"
    tmp.mkdir(parents=True, exist_ok=True)
    (tmp / "host_cert.pem").write_bytes(cert_pem)
    (tmp / "host_key.pem").write_bytes(key_pem)

    snap: dict = {"host": HOST, "started": C.now_iso(),
                  "cert_pem_len": len(cert_pem), "key_pem_len": len(key_pem),
                  "host_cert_subject": None, "steps": []}
    try:
        from cryptography import x509
        snap["host_cert_subject"] = x509.load_pem_x509_certificate(cert_pem).subject.rfc4514_string()
    except Exception as exc:  # noqa: BLE001
        snap["host_cert_subject"] = f"<{type(exc).__name__}: {exc}>"

    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE
    ctx.load_cert_chain(str(tmp / "host_cert.pem"), str(tmp / "host_key.pem"))
    try:
        ctx.set_ciphers("DEFAULT:@SECLEVEL=0")
    except Exception:  # noqa: BLE001
        pass

    raw = socket.create_connection((HOST, 62078), timeout=6)
    raw.settimeout(6)
    t0 = time.monotonic()
    try:
        s = ctx.wrap_socket(raw, server_hostname=None)
    except Exception as exc:  # noqa: BLE001
        snap["tls"] = f"{type(exc).__name__}: {exc}"
        print("TLS failed:", snap["tls"])
        raw.close()
    else:
        snap["tls"] = {"version": s.version(), "cipher": s.cipher(),
                       "ms": int((time.monotonic() - t0) * 1000)}
        cert = s.getpeercert(binary_form=True)
        snap["peer_cert_len"] = len(cert) if cert else None
        if cert:
            try:
                from cryptography import x509
                c = x509.load_der_x509_certificate(cert)
                snap["peer_subject"] = c.subject.rfc4514_string()
                snap["peer_issuer"] = c.issuer.rfc4514_string()
            except Exception as exc:  # noqa: BLE001
                snap["peer_parse"] = f"{type(exc).__name__}: {exc}"
        print("TLS ok:", snap["tls"], "peer:", snap.get("peer_subject"))
        with s:
            for label, req in (
                ("QueryType", {"Label": "lab-wifi", "Request": "QueryType"}),
                ("GetValue:all", {"Label": "lab-wifi", "Request": "GetValue"}),
                ("GetValue:ActivationState", {"Label": "lab-wifi", "Request": "GetValue", "Key": "ActivationState"}),
                ("StartSession", {"Label": "lab-wifi", "Request": "StartSession", "HostID": rec["HostID"]}),
            ):
                resp = exchange(s, req)
                snap["steps"].append({"step": label, "resp": resp if isinstance(resp, (dict, str)) else f"bytes[{len(resp)}]"})
                print(f"  {label:<26} {json.dumps(resp, default=str)[:400] if not isinstance(resp, bytes) else repr(resp[:80])}")

    path = C.SNAPSHOTS / f"wifi-lockdown-tls-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(main())
