"""1. 'Invalid IMEI/MEID.' cstring -> structs -> pools -> adrp/add xrefs -> context
2. block literal whose invoke == 0x100005f28 -> creators (adrp/add refs)
3. dump jump target 0x100006100..0x1000061e0 (hactivation branch of the block)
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
                        try:
                            pv = dec(qword(v))
                            s2 = read_cstr(pv, 90)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; cfstr {s2!r}"
                            else:
                                bn = bind_by_addr.get(v)
                                if bn:
                                    ann = f"  ; bind {bn}"
                        except Exception:
                            pass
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

def find_start(anchor, maxback=0x8000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

def bl_callers(target):
    hits = []
    o0 = m.vm_to_off(TEXT)
    for off4 in range(0, 0x3D0000 - 4, 4):
        w = struct.unpack_from("<I", data, o0 + off4)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            if TEXT + off4 + imm26 * 4 == target:
                hits.append(TEXT + off4)
    return hits

# ---- 1. Invalid IMEI/MEID. ----
needle = b"Invalid IMEI/MEID."
i = data.find(needle)
assert i != -1
s = i
while s > 0 and 32 <= data[s - 1] < 127:
    s -= 1
cva = TEXT + s
txt = data[s:i + len(needle)].decode()
print(f"=== 'Invalid IMEI/MEID.' cstring @ {cva:#x}: {txt!r}")

want_low = (cva - TEXT) & 0xFFFFFFFF
pat = struct.pack("<I", want_low)
structs, p = [], 0
while True:
    j = data.find(pat, p)
    if j == -1:
        break
    if j % 8 == 0 and (struct.unpack_from("<Q", data, j)[0] & 0xFFFFFFFF) == want_low:
        lnv = struct.unpack_from("<Q", data, j + 8)[0]
        if lnv == len(txt):
            for seg in m.segments:
                if seg["fileoff"] <= j < seg["fileoff"] + seg["filesize"]:
                    structs.append(seg["vmaddr"] + (j - seg["fileoff"]) - 16)
                    break
    p = j + 1
print(f"structs: {[hex(x) for x in structs]}")

pool_targets = set()
for sva in structs:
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
print(f"pools: {[hex(x) for x in pool_targets]}")

targets = pool_targets | set(structs) | {cva}
o0 = m.vm_to_off(TEXT)
xrefs = []
for off4 in range(0, 0x3D0000 - 8, 4):
    w = struct.unpack_from("<I", data, o0 + off4)[0]
    if (w & 0x9F000000) == 0x90000000:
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
print(f"xrefs: {[(hex(a), hex(v)) for a, v in xrefs]}")
for a, v in xrefs:
    cs = find_start(a)
    print(f"  xref {a:#x} in func {cs and hex(cs)}")
    annotate(a - 0x50, a + 0x40, f"imei xref {a:#x}", mark_addrs=(a,))
    if cs:
        annotate(cs, cs + 0x50, f"head of {cs:#x}")
        up = bl_callers(cs)
        print(f"  func callers: {[hex(x) for x in up]}")

# ---- 2. block literal for 0x100005f28 ----
print("\n=== block literals with invoke=0x100005f28 ===")
want = struct.pack("<I", 0x100005F28)
blocks = []
for seg in m.segments:
    fo, fs, va = seg["fileoff"], seg["filesize"], seg["vmaddr"]
    chunk = data[fo:fo + fs]
    pp = 0
    while True:
        jj = chunk.find(want, pp)
        if jj == -1:
            break
        if jj % 8 == 0:
            # block literal: [flags/reserved][invoke][descriptor] at jj-8? invoke at offset 8
            # check layout: qword at jj == invoke; qword at jj+8 = descriptor
            desc = struct.unpack_from("<Q", chunk, jj + 8)[0]
            dva = (desc & 0xFFFFFFFF) | TEXT if desc else 0
            bva = va + jj - 8  # literal starts 8 bytes before invoke (flags+reserved)
            blocks.append((bva, va + jj, dva))
        pp = jj + 1
for bva, inv, dva in blocks:
    print(f"  literal {bva:#x} invoke={inv:#x} descriptor={dva:#x}")
    # who references literal?
    want_b = bva & 0xFFFFFFFF
    patb = struct.pack("<I", want_b)
    creators = []
    for seg in m.segments:
        fo, fs, va = seg["fileoff"], seg["filesize"], seg["vmaddr"]
        chunk = data[fo:fo + fs]
        pp = 0
        while True:
            jj = chunk.find(patb, pp)
            if jj == -1:
                break
            if jj % 8 == 0 and (struct.unpack_from("<Q", chunk, jj)[0] & 0xFFFFFFFF) == want_b:
                creators.append(va + jj)
            pp = jj + 1
    print(f"    slots holding literal addr: {[hex(x) for x in creators]}")
    # adrp/add refs to those slots and to literal itself
    for tgt in creators + [bva]:
        wnt = tgt & 0xFFFFFFFF
        for off4 in range(0, 0x3D0000 - 8, 4):
            w = struct.unpack_from("<I", data, o0 + off4)[0]
            if (w & 0x9F000000) == 0x90000000:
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
                        if v == tgt:
                            a = TEXT + off4
                            cs = find_start(a)
                            print(f"    ref {a:#x} -> {tgt:#x} in func {cs and hex(cs)}")
                        break

# ---- 3. jump target region ----
annotate(0x100006100, 0x1000061E0, "block hactivation jump target region")
