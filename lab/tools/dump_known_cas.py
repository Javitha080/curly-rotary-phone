"""Dump _KNOWN_CA_CERTIFICATES entries: {u32 type; u32 pad; char* pem; u32* len}."""
from __future__ import annotations

import struct
from pathlib import Path

BIN = Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
           r"\usr\libexec\mobileactivationd")
RAW = BIN.read_bytes()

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


def cstr(va, n=400):
    fo = va2off(va)
    if fo is None:
        return None
    end = RAW.find(b"\x00", fo, fo + n)
    return RAW[fo:end].decode("utf-8", "replace") if end >= 0 else None


def fixptr(val):
    """Decode DYLD_CHAINED_PTR_64 rebase: target:36, high8:8, reserved:7, next:12, bind:1."""
    if not val:
        return None
    if 0x100000000 <= val < 0x200000000:
        return val
    target = val & ((1 << 36) - 1)
    return 0x100000000 + target


base = 0x1003D0DF8
fo = va2off(base)
for i in range(9):
    typ, pad, pem_va, lenp_va = struct.unpack_from("<IIQQ", RAW, fo + i * 24)
    pem_va = fixptr(pem_va)
    lenp_va = fixptr(lenp_va)
    ln = struct.unpack_from("<I", RAW, va2off(lenp_va))[0] if lenp_va else 0
    head = cstr(pem_va, 80) or ""
    print(i, "type=%#x" % typ, "pem=%#x" % (pem_va or 0), "len=%d" % ln, head.replace("\n", "|")[:60])

# dump full PEM bodies matching each type
print()
for i in range(9):
    typ, pad, pem_va, lenp_va = struct.unpack_from("<IIQQ", RAW, fo + i * 24)
    pem_va = fixptr(pem_va)
    lenp_va = fixptr(lenp_va)
    ln = struct.unpack_from("<I", RAW, va2off(lenp_va))[0] if lenp_va else 0
    body = RAW[va2off(pem_va):va2off(pem_va) + ln].decode("ascii", "replace")
    first = body.splitlines()[0] if body else ""
    print(f"--- entry {i} type {typ:#x} len {ln}: {first}")
