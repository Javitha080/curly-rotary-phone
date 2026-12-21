"""Extract embedded PEM certificates from mobileactivationd and map the
_copyRootCertificate jump table (indices 1..15) to concrete PEMs."""
from __future__ import annotations

import hashlib
import pathlib
import struct

from cryptography import x509

BIN = pathlib.Path(r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd')
RAW = BIN.read_bytes()
SEGS = ((0x100000000, 0x0, 0x3d0000),
        (0x1003d0000, 0x3d0000, 0x2c000),
        (0x1003fc000, 0x3fc000, 0x8000))


def va2off(va):
    for vm, off, sz in SEGS:
        if vm <= va < vm + sz:
            return off + (va - vm)
    return None


def off2va(o):
    for vm, off, sz in SEGS:
        if off <= o < off + sz:
            return vm + (o - off)
    return None


def cert_info(pem: bytes):
    try:
        c = x509.load_pem_x509_certificate(pem)
        return (f"{c.subject.rfc4514_string()} | issuer={c.issuer.rfc4514_string()} "
                f"| {type(c.public_key()).__name__} {getattr(c.public_key(), 'key_size', '')}")
    except Exception as e:  # noqa: BLE001
        return f"parse-error {e}"


# all PEM cert blocks
pems = []
start = 0
marker = b'-----BEGIN CERTIFICATE-----'
while True:
    i = RAW.find(marker, start)
    if i < 0:
        break
    end = RAW.find(b'-----END CERTIFICATE-----', i)
    if end < 0:
        break
    end += len(b'-----END CERTIFICATE-----')
    if end < len(RAW) and RAW[end:end + 1] == b'\n':
        end += 1
    va = off2va(i)
    pems.append((va, i, end, RAW[i:end]))
    start = end
print(f"{len(pems)} PEM certs embedded")
for va, i, end, pem in pems:
    print(f"  VA {va:#x} off {i:#x} len {len(pem)} sha256 {hashlib.sha256(pem).hexdigest()[:16]} "
          f"{cert_info(pem)[:150]}")

# jump table at 0x100006580, 15 entries int32 offsets from 0x100311298
print("\n_copyRootCertificate jump table:")
base = 0x100311298
jtoff = va2off(0x100006580)
for k in range(15):
    rel = struct.unpack_from('<i', RAW, jtoff + k * 4)[0]
    case = base + rel
    print(f"  idx {k + 1}: case {case:#x}")

# Disassemble tiny windows around each case to collect immediate addresses.
# We don't have a full disassembler here; instead scan the 0x1003112a4..0x1003115d0
# region bytes for adrp/add pairs is complex. Use the known text listing instead.
print("\nPEM VA lookup for addresses seen in copyRootCertificate cases (by proximity):")
for va in (0x100357140, 0x100358ec8, 0x1003591dc, 0x100357458,
           0x100354b9c, 0x100356df0, 0x10035713c, 0x100354ec8,
           0x100359d48, 0x10035abcc, 0x10035bb60, 0x10035a328,
           0x10035452c, 0x100353920, 0x100353c08, 0x10035486c,
           0x100353f48, 0x100354ecc, 0x100355e44, 0x100354528,
           0x10035a8e4, 0x1003596c0, 0x1003599d4, 0x10035abc8,
           0x100353c0c, 0x1003591e0, 0x10035942c, 0x100353f3c,
           0x1003566a8, 0x100358b50, 0x100358ec4,
           0x100354870, 0x10035a32c, 0x10035a620, 0x100354b90,
           0x100356698, 0x100355e70, 0x1003586d0, 0x10035745c):
    hit = [p for p in pems if p[0] is not None and p[0] <= va < p[0] + len(p[3]) + 4]
    tag = f"PEM@{hit[0][0]:#x} off+{va - hit[0][0]}" if hit else "no PEM"
    print(f"  {va:#x}: {tag}")
