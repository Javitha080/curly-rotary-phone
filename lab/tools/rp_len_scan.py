"""Map BL call sites to import/auth/objc stubs, grouped by function.

usage: py rp_len_scan.py <macho> <symbol-or-selector> [...]
       py rp_len_scan.py <macho> --calls <hex_stub> [...]
"""
from __future__ import annotations

import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, "lab/tools")
import fastdis  # noqa: E402
import macho_tool as MT  # noqa: E402
import rp_selres as SR  # noqa: E402

LC_FUNCTION_STARTS = 0x26


def uleb(data, off):
    result = 0
    shift = 0
    while True:
        b = data[off]
        off += 1
        result |= (b & 0x7F) << shift
        if not (b & 0x80):
            break
        shift += 7
    return result, off


def function_starts(path):
    d, secs = fastdis.sections(path)
    ncmds = struct.unpack_from("<I", d, 16)[0]
    off = 32
    text_start = None
    fs = None
    for s in secs:
        if s.seg == "__TEXT" and s.name == "__text":
            text_start = s.addr
            break
    if text_start is None:
        text_start = 0x100000000
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", d, off)
        if cmd == LC_FUNCTION_STARTS:
            dataoff, datasize = struct.unpack_from("<II", d, off + 8)
            fs = (dataoff, datasize)
        off += cmdsize
    if not fs:
        return [text_start]
    dataoff, datasize = fs
    out = []
    cur = text_start
    pos = dataoff
    end = dataoff + datasize
    while pos < end:
        delta, pos = uleb(d, pos)
        if delta == 0:
            break
        cur += delta
        out.append(cur)
    if text_start not in out:
        out.insert(0, text_start)
    return out


def build_stub_maps(path):
    d, secs = fastdis.sections(path)
    m = MT.MachO(path)
    stubs: dict[int, str] = {}
    for s in secs:
        if s.name == "__objc_stubs":
            for a in range(s.addr, s.addr + s.size, 16):
                nm = SR.resolve_sel_stub(d, secs, a)
                if nm:
                    stubs[a] = "sel:" + nm
        elif s.name in ("__auth_stubs", "__stubs"):
            step = 16 if s.name == "__auth_stubs" else 8
            for a in range(s.addr, s.addr + s.size, step):
                w0 = struct.unpack_from("<I", d, s.offset + (a - s.addr))[0]
                # adrp x16/x17 page
                if (w0 & 0x9F000000) != 0x90000000:
                    continue
                nm = m.stub_name(a)
                if nm:
                    stubs.setdefault(a, "imp:" + nm)
    return d, secs, m, stubs


def scan_text(path, targets):
    d, secs = fastdis.sections(path)
    sec = next(s for s in secs if s.name in ("__text", "__text_exec") and s.seg in ("__TEXT", "__TEXT_EXEC"))
    code = d[sec.offset:sec.offset + sec.size]
    out = []
    n = len(code) // 4
    words = struct.unpack_from(f"<{n}I", code, 0)
    for i, w in enumerate(words):
        if (w & 0xFC000000) != 0x94000000:
            continue
        imm = w & 0x3FFFFFF
        if imm & (1 << 25):
            imm -= 1 << 26
        pc = sec.addr + i * 4
        tgt = pc + imm * 4
        if tgt in targets:
            out.append((pc, tgt))
    return out


def main(argv):
    if len(argv) < 3:
        print(__doc__)
        return 1
    path = argv[1]
    d, secs, m, stubs = build_stub_maps(path)
    fs = function_starts(path)

    def fn_of(va):
        lo, hi = 0, len(fs)
        while lo < hi:
            mid = (lo + hi) // 2
            if fs[mid] <= va:
                lo = mid + 1
            else:
                hi = mid
        return fs[lo - 1] if lo else None

    mode = argv[2]
    if mode == "--calls":
        targets = {int(x, 16) for x in argv[3:]}
    else:
        names = set(argv[2:])
        targets = {a for a, n in stubs.items() if n in names or n.split(":", 1)[-1] in names}
        for t in sorted(targets):
            print(f"# stub {t:#x} {stubs[t]}")
        if not targets:
            print("no stubs matched")
            return 1
    sites = scan_text(path, targets)
    print(f"# {len(sites)} call sites")
    for pc, tgt in sites:
        f = fn_of(pc)
        print(f"  call {pc:#x} -> {tgt:#x} {stubs.get(tgt,'')}  in {f:#x} (+0x{pc - f:x})")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
