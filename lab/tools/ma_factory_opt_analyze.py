"""Analyze the factory-activation CreateActivationInfoResponse.

Reads the newest lab/pulled/factory-activation-info-*.plist, lists the
ActivationInfoXML structure, extracts FairPlay certs, and tests whether
FairPlaySignature verifies over ActivationInfoXML with the leaf key.
Local only - the blob carries device identifiers.
"""
from __future__ import annotations

import hashlib
import json
import pathlib
import plistlib
import sys

from cryptography import x509
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import padding, rsa

ROOT = pathlib.Path(__file__).resolve().parents[2]
PULLED = ROOT / "lab" / "pulled"
path = sorted(PULLED.glob("factory-activation-info-*.plist"))[-1]
print("[*] reading", path)
outer = plistlib.loads(path.read_bytes())
value = outer["Value"]
xml = value["ActivationInfoXML"]
chain = value["FairPlayCertChain"]
sig = value["FairPlaySignature"]
print("[*] ActivationInfoXML bytes:", len(xml), "sha256:", hashlib.sha256(xml).hexdigest())
print("[*] FairPlayCertChain bytes:", len(chain), "head:", chain[:8].hex())
print("[*] FairPlaySignature bytes:", len(sig), "head:", sig[:8].hex())

inner = plistlib.loads(xml)


def keys(obj, prefix="", depth=0):
    rows = []
    if isinstance(obj, dict) and depth < 3:
        for k, v in obj.items():
            t = type(v).__name__
            n = len(v) if isinstance(v, (bytes, str, list, dict)) else v
            rows.append(f"{prefix}{k}: {t}({n})")
            if isinstance(v, dict):
                rows.append(keys(v, prefix + "  ", depth + 1))
    return "\n".join(rows)


print("[*] ActivationInfoXML keys:\n" + keys(inner))

# split certs: try single DER, then scan for SEQUENCE starts
certs = []
try:
    certs = [x509.load_der_x509_certificate(chain)]
except Exception:
    pos = 0
    while pos < len(chain) - 4:
        if chain[pos] == 0x30 and chain[pos + 1] == 0x82:
            ln = int.from_bytes(chain[pos + 2:pos + 4], "big") + 4
            try:
                certs.append(x509.load_der_x509_certificate(chain[pos:pos + ln]))
                pos += ln
                continue
            except Exception:
                pass
        pos += 1
print(f"[*] parsed certs: {len(certs)}")
for i, c in enumerate(certs):
    print(f"  [{i}] subject={c.subject.rfc4514_string()}")
    print(f"      issuer ={c.issuer.rfc4514_string()}")
    print(f"      serial ={c.serial_number:x} sigalg={c.signature_algorithm_oid.dotted_string}")
    pub = c.public_key()
    print(f"      key    ={type(pub).__name__} {getattr(pub, 'key_size', '')}")

if not certs:
    sys.exit("no certs parsed")

leaf = certs[0]
pub = leaf.public_key()
if not isinstance(pub, rsa.RSAPublicKey):
    sys.exit("leaf key is not RSA")

tests = [
    ("XML SHA1", hashes.SHA1(), xml),
    ("XML SHA256", hashes.SHA256(), xml),
    ("XML SHA384", hashes.SHA384(), xml),
    ("SHA256(XML) signed", hashes.SHA256(), hashlib.sha256(xml).digest()),
    ("SHA1(XML) signed", hashes.SHA1(), hashlib.sha1(xml).digest()),
]
for label, digest, data in tests:
    try:
        pub.verify(sig, data, padding.PKCS1v15(), digest)
        print(f"[+] signature VERIFIES: {label} with cert[0] key")
    except Exception as exc:  # noqa: BLE001
        print(f"[-] {label}: {type(exc).__name__}")

# also test every cert key
for i, c in enumerate(certs):
    p = c.public_key()
    if not isinstance(p, rsa.RSAPublicKey):
        continue
    for label, digest in (("SHA1", hashes.SHA1()), ("SHA256", hashes.SHA256())):
        try:
            p.verify(sig, xml, padding.PKCS1v15(), digest)
            print(f"[+] cert[{i}] {label} verifies")
        except Exception:
            pass
