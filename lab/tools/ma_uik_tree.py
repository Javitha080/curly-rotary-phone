"""Dump the ASN.1 tree of the UIKCertification blob and classify embedded certs."""
from __future__ import annotations

import hashlib
import pathlib
import plistlib
import sys

from cryptography import x509

ROOT = pathlib.Path(__file__).resolve().parents[2]
d = sorted((ROOT / "lab" / "snapshots").glob("tunnel-flow-*"))[-1]
v = plistlib.loads((d / "activation_info_value.plist").read_bytes())
inner = plistlib.loads(bytes(v["ActivationInfoXML"]))
blob = bytes(inner["UIKCertification"]["UIKCertification"])
print("snapshot:", d.name, "blob:", len(blob), "head:", blob[:24].hex())


def rdlen(b, i):
    f = b[i]; i += 1
    if f < 0x80:
        return f, i
    n = f & 0x7f
    return int.from_bytes(b[i:i+n], "big"), i + n


NAMES = {0x01: "BOOLEAN", 0x02: "INTEGER", 0x03: "BITSTRING", 0x04: "OCTETSTRING",
         0x05: "NULL", 0x06: "OID", 0x0c: "UTF8", 0x13: "PRINTABLE", 0x16: "IA5",
         0x17: "UTCTIME", 0x18: "GENTIME", 0x30: "SEQ", 0x31: "SET"}


def dump(b, i, end, depth, maxdepth=30):
    while i < end:
        start = i
        tag = b[i]; i += 1
        constructed = tag & 0x20
        num = tag & 0x1f
        if num == 0x1f:
            num = 0
            while True:
                c = b[i]; i += 1
                num = (num << 7) | (c & 0x7f)
                if not c & 0x80:
                    break
        ln, i = rdlen(b, i)
        body = i
        i2 = i + ln
        if i2 > end:
            print("  " * depth + f"@{start}: TRUNCATED tag={tag:#x} len={ln}")
            return
        name = NAMES.get(tag, f"tag{tag:#x}")
        extra = ""
        if tag == 0x06:
            oid = b[body:i2]
            parts = []
            x = 0
            for k, byte in enumerate(oid):
                if k == 0:
                    parts.append(str(byte // 40) + "." + str(byte % 40))
                else:
                    parts.append(str(byte))
            extra = " " + ".".join(parts)
        elif tag in (0x13, 0x0c, 0x16, 0x17, 0x18):
            extra = " " + repr(b[body:i2][:100].decode("ascii", "replace"))
        elif tag == 0x02 and ln <= 8:
            extra = " " + str(int.from_bytes(b[body:i2], "big"))
        print("  " * depth + f"@{start}: {name} len={ln} off={start}{extra}")
        if constructed and depth < maxdepth:
            try:
                dump(b, body, i2, depth + 1, maxdepth)
            except Exception as e:  # noqa: BLE001
                print("  " * (depth + 1) + f"<parse error {e}>")
        i = i2


dump(blob, 0, len(blob), 0, maxdepth=8)

# scroll for certificate SEQUENCEs by trying every offset-aligned element
print("\n=== candidate certs (SEQUENCE with INTEGER first child) ===")
def walk(b, i, end, path):
    while i < end:
        start = i
        tag = b[i]; i += 1
        ln, i = rdlen(b, i)
        if i + ln > end:
            return
        if tag == 0x30 and ln > 200:
            try:
                c = x509.load_der_x509_certificate(b[start:i+ln])
                print(f"cert @{start} len={ln}: {c.subject.rfc4514_string()}")
                print(f"   issuer: {c.issuer.rfc4514_string()}")
                print(f"   key: {type(c.public_key()).__name__} {getattr(c.public_key(),'key_size','')} sha256={hashlib.sha256(b[start:i+ln]).hexdigest()}")
            except Exception:
                pass
        if tag & 0x20:
            walk(b, i, i + ln, path + [start])
        i += ln


walk(blob, 0, len(blob), [])

csr = bytes(v["DeviceCertRequest"])
print("\nCSR:", len(csr), "B")
try:
    req = x509.load_pem_x509_csr(csr)
    pub = req.public_key()
    nums = pub.public_numbers()
    print("CSR pubkey n len:", nums.n.bit_length(), "e:", nums.e)
    print("CSR pubkey der sha256:", hashlib.sha256(pub.public_bytes(
        __import__("cryptography.hazmat.primitives.serialization", fromlist=["Encoding"]).Encoding.DER,
        __import__("cryptography.hazmat.primitives.serialization", fromlist=["PublicFormat"]).PublicFormat.SubjectPublicKeyInfo)).hexdigest() if False else "")
except Exception as e:  # noqa: BLE001
    print("csr parse error", e)
