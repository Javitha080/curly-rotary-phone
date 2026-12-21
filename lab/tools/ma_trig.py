"""1. callers of the dealwith wrapper 0x1002fef1c (BL scan)
2. references to 'should_hactivate: %s' (0x1003c2dbe): ADR scan + CFString
   struct + pool slots -> logging function
3. caller 0x1002f2d44: back-search 0x2000 for pacibsp + dump around call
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

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

bind_by_addr = m.bind_slots if isinstance(m.bind_slots, dict) else {}

def annotate(start, end, title, mark_addrs=()):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + (end - start)], start):
        ann = ""
        p = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "adr":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    s = read_cstr(v, 90)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        bn = bind_by_addr.get(v)
                        if bn:
                            ann = f"  ; bind {bn}"
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic == "ldr":
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                if rest.startswith("[") and rest.endswith("]"):
                    inner = rest[1:-1]
                    if ", #" in inner:
                        b, is_ = inner.split(", #")
                        immv = int(is_, 16) if is_.startswith("0x") else int(is_)
                    else:
                        b, immv = inner.strip(), 0
                    bv = regs.get(b)
                    if isinstance(bv, int):
                        tgt = bv + immv
                        try:
                            pv = dec(qword(tgt))
                            s = read_cstr(pv, 90)
                            if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                                ann = f"  ; = {s!r}"
                                regs[p[0]] = ("s", s)
                            else:
                                bn = bind_by_addr.get(tgt)
                                if bn:
                                    ann = f"  ; bind {bn}"
                                regs[p[0]] = None
                        except Exception:
                            regs[p[0]] = None
                    else:
                        regs[p[0]] = None
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "mov" and len(p) == 2:
            if p[1].startswith("#"):
                try:
                    regs[p[0]] = int(p[1][1:], 0)
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = regs.get(p[1])
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        mark = " <<<" if ins.address in mark_addrs else ""
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

def bl_callers(target):
    hits = []
    o0 = m.vm_to_off(TEXT)
    for off4 in range(0, 0x3D0000 - 4, 4):
        w = struct.unpack_from("<I", data, o0 + off4)[0]
        if (w & 0xFC000000) == 0x94000000:   # BL
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            tgt = TEXT + off4 + imm26 * 4
            if tgt == target:
                hits.append(TEXT + off4)
    return hits

# ---------- 1. callers of wrapper ----------
print("=== BL callers of wrapper 0x1002fef1c ===")
callers = bl_callers(0x1002FEF1C)
print([hex(c) for c in callers])
for c in callers:
    annotate(c - 0x40, c + 0x30, f"wrapper caller {c:#x}", mark_addrs=(c,))

# ---------- 2. format string refs ----------
TARGET = 0x1003C2DBE
print(f"\n=== refs to format string {TARGET:#x} ===")

# 2a. ADR scan
o0 = m.vm_to_off(TEXT)
adr_hits = []
for off4 in range(0, 0x3D0000 - 4, 4):
    w = struct.unpack_from("<I", data, o0 + off4)[0]
    if (w & 0x9F000000) == 0x10000000:   # ADR
        rd = w & 0x1F
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = ((immhi << 2) | immlo)
        if imm & (1 << 20):
            imm -= (1 << 21)
        v = TEXT + off4 + imm
        if v == TARGET:
            adr_hits.append(TEXT + off4)
print(f"ADR hits: {[hex(x) for x in adr_hits]}")

# 2b. CFString struct -> pool -> adrp/add
want_low = (TARGET - TEXT) & 0xFFFFFFFF
pat = struct.pack("<I", want_low)
structs = []
p = 0
while True:
    j = data.find(pat, p)
    if j == -1:
        break
    if j % 8 == 0:
        raw = struct.unpack_from("<Q", data, j)[0]
        if (raw & 0xFFFFFFFF) == want_low:
            lnv = struct.unpack_from("<Q", data, j + 8)[0]
            if 0 < lnv < 400:
                for seg in m.segments:
                    if seg["fileoff"] <= j < seg["fileoff"] + seg["filesize"]:
                        sva = seg["vmaddr"] + (j - seg["fileoff"]) - 16
                        structs.append((sva, lnv))
                        break
    p = j + 1
print(f"CFString structs: {[(hex(s), l) for s, l in structs]}")

pool_targets = set()
for sva, lnv in structs:
    # pools
    for seg in m.segments:
        fo, fs, va = seg["fileoff"], seg["filesize"], seg["vmaddr"]
        chunk = data[fo:fo + fs]
        pl = sva & 0xFFFFFFFF
        pp = 0
        while True:
            jj = chunk.find(struct.pack("<I", pl), pp)
            if jj == -1:
                break
            if jj % 8 == 0 and (struct.unpack_from("<Q", chunk, jj)[0] & 0xFFFFFFFF) == pl:
                pool_targets.add(va + jj)
            pp = jj + 1
print(f"pool slots: {[hex(x) for x in pool_targets]}")

targets = pool_targets | {s for s, _ in structs} | {TARGET}
xrefs = []
for off4 in range(0, 0x3D0000 - 8, 4):
    w = struct.unpack_from("<I", data, o0 + off4)[0]
    if (w & 0x9F000000) == 0x90000000:   # adrp
        rd = w & 0x1F
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = ((immhi << 2) | immlo)
        if imm & (1 << 20):
            imm -= (1 << 21)
        page = (TEXT + off4) & ~0xFFF
        tgt_page = page + (imm << 12)
        for k in range(1, 5):
            w2 = struct.unpack_from("<I", data, o0 + off4 + 4 * k)[0]
            if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
                imm12 = (w2 >> 10) & 0xFFF
                v = tgt_page + imm12
                if v in targets:
                    xrefs.append((TEXT + off4, v))
                break
print(f"adrp/add xrefs: {[(hex(a), hex(v)) for a, v in xrefs]}")

for a, v in xrefs:
    annotate(a - 0x50, a + 0x40, f"fmt xref {a:#x} -> {v:#x}", mark_addrs=(a,))
for a in adr_hits:
    annotate(a - 0x50, a + 0x40, f"adr ref {a:#x}", mark_addrs=(a,))

# ---------- 3. caller 0x1002f2d44 ----------
c = 0x1002F2D44
start = None
for back in range(0, 0x3000, 4):
    va = c - back
    if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
        start = va
        break
print(f"\ncaller {c:#x}: pacibsp start = {start and hex(start)} (back {c - start if start else '?'})")
annotate(c - 0x50, c + 0x30, f"caller {c:#x} around call", mark_addrs=(c,))
if start:
    annotate(start, start + 0x50, f"head of func {start:#x}")
