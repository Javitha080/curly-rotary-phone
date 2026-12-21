"""Dump the KNOWN_CA_CERTIFICATES PEM bodies and print their subjects via openssl."""
from __future__ import annotations

import struct
import subprocess
from pathlib import Path

BIN = Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
           r"\usr\libexec\mobileactivationd")
RAW = BIN.read_bytes()
OUT = Path("lab/ucrt_certs")
OUT.mkdir(parents=True, exist_ok=True)

ncmds = struct.unpack_from("<I", RAW, 16)[0]
SEG = []
o = 32
for _ in range(ncmds):
    cmd, sz = struct.unpack_from("<II", RAW, o)
    if cmd == 0x19:
        nm = RAW[o + 8:o + 24].split(b"\x00")[0].decode()
        vm, vs, fo, fs = struct.unpack_from("<QQQQ", RAW, o + 24)
        SEG.append((nm, vm, vs, fo, fs))
    o += sz


def va2off(va):
    for _n, vm, vs, fo, fs in SEG:
        if vm <= va < vm + vs and va - vm < fs:
            return fo + (va - vm)
    return None


def fixptr(val):
    if not val:
        return None
    if 0x100000000 <= val < 0x200000000:
        return val
    return 0x100000000 + (val & ((1 << 36) - 1))


base = 0x1003D0DF8
fo = va2off(base)
for i in range(9):
    typ, pad, pem_va, lenp_va = struct.unpack_from("<IIQQ", RAW, fo + i * 24)
    pem_va = fixptr(pem_va)
    lenp_va = fixptr(lenp_va)
    ln = struct.unpack_from("<I", RAW, va2off(lenp_va))[0]
    body = RAW[va2off(pem_va):va2off(pem_va) + ln]
    p = OUT / f"ca_{i}_type{typ:x}.pem"
    p.write_bytes(body)
    try:
        r = subprocess.run(["openssl", "x509", "-in", str(p), "-noout", "-subject", "-issuer", "-dates", "-serial"],
                           capture_output=True, text=True, timeout=20)
        info = r.stdout.strip().replace("\n", " | ")
    except Exception as e:
        info = f"openssl error {e}"
    print(f"[{i}] type={typ:#x} len={ln} {info}")
