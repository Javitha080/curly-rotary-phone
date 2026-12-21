"""Save and identify the device's certificate material from stage 3.

Writes the CSR, UIK certificate, FairPlay chain and RK certification to
lab/pulled/certs/, then prints subject/issuer/key/fingerprint for every DER
certificate found and the CSR public key. This answers whether the activation
CSR is for a *new* key or for the device's existing identity key (UIK cert).

Evidence: lab/pulled/certs/ + lab/snapshots/ma-cert-dump-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import ec, rsa
from cryptography.x509.oid import NameOID

OUT = C.ROOT / "lab" / "pulled" / "certs"


def split_der(data: bytes) -> list[bytes]:
    out: list[bytes] = []
    i = 0
    while i + 2 <= len(data) and data[i] == 0x30:
        first = data[i + 1]
        hdr = 2
        if first & 0x80:
            n = first & 0x7F
            if i + 2 + n > len(data):
                break
            length = int.from_bytes(data[i + 2:i + 2 + n], "big")
            hdr = 2 + n
        else:
            length = first
        total = hdr + length
        if i + total > len(data):
            break
        out.append(data[i:i + total])
        i += total
    return out


def pem_certs(data: bytes) -> list[bytes]:
    if b"-----BEGIN CERTIFICATE-----" not in data:
        return []
    out = []
    for chunk in data.split(b"-----BEGIN CERTIFICATE-----")[1:]:
        body = chunk.split(b"-----END CERTIFICATE-----")[0]
        import base64
        try:
            out.append(base64.b64decode(b"".join(body.split())))
        except Exception:  # noqa: BLE001
            pass
    return out


def pubinfo(pub) -> dict:
    if isinstance(pub, rsa.RSAPublicKey):
        der = pub.public_bytes(serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)
        h = hashes.Hash(hashes.SHA256())
        h.update(der)
        return {"type": "RSA", "bits": pub.key_size, "sha256": h.finalize().hex()}
    if isinstance(pub, ec.EllipticCurvePublicKey):
        der = pub.public_bytes(serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)
        h = hashes.Hash(hashes.SHA256())
        h.update(der)
        return {"type": "EC", "curve": pub.curve.name, "sha256": h.finalize().hex()}
    return {"type": type(pub).__name__}


def cert_info(der: bytes) -> dict:
    try:
        cert = x509.load_der_x509_certificate(der)
    except Exception as exc:  # noqa: BLE001
        return {"error": f"{type(exc).__name__}: {exc}", "len": len(der)}
    try:
        key_der = cert.public_key().public_bytes(
            serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)
        h = hashes.Hash(hashes.SHA256())
        h.update(key_der)
        key_sha = h.finalize().hex()
    except Exception:  # noqa: BLE001
        key_sha = None
    return {
        "subject": cert.subject.rfc4514_string(),
        "issuer": cert.issuer.rfc4514_string(),
        "serial": hex(cert.serial_number),
        "not_before": cert.not_valid_before_utc.isoformat(),
        "not_after": cert.not_valid_after_utc.isoformat(),
        "key_sha256": key_sha,
        "key": pubinfo(cert.public_key()),
        "len": len(der),
        "ca": (cert.extensions.get_extension_for_class(x509.BasicConstraints).value.ca
               if _has(cert, x509.BasicConstraints) else None),
    }


def _has(cert, cls) -> bool:
    try:
        cert.extensions.get_extension_for_class(cls)
        return True
    except x509.ExtensionNotFound:
        return False


async def amain() -> int:
    C.ensure_dirs()
    OUT.mkdir(parents=True, exist_ok=True)
    ld = await act.connect()
    snap: dict = {"started": C.now_iso()}
    try:
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            print("session failed")
            return 1
        inner, info = session.inner, session.info
        csr_pem = inner.get("DeviceCertRequest", b"")
        uik = (inner.get("UIKCertification") or {}).get("UIKCertification", b"")
        fair = info.get("FairPlayCertChain", b"")
        rk = info.get("RKCertification", b"")
        (OUT / "device_csr.pem").write_bytes(csr_pem)
        (OUT / "uik.der").write_bytes(uik)
        (OUT / "fairplay_chain.der").write_bytes(fair)
        (OUT / "rk.der").write_bytes(rk)

        snap["csr"] = {}
        try:
            csr = x509.load_pem_x509_csr(csr_pem)
            key_der = csr.public_key().public_bytes(
                serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)
            h = hashes.Hash(hashes.SHA256())
            h.update(key_der)
            snap["csr"] = {
                "subject": csr.subject.rfc4514_string(),
                "key_sha256": h.finalize().hex(),
                "key": pubinfo(csr.public_key()),
                "signature_valid": csr.is_signature_valid,
            }
        except Exception as exc:  # noqa: BLE001
            snap["csr"] = {"error": f"{type(exc).__name__}: {exc}"}

        snap["uik"] = [cert_info(d) for d in (pem_certs(uik) or split_der(uik))[:6]]
        snap["fairplay"] = [cert_info(d) for d in (pem_certs(fair) or split_der(fair))[:6]]
        snap["rk"] = [cert_info(d) for d in (pem_certs(rk) or split_der(rk))[:6]]
        snap["raw_lens"] = {"csr": len(csr_pem), "uik": len(uik), "fairplay": len(fair), "rk": len(rk)}
    finally:
        await ld.close()
    path = C.SNAPSHOTS / f"ma-cert-dump-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(json.dumps(snap, indent=2)[:5500])
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
