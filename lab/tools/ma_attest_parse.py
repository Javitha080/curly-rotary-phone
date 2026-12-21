"""Extract and identify the contents of the UIKCertification attestation blob."""
from __future__ import annotations

import hashlib
import pathlib
import plistlib

from cryptography import x509

ROOT = pathlib.Path(__file__).resolve().parents[2]
d = sorted((ROOT / "lab" / "snapshots").glob("tunnel-flow-*"))[-1]
v = plistlib.loads((d / "activation_info_value.plist").read_bytes())
inner = plistlib.loads(bytes(v["ActivationInfoXML"]))
blob = bytes(inner["UIKCertification"]["UIKCertification"])


def rdlen(b, i):
    f = b[i]; i += 1
    if f < 0x80:
        return f, i
    n = f & 0x7f
    return int.from_bytes(b[i:i + n], "big"), i + n


# outer SEQ -> INTEGER 2 -> SEQ of octet strings
i = 2
outer_len, i = rdlen(blob, i)
# INTEGER
i += 2  # tag+len for tiny integer
seq_start = i
tag = blob[i]; seq_len, j = rdlen(blob, i + 1)
seq_end = j + seq_len
print("inner seq", hex(seq_start), "len", seq_len)

items = []
k = j
while k < seq_end:
    t = blob[k]; l, c = rdlen(blob, k + 1)
    items.append((t, blob[c:c + l], k))
    k = c + l
for n, (t, data, off) in enumerate(items):
    print(f"item {n}: tag={t:#x} len={len(data)} off={off} sha256={hashlib.sha256(data).hexdigest()[:16]}")

# last octet string is likely the attestation DER
t, att, off = items[-1]
print("\nattestation blob:", len(att), "head:", att[:32].hex())
(ROOT / "lab" / "snapshots" / d.name / "uik_attestation.der").write_bytes(att)

# scan for certs at any offset
found = []
for start in range(0, len(att) - 4):
    if att[start] != 0x30:
        continue
    try:
        ln, body = rdlen(att, start + 1)
    except Exception:
        continue
    end = body + ln
    if end > len(att):
        continue
    try:
        c = x509.load_der_x509_certificate(att[start:end])
    except Exception:
        continue
    if (start, end) not in [(s, e) for s, e, _ in found]:
        found.append((start, end, c))
        print(f"\ncert @{start} len={end - start}")
        print("  subject:", c.subject.rfc4514_string())
        print("  issuer :", c.issuer.rfc4514_string())
        print("  key    :", type(c.public_key()).__name__, getattr(c.public_key(), "key_size", ""))
        print("  valid  :", c.not_valid_before_utc, "..", c.not_valid_after_utc)

print("\ntotal certs:", len(found))

# try PKCS7 load
try:
    from cryptography.hazmat.primitives.serialization import pkcs7
    p7 = pkcs7.load_der_pkcs7_certificates(att)
    print("pkcs7 certs:", len(p7))
    for c in p7:
        print("  ", c.subject.rfc4514_string(), "|", c.issuer.rfc4514_string())
except Exception as e:  # noqa: BLE001
    print("pkcs7:", type(e).__name__, e)

# CSR from inner
csr = bytes(inner["DeviceCertRequest"])
print("\nCSR len", len(csr))
req = x509.load_pem_x509_csr(csr)
print("CSR subject:", req.subject.rfc4514_string())
print("CSR sig oid:", req.signature_algorithm_oid.dotted_string)
pub = req.public_key()
print("CSR pub:", type(pub).__name__, getattr(pub, "key_size", ""))
nums = pub.public_numbers()
print("CSR n bits:", nums.n.bit_length(), "e:", nums.e)
from cryptography.hazmat.primitives import serialization
print("CSR SPKI sha256:", hashlib.sha256(pub.public_bytes(
    serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)).hexdigest())
