"""Minimal dyld chained-fixups resolver for mobileactivationd (arm64e).

Parses LC_DYLD_CHAINED_FIXUPS, exposes:
  imports()                -> {ordinal: symbol}
  slot(va)                 -> ('rebase', target_va) | ('bind', name, addend?) | None
  cfstring_at(va)          -> str | None   (decodes __DATA_CONST CFString structs with chained ptr)
  got_binds()              -> [(slot_va, symbol)] for __got entries
  find_cfstrings(text)     -> [(cf_va, str)]

Usage:
  python fixups.py got
  python fixups.py slot 0x1003fb160 [...]
  python fixups.py cf "HandleActivationInfoWithSessionRequest"
"""
from __future__ import annotations

import pathlib
import struct
import sys

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
                   r"\usr\libexec\mobileactivationd")
RAW = BIN.read_bytes()

LC_SEGMENT_64 = 0x19
LC_DYLD_CHAINED_FIXUPS = 0x80000034

# --- load commands ---------------------------------------------------------
NCMDS = struct.unpack_from("<I", RAW, 16)[0]
SEGS: list[tuple[str, int, int, int, int]] = []
CHAIN = None
off = 32
for _ in range(NCMDS):
    cmd, sz = struct.unpack_from("<II", RAW, off)
    if cmd == LC_SEGMENT_64:
        nm = RAW[off + 8:off + 24].split(b"\x00")[0].decode()
        vm, vs, fo, fs = struct.unpack_from("<QQQQ", RAW, off + 24)
        SEGS.append((nm, vm, vs, fo, fs))
    elif cmd == LC_DYLD_CHAINED_FIXUPS:
        _c, _s, dataoff, datasize = struct.unpack_from("<IIII", RAW, off)
        CHAIN = (dataoff, datasize)
    off += sz


def va2off(va: int) -> int | None:
    for _n, vm, vs, fo, fs in SEGS:
        if vm <= va < vm + vs and va - vm < fs:
            return fo + (va - vm)
    return None


def off2va(fo: int) -> int | None:
    for _n, vm, vs, f, fs in SEGS:
        if f <= fo < f + fs:
            return vm + (fo - f)
    return None


# --- chained fixups header -------------------------------------------------
dataoff, datasize = CHAIN
ver, starts_off, imports_off, symbols_off, imports_count, imports_format, symbols_format = \
    struct.unpack_from("<IIIIIII", RAW, dataoff)
BASE = dataoff


def _symbol(noff: int) -> str:
    p = BASE + symbols_off + noff
    e = RAW.find(b"\x00", p)
    return RAW[p:e].decode("utf-8", "replace")


def imports() -> dict[int, str]:
    out: dict[int, str] = {}
    for i in range(imports_count):
        if imports_format == 1:      # DYLD_CHAINED_IMPORT
            lo = struct.unpack_from("<I", RAW, BASE + imports_off + i * 4)[0]
            lib = lo & 0xFF
            weak = (lo >> 8) & 1
            noff = lo >> 9
        elif imports_format == 2:    # DYLD_CHAINED_IMPORT_ADDEND
            lo = struct.unpack_from("<I", RAW, BASE + imports_off + i * 8)[0]
            lib = lo & 0xFF
            noff = lo >> 9
        else:                        # DYLD_CHAINED_IMPORT_ADDEND64
            lo = struct.unpack_from("<Q", RAW, BASE + imports_off + i * 16)[0]
            lib = lo & 0xFFFF
            noff = lo >> 32
        out[i] = _symbol(noff)
    return out


IMPORTS = imports()


# --- starts in image -------------------------------------------------------
seg_count = struct.unpack_from("<I", RAW, BASE + starts_off)[0]
SEG_INFO: dict[int, dict] = {}
for i in range(seg_count):
    so = struct.unpack_from("<I", RAW, BASE + starts_off + 4 + i * 4)[0]
    if so == 0:
        continue
    p = BASE + starts_off + so
    size, page_size, pointer_format = struct.unpack_from("<IHH", RAW, p)
    segment_offset, max_valid = struct.unpack_from("<QI", RAW, p + 8)
    page_count = struct.unpack_from("<H", RAW, p + 20)[0]
    pages = list(struct.unpack_from("<%dH" % page_count, RAW, p + 22))
    segname = ""
    for nm, vm, _vs, fo, _fs in SEGS:
        if fo == segment_offset:
            segname = nm
    SEG_INFO[i] = dict(segname=segname, segment_offset=segment_offset,
                       page_size=page_size, fmt=pointer_format, pages=pages)


def _decode_ptr(q: int, fmt: int):
    """Decode one arm64e/64 chained pointer. Returns (kind, payload, next)."""
    if fmt in (1, 6, 7, 8, 9, 10, 11, 12):   # ARM64E family
        auth = (q >> 63) & 1
        bind = (q >> 62) & 1
        nxt = (q >> 51) & 0x7FF
        if bind:
            ordinal = q & 0xFFFF
            addend = 0
            if fmt in (6, 8, 11):              # *_USERLAND24 : addend absent
                addend = 0
            return ("bind", ordinal, nxt)
        target = q & 0x7FFFFFFFFFF          # 43 bits (32 for auth rebase)
        high8 = (q >> 43) & 0xFF
        target |= high8 << 56
        if auth:
            target = q & 0xFFFFFFFF
            if target < 0x100000000:
                target += 0x100000000
            return ("auth", target, nxt)
        if target < 0x100000000:
            target += 0x100000000
        return ("rebase", target, nxt)
    if fmt in (2, 3):                        # DYLD_CHAINED_PTR_64 / 64_OFFSET
        bind = (q >> 63) & 1
        nxt = (q >> 51) & 0xFFF
        if bind:
            return ("bind", q & 0xFFFFFF, nxt)
        target = q & 0xFFFFFFFFF             # 36 bits
        high8 = (q >> 36) & 0xFF
        target |= high8 << 56
        if target < 0x100000000:
            target += 0x100000000
        return ("rebase", target, nxt)
    return ("raw", q, 0)


def iter_fixups(segname: str | None = None):
    for idx, info in SEG_INFO.items():
        if segname and info["segname"] != segname:
            continue
        stride = 8 if info["fmt"] in (1, 6, 7, 8, 9, 10, 11, 12) else 4
        for page_i, page_start in enumerate(info["pages"]):
            if page_start == 0xFFFF:
                continue
            cur = page_start
            while True:
                va = 0x100000000 + info["segment_offset"] + page_i * info["page_size"] + cur
                fo = va2off(va)
                if fo is None:
                    break
                q = struct.unpack_from("<Q", RAW, fo)[0]
                kind, payload, nxt = _decode_ptr(q, info["fmt"])
                yield va, kind, payload
                if nxt == 0:
                    break
                cur += nxt * stride


def slot(va: int):
    fo = va2off(va)
    if fo is None:
        return None
    q = struct.unpack_from("<Q", RAW, fo)[0]
    # figure out which segment this VA is in
    fmt = None
    for info in SEG_INFO.values():
        seg_start = 0x100000000 + info["segment_offset"]
        if seg_start <= va < seg_start + 0x7FFFFFFFF:
            fmt = info["fmt"]
            break
    if fmt is None:
        return ("raw", q)
    kind, payload, _nxt = _decode_ptr(q, fmt)
    if kind == "bind":
        return ("bind", IMPORTS.get(payload, f"import#{payload}"), payload)
    return (kind, payload)


def cfstring_at(va: int) -> str | None:
    fo = va2off(va)
    if fo is None:
        return None
    _isa, _flags, ptr, length = struct.unpack_from("<QQQQ", RAW, fo)
    if not (0 < length < 4096):
        return None
    cands = [ptr, 0x100000000 + (ptr & 0x7FFFFFFFFFF),
             ptr & 0xFFFFFFFFF, 0x100000000 + (ptr & 0xFFFFFFFFF),
             ptr & 0x7FFFFFFFFFF]
    for cand in cands:
        po = va2off(cand)
        if po is None:
            continue
        s = RAW[po:po + length]
        if len(s) == length and all(32 <= c < 127 for c in s):
            return s.decode()
    return None


def find_cfstrings(text: str) -> list[tuple[int, str]]:
    hits = []
    for nm, vm, vs, fo, fs in SEGS:
        if nm != "__DATA_CONST":
            continue
        base = fo
        end = fo + fs
        p = base
        while p + 32 <= end:
            _isa, _fl, ptr, ln = struct.unpack_from("<QQQQ", RAW, p)
            if 0 < ln < 256:
                s = cfstring_at(vm + (p - fo))
                if s is not None:
                    if text in s:
                        hits.append((vm + (p - fo), s))
                    p += 32
                    continue
            p += 8
    return hits


def got_binds() -> list[tuple[int, str]]:
    out = []
    for va, kind, payload in iter_fixups("__DATA_CONST"):
        if kind == "bind":
            out.append((va, IMPORTS.get(payload, f"import#{payload}")))
    return out


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(2)
    cmd = sys.argv[1]
    if cmd == "got":
        for va, name in got_binds():
            print(f"{va:#x} {name}")
    elif cmd == "slot":
        for a in sys.argv[2:]:
            va = int(a, 0)
            print(f"{va:#x} -> {slot(va)}")
    elif cmd == "cf":
        for a in sys.argv[2:]:
            for va, s in find_cfstrings(a):
                print(f"{va:#x} {s}")
    else:
        print(__doc__)
