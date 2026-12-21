"""1. exact bytes around 0x1003c2dbe (the should_hactivate format blob)
2. xrefs to every address inside it -> logging function + callers
3. _dealwith_activation caller contexts (0x1002f2d44, 0x1002fef3c):
   find pacibsp start, dump 30 insns before the call + identify function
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

# ---------- 1. raw format blob ----------
print("=== raw 0x1003c2d70..0x1003c2e80 ===")
ro = m.vm_to_off(0x1003C2D70)
chunk = data[ro:ro + 0x110]
# split on NULs to show exact strings
parts = chunk.split(b"\x00")
off = 0x1003C2D70
for p in parts:
    if p:
        print(f"  {off:#x}: {p[:160]!r}")
    off += len(p) + 1

# find the string containing 'should_hactivate'
target_va = None
i = data.find(b"should_hactivate: %s")
if i != -1:
    s = i
    while s > 0 and data[s - 1] != 0:
        s -= 1
    target_va = TEXT + s
    print(f"\nformat string containing 'should_hactivate: %s' starts at {target_va:#x}:")
    print(f"  {read_cstr(target_va, 300)!r}")

# ---------- 2. xrefs to that string ----------
if target_va:
    o0 = m.vm_to_off(TEXT)
    xrefs = []
    want_low = target_va & 0xFFFFFFFF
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
                    if v == target_va:
                        xrefs.append(TEXT + off4)
                    break
    print(f"\nxrefs to format string: {[hex(x) for x in xrefs]}")
    for x in xrefs:
        annotate(x - 0x60, x + 0x40, f"format xref {x:#x}", mark_addrs=(x,))

# ---------- 3. dealwith callers ----------
for c in (0x1002F2D44, 0x1002FEF3C):
    # find pacibsp start within 0x600 back
    start = None
    for back in range(0, 0x600, 4):
        va = c - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            start = va
            break
    print(f"\ncaller {c:#x}: function start (pacibsp) = {start and hex(start)}")
    if start:
        # dump from call-site - 0x50 to call-site + 0x20
        annotate(c - 0x50, c + 0x20, f"caller {c:#x} around call", mark_addrs=(c,))
        # also dump function head to identify it (first 16 insns)
        annotate(start, start + 0x40, f"head of func {start:#x}")
