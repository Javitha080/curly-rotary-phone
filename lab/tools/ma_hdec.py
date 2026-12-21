"""DECISIVE: the Hactivation short-circuit.
(1) full dump of _use_hactivation @ 0x1002ec654 (what does it read?)
(2) full dump of _dealwith_activation @ 0x1002f401c..0x1002f4700 (gate before
    the ActivationState writes; what calls it)
(3) BL callers of both
(4) code refs (adrp+add direct AND pool-following) to:
    HactivationEnabled, DisableHactivation, Hactivation, AllowFactoryActivation,
    UseProductionCertificates, EnforceValidActivationRecord, certify-me
    -> context dumps to see who reads/writes each
"""
from __future__ import annotations
import pathlib, struct, sys, collections
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

USE_H = 0x1002EC654
DEALWITH = 0x1002F401C

WANTED = [b"HactivationEnabled", b"DisableHactivation", b"AllowFactoryActivation",
          b"UseProductionCertificates", b"EnforceValidActivationRecord",
          b"certify-me", b"Hactivation"]

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr_of(struct_va):
    try:
        ptr = dec(qword(struct_va + 16))
        ln = qword(struct_va + 24)
        if 0 < ln < 400:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s):
                return s
    except Exception:
        pass
    return None

def resolve_ptr(pv):
    s = cfstr_of(pv)
    if s:
        return s
    try:
        s2 = read_cstr(pv, 120)
        if s2 and all(32 <= ord(c) < 127 for c in s2) and 3 <= len(s2) <= 120:
            return s2
    except Exception:
        pass
    return None

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def dump(start, end, title):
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
            base = regs.get(p[1])
            if isinstance(base, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = base + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    s = resolve_ptr(dec(v)) or cfstr_of(v)
                    if s:
                        ann = f"  ; -> {s!r}"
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
                        imm = int(is_, 16) if is_.startswith("0x") else int(is_)
                    else:
                        b, imm = inner.strip(), 0
                    bv = regs.get(b)
                    if isinstance(bv, int):
                        pv = dec(qword(bv + imm))
                        s = resolve_ptr(pv)
                        regs[p[0]] = s if s else None
                        if s:
                            ann = f"  ; = {s!r}"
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
        mark = " <<<" if ins.mnemonic in ("b", "b.eq", "b.ne", "cbz", "cbnz", "tbz", "tbnz", "ret", "retab") else ""
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

# (1) _use_hactivation
dump(USE_H, USE_H + 0x180, "_use_hactivation")

# (2) _dealwith_activation
dump(DEALWITH, 0x1002F4700, "_dealwith_activation")

# (3) callers
print("\n=== callers of _use_hactivation ===")
for s in find_calls(USE_H):
    print(f"  {s:#x}")
print("=== callers of _dealwith_activation ===")
for s in find_calls(DEALWITH):
    print(f"  {s:#x}")

# (4) string refs
# locate cstrings + structs
structs = {}  # struct fileoff -> display
for t in WANTED:
    pos = 0
    while True:
        i = data.find(t, pos)
        if i == -1:
            break
        if i == 0 or data[i - 1] < 32 or data[i - 1] > 126:
            e = data.find(b"\x00", i)
            s = data[i:e]
            if s == t:
                # find struct pointing here
                cva = TEXT + i
                for off in range(0, len(data) - 24, 8):
                    if dec(struct.unpack_from("<Q", data, off + 16)[0]) == cva:
                        structs[off] = s.decode()
                        break
        pos = i + 1

print("\n=== cfstring structs ===")
for off, s in sorted(structs.items(), key=lambda x: TEXT + x[0]):
    print(f"  {TEXT + off:#x}  {s!r}")

struct_vas = {TEXT + off for off in structs}

# scan code for refs (adrp+add direct, adrp+add->pool->value, adrp+ldr)
refs = []
for off in range(0, min(len(data) - 4, 0x3D0000), 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0x9F000000) != 0x90000000:
        continue
    rd = w & 0x1F
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    im = (immhi << 2) | immlo
    if im & (1 << 20):
        im -= 1 << 21
    page = ((TEXT + off) & ~0xFFF) + (im << 12)
    for b in range(1, 9):
        ob = off + 4 * b
        if ob + 4 > len(data):
            break
        wb = struct.unpack_from("<I", data, ob)[0]
        if (wb & 0xFFC00000) == 0x91000000 and ((wb >> 5) & 0x1F) == rd:
            imm12 = (wb >> 10) & 0xFFF
            tgt = page + imm12
            try:
                to = m.vm_to_off(tgt)
            except Exception:
                to = None
            if to is not None:
                if to in structs:
                    refs.append((TEXT + off, structs[to]))
                else:
                    # maybe pool: value at tgt = struct va
                    try:
                        pv = dec(struct.unpack_from("<Q", data, to)[0])
                        pvo = pv - TEXT
                        if 0 <= pvo < len(data) - 24 and pvo in structs:
                            refs.append((TEXT + off, structs[pvo]))
                        else:
                            s = resolve_ptr(pv)
                            if s in [structs[x] for x in structs]:
                                refs.append((TEXT + off, s))
                    except Exception:
                        pass
            break
        if (wb & 0xFFC00000) == 0xF9400000 and ((wb >> 5) & 0x1F) == rd:
            imm12 = (wb >> 10) & 0xFFF
            tgt = page + imm12 * 8
            try:
                to = m.vm_to_off(tgt)
                pv = dec(struct.unpack_from("<Q", data, to)[0])
                pvo = pv - TEXT
                if 0 <= pvo < len(data) - 24 and pvo in structs:
                    refs.append((TEXT + off, structs[pvo]))
            except Exception:
                pass
            break

print(f"\n=== {len(refs)} code refs ===")
by_target = collections.defaultdict(list)
for r, s in refs:
    by_target[s].append(r)
for s in sorted(by_target):
    print(f"\n-- {s!r}: {len(by_target[s])} refs --")
    for r in sorted(by_target[s]):
        # context: 10 before, 4 after
        o = m.vm_to_off(r - 40)
        lines = []
        regs = {}
        for ins in md.disasm(data[o:o + 56], r - 40):
            ann = ""
            p = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "adrp":
                try:
                    regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
                except Exception:
                    regs[p[0]] = None
            elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
                base = regs.get(p[1])
                if isinstance(base, int):
                    try:
                        imm_s = ins.op_str.split(", ")[2][1:]
                        v = base + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                        regs[p[0]] = v
                        ss = resolve_ptr(dec(v)) or cfstr_of(v)
                        if ss:
                            ann = f"  ; -> {ss!r}"
                    except Exception:
                        regs[p[0]] = None
                else:
                    regs[p[0]] = None
            elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
                nm = stub(int(ins.op_str.lstrip("#"), 16))
                if nm:
                    ann = f"  ; {nm}"
            mark = " <<<REF" if ins.address == r else ""
            lines.append(f"    {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")
        print(f"  ref {r:#x}")
        for ln in lines:
            print(ln)
