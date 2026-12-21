"""Identify func 0x100005f28 and decode its hactivation branch.
1. dump 0x100006060..0x1000061c0 (Activated compare + jump target)
2. cstring/selector refs inside 0x100005f28..0x100006800
3. method-list search: entries whose imp == 0x100005f28
   (relative: int32@+8, entry+off; absolute: qword@+16 low32)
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
TARGET = 0x100005F28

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
        elif ins.mnemonic == "ldr" or ins.mnemonic == "ldur":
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

# 1. jump target region
annotate(0x100006060, 0x1000061C0, "hactivation branch + Activated compare")

# 2. string refs in function
print("\n=== string refs 0x100005f28..0x100006800 ===")
o0 = m.vm_to_off(TEXT)
for va in range(0x100005F28, 0x100006800, 4):
    w = struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    if (w & 0x9F000000) == 0x90000000:
        rd = w & 0x1F
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = ((immhi << 2) | immlo)
        if imm & (1 << 20):
            imm -= (1 << 21)
        page = va & ~0xFFF
        tgt_page = page + (imm << 12)
        for k in range(1, 7):
            w2 = struct.unpack_from("<I", data, m.vm_to_off(va) + 4 * k)[0]
            if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
                imm12 = (w2 >> 10) & 0xFFF
                v = tgt_page + imm12
                s = read_cstr(v, 90)
                if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                    print(f"  {va:#x} -> {v:#x} {s!r}")
                break
            # also ldr-pool form: adrp+ldr
            if (w2 & 0xFFC00000) == 0xF9400000 and ((w2 >> 5) & 0x1F) == rd:
                imm12 = ((w2 >> 10) & 0xFFF) * 8
                v = tgt_page + imm12
                try:
                    pv = dec(qword(v))
                    s = read_cstr(pv, 90)
                    if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                        print(f"  {va:#x} -> pool {v:#x} -> {pv:#x} {s!r}")
                except Exception:
                    pass
                break

# 3. method-list search
print("\n=== methlist entries with imp == 0x100005f28 ===")
tgt_low = TARGET & 0xFFFFFFFF
hits = []
for seg in m.segments:
    fo, fs, va = seg["fileoff"], seg["filesize"], seg["vmaddr"]
    chunk = data[fo:fo + fs]
    # relative entries: imp field int32 at entry+8, entry+off == TARGET
    for off in range(0, len(chunk) - 12, 4):
        try:
            imp_off = struct.unpack_from("<i", chunk, off + 8)[0]
            entry_va = va + off
            if (entry_va + imp_off) & 0xFFFFFFFF == tgt_low and (entry_va + imp_off) >> 32 == TARGET >> 32:
                name_off = struct.unpack_from("<i", chunk, off)[0]
                name_va = entry_va + name_off
                nm = read_cstr(name_va, 80)
                if nm and all(32 <= ord(c) < 127 for c in nm) and len(nm) > 2:
                    hits.append(("rel", entry_va, nm))
        except Exception:
            pass
        # absolute: qword at off+16 low32
        try:
            if off + 24 <= len(chunk):
                imp = struct.unpack_from("<Q", chunk, off + 16)[0]
                if (imp & 0xFFFFFFFF) == tgt_low and (imp >> 32) in (0x800, 0x100, 0):
                    name_ptr = struct.unpack_from("<Q", chunk, off)[0]
                    if (name_ptr & 0xFFFFFFFF00000000) in (0x800000000, 0x100000000, 0):
                        nm = read_cstr(dec(name_ptr), 80)
                        if nm and all(32 <= ord(c) < 127 for c in nm) and len(nm) > 2:
                            hits.append(("abs", va + off, nm))
        except Exception:
            pass
seen = set()
for kind, ev, nm in hits:
    if nm not in seen:
        seen.add(nm)
        print(f"  {kind} entry={ev:#x} selector={nm!r}")
if not hits:
    print("  no method-list match")
