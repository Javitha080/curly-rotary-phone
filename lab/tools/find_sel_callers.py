"""Find objc selector stub(s) and direct `bl` callers for a selector string VA or name.

usage: py find_sel_callers.py <macho> <selname_or_hexva> [...]
"""
from __future__ import annotations

import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_REG, ARM64_OP_MEM

sys.path.insert(0, "lab/tools")
import fastdis  # noqa: E402

BASE = 0x100000000


def main(argv):
    path = argv[1]
    d, secs = fastdis.sections(path)

    def rd(va, n):
        for s in secs:
            if s.addr <= va and va + n <= s.addr + s.size:
                o = s.offset + (va - s.addr)
                return d[o:o + n]
        return None

    def cstr(va, lim=300):
        b = rd(va, lim)
        if not b:
            return None
        z = b.find(b"\x00")
        return b[:z].decode("utf-8", "replace") if z >= 0 else None

    mn_sec = next(s for s in secs if s.name == "__objc_methname")
    mn_data = d[mn_sec.offset:mn_sec.offset + mn_sec.size]
    sel_vas: dict[int, str] = {}
    for arg in argv[2:]:
        if arg.startswith("0x") or arg.startswith("0X"):
            va = int(arg, 16)
            sel_vas[va] = cstr(va) or arg
        else:
            idx = 0
            while True:
                i = mn_data.find(arg.encode() + b"\x00", idx)
                if i < 0:
                    break
                if i == 0 or mn_data[i - 1] == 0:
                    va = mn_sec.addr + i
                    sel_vas[va] = arg
                    break
                idx = i + 1
    # selrefs
    sr = next((s for s in secs if s.name == "__objc_selrefs"), None)
    sr_hits: dict[int, list[int]] = {}
    if sr:
        sdata = d[sr.offset:sr.offset + sr.size]
        for i in range(0, len(sdata), 8):
            q = struct.unpack_from("<Q", sdata, i)[0]
            low = q & 0xFFFFFFFF
            for va in sel_vas:
                if low == (va & 0xFFFFFFFF):
                    sr_hits.setdefault(va, []).append(sr.addr + i)
    # objc stubs: adrp x1, page; ldr x1, [x1, #slot]
    os_sec = next(s for s in secs if s.name == "__objc_stubs")
    stub_by_slot: dict[int, list[int]] = {}
    odata = d[os_sec.offset:os_sec.offset + os_sec.size]
    for off in range(0, len(odata) - 8, 4):
        a = os_sec.addr + off
        w0, w1 = struct.unpack_from("<II", odata, off)
        if (w0 & 0x9F000000) != 0x90000000:
            continue
        rd0 = w0 & 0x1F
        imm = (((w0 >> 5) & 0x7FFFF) << 2) | ((w0 >> 29) & 3)
        if imm & (1 << 20):
            imm -= 1 << 21
        page = (a & ~0xFFF) + (imm << 12)
        if (w1 & 0xFFC00000) != 0xF9400000:
            continue
        if ((w1 >> 5) & 0x1F) != rd0 or (w1 & 0x1F) != rd0:
            continue
        slot = page + ((w1 >> 10) & 0xFFF) * 8
        stub_by_slot.setdefault(slot, []).append(a)
    stub_targets: dict[int, tuple[int, str]] = {}
    for va, slots in sr_hits.items():
        for sl in slots:
            for st in stub_by_slot.get(sl, []):
                # stub starts at instruction boundary; record first found
                if st not in stub_targets:
                    stub_targets[st] = (va, sel_vas[va])
    for st in sorted(stub_targets):
        va, nm = stub_targets[st]
        print(f"stub {st:#x} sel {nm!r} ({va:#x})")

    # scan text for bl to stubs
    targets = set(stub_targets)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.skipdata = True
    md.detail = True
    t = next(s for s in secs if s.name == "__text")
    code = d[t.offset:t.offset + t.size]
    found: dict[int, list[int]] = {}
    for insn in md.disasm(code, t.addr):
        if insn.id == 0:
            continue
        if insn.mnemonic != "bl":
            continue
        ops = insn.operands
        if len(ops) == 1 and ops[0].type == ARM64_OP_IMM and ops[0].imm in targets:
            found.setdefault(ops[0].imm, []).append(insn.address)
    for st in sorted(targets):
        nm = stub_targets[st][1]
        sites = found.get(st, [])
        print(f"callers of {nm!r} stub {st:#x}: {len(sites)}")
        for s in sites[:40]:
            print(f"   {s:#x}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
