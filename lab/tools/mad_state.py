"""Enumerate every ActivationState/BrickState/FactoryActivated reference in
mobileactivationd -> classify setter vs reader.

For each target cstring: find its cfstring struct (ptr field at +16), then
every adrp+add code ref, then dump 16 insns before each ref with stub names
+ string annotations to identify: data_ark write? XPC reply? comparison?
"""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=300):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr(cva):
    try:
        ptr = dec(qword(cva + 16)); ln = qword(cva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s): return s
    except Exception: pass
    return ""

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

TARGETS = [b"ActivationState", b"FactoryActivated", b"WildcardActivated",
           b"BrickState", b"Unactivated"]

# 1) cstrings
cstrs: dict[bytes, list[int]] = {}
for t in TARGETS:
    pos = 0
    locs = []
    while True:
        i = data.find(t, pos)
        if i == -1: break
        # must start at a string boundary (preceded by NUL or non-print)
        if i == 0 or data[i-1] < 32 or data[i-1] > 126:
            e = data.find(b"\x00", i)
            s = data[i:e]
            if s == t or (t in s and len(s) < 80):
                locs.append(TEXT + i)
        pos = i + 1
    cstrs[t] = locs

# 2) cfstring structs pointing at those cstrings
structs: dict[int, list[int]] = {}  # cstr va -> [struct va]
all_struct_hits = []
for off in range(0, len(data) - 24, 8):
    try:
        pv = dec(struct.unpack_from("<Q", data, off + 16)[0])
    except Exception:
        continue
    for t, locs in cstrs.items():
        if pv in locs:
            structs.setdefault(pv, []).append(TEXT + off)

print("=== cstring locations ===")
for t, locs in cstrs.items():
    print(f"  {t.decode()!r}: {[hex(x) for x in locs[:8]]}{' ...' if len(locs)>8 else ''}  ({len(locs)})")
print("\n=== cfstring structs ===")
for cva, svas in structs.items():
    print(f"  {read_cstr(cva)!r} @ {cva:#x} -> structs {[hex(s) for s in svas]}")

# 3) code refs to each struct
targets = set()
for svas in structs.values():
    targets.update(svas)

refs = []
for off in range(0, min(0x400000, len(data) - 3), 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFFC00000) == 0x91000000:
        rn = (w >> 5) & 0x1F
        imm12 = (w >> 10) & 0xFFF
        if (w >> 22) & 1: continue
        for b in range(1, 9):
            ob = off - 4 * b
            if ob < 0: break
            wb = struct.unpack_from("<I", data, ob)[0]
            if (wb & 0x9F000000) == 0x90000000 and (wb & 0x1F) == rn:
                immlo = (wb >> 29) & 3
                immhi = (wb >> 5) & 0x7FFFF
                im = (immhi << 2) | immlo
                if im & (1 << 20): im -= 1 << 21
                va = ((TEXT + ob) & ~0xFFF) + (im << 12) + imm12
                if va in targets:
                    refs.append((TEXT + off, va))
                break

print(f"\n=== {len(refs)} code refs ===")
for r, tgt in sorted(refs):
    s = cfstr(tgt) or read_cstr(tgt)
    print(f"\n--- ref {r:#x} -> struct {tgt:#x} ({s!r}) : 16 insns before ---")
    start = r - 64
    off0 = m.vm_to_off(start)
    for insn in md.disasm(data[off0:off0 + 84], start):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try:
                regs_v = int(p[1].lstrip("#"), 16)
                ann = ""
            except Exception: pass
        elif insn.mnemonic == "bl":
            nm = stub(int(insn.op_str.lstrip("#"), 16))
            if nm: ann = f"  ; {nm}"
        elif insn.mnemonic in ("str", "stur") and "[#" in insn.op_str:
            ann = "  ; STORE"
        mark = " <<<REF" if insn.address == r else ""
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")
        if insn.address >= r: break
