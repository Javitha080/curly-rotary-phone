"""Parse the tunnel-flow artifacts: drm response, ActivationInfoXML certs.

Prints subjects/issuers/keys/fingerprints for every certificate found, plus the
DeviceCertRequest CSR public key. No network.
"""
from __future__ import annotations

import hashlib
import pathlib
import plistlib
import sys

from cryptography import x509
from cryptography.hazmat.primitives import serialization

ROOT = pathlib.Path(__file__).resolve().parents[2]
dirs = sorted((ROOT / "lab" / "snapshots").glob("tunnel-flow-*"))
if not dirs:
    raise SystemExit("no tunnel-flow snapshot")
d = dirs[-1]
print("snapshot:", d.name)


def read_len(b, i):
    first = b[i]
    i += 1
    if first < 0x80:
        return first, i
    n = first & 0x7F
    if n == 0 or i + n > len(b):
        raise ValueError("bad der len")
    return int.from_bytes(b[i:i + n], "big"), i + n


def split_der(b: bytes):
    out = []
    i = 0
    while i < len(b):
        if i + 2 > len(b) or b[i] != 0x30:
            break
        length, j = read_len(b, i + 1)
        end = j + length
        if end > len(b):
            break
        out.append(b[i:end])
        i = end
    return out


def dump_cert(der: bytes, tag: str):
    try:
        c = x509.load_der_x509_certificate(der)
    except Exception as e:  # noqa: BLE001
        print(f"  {tag}: DER {len(der)} B, parse error {e}")
        return
    pub = c.public_key()
    keyinfo = type(pub).__name__
    try:
        keyinfo += f" {pub.key_size}"
    except Exception:  # noqa: BLE001
        pass
    print(f"  {tag}: {c.subject.rfc4514_string()}")
    print(f"       issuer: {c.issuer.rfc4514_string()}")
    print(f"       key: {keyinfo} | serial: {c.serial_number:x} | "
          f"valid: {c.not_valid_before_utc.date()}..{c.not_valid_after_utc.date()}")
    print(f"       sha256: {hashlib.sha256(der).hexdigest()}")
    try:
        bc = c.extensions.get_extension_for_class(x509.BasicConstraints).value
        print(f"       CA: {bc.ca} pathlen: {bc.path_length}")
    except Exception:  # noqa: BLE001
        pass


def dump_cert_blob(blob: bytes, tag: str):
    parts = split_der(blob)
    print(f"{tag}: {len(blob)} B, {len(parts)} DER element(s)")
    for i, p in enumerate(parts):
        dump_cert(p, f"{tag}[{i}]")


v = plistlib.loads((d / "activation_info_value.plist").read_bytes())
inner = plistlib.loads((d / "activation_info_inner.plist").read_bytes())
print("\nActivationInfoXML top keys:", list(inner))
uik = inner.get("UIKCertification", {})
if isinstance(uik, dict):
    for k, val in uik.items():
        if isinstance(val, (bytes, bytearray)):
            print(f"UIKCertification[{k}]: {len(val)} B")
            if k == "UIKCertification":
                dump_cert_blob(bytes(val), "UIK")
print("\nDeviceCertRequest:")
csr_pem = inner.get("DeviceCertRequest")
if isinstance(csr_pem, (bytes, bytearray)):
    txt = bytes(csr_pem)
    print("  len", len(txt), "head", txt[:40])
    try:
        csr = x509.load_pem_x509_csr(txt)
        pub = csr.public_key()
        print("  subject:", csr.subject.rfc4514_string())
        print("  pubkey:", type(pub).__name__, getattr(pub, "key_size", "?"))
        print("  sig alg:", csr.signature_algorithm_oid.dotted_string)
        print("  sha256:", hashlib.sha256(txt).hexdigest())
    except Exception as e:  # noqa: BLE001
        print("  CSR parse error:", e)
        try:
            csr = x509.load_der_x509_csr(txt)
            print("  parsed as DER:", csr.subject.rfc4514_string())
        except Exception as e2:  # noqa: BLE001
            print("  DER parse error:", e2)
print("\nFairPlayCertChain:")
dump_cert_blob(bytes(v["FairPlayCertChain"]), "FP")
print("\nRKCertification:")
dump_cert_blob(bytes(v["RKCertification"]), "RK")
print("\nserverKP:", len(v["serverKP"]), v["serverKP"][:16].hex())
print("signActRequest:", len(v["signActRequest"]), v["signActRequest"].hex())
print("\ndrm response plist:")
try:
    drm = plistlib.loads((d / "drm_response.bin").read_bytes())
    def desc(o, pre=""):
        if isinstance(o, dict):
            for k, val in o.items():
                if isinstance(val, (bytes, bytearray)):
                    print(f"  {pre}{k}: bytes[{len(val)}] {bytes(val[:12]).hex()}")
                elif isinstance(val, dict):
                    print(f"  {pre}{k}: dict({len(val)})")
                    desc(val, pre + "  ")
                else:
                    print(f"  {pre}{k}: {type(val).__name__} {str(val)[:80]!r}")
        else:
            print("  root:", type(o).__name__)
    desc(drm)
except Exception as e:  # noqa: BLE001
    print("  not a plist:", e, (d / "drm_response.bin").read_bytes()[:120])
