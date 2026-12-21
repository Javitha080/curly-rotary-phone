"""Xrefs for the unbrick trigger surface:
- 'Unbrick requested by %@' (0x1003f78c8) -> which handler? command name?
- 'com.apple.mobile.lockdown.activation_state' / '.brick_state' ->
  notify_post? notify_register? (our proven notify channel!)
- 'Unbrick failed.'
Uses CFString struct -> pool -> adrp/add machinery.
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

NEEDLES = [
    b"Unbrick requested by %@",
    b"com.apple.mobile.lockdown.activation_state",
    b"com.apple.mobile.lockdown.brick_state",
    b"Unbrick failed.",
]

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

# collect full cstrings
cstrs = []
for needle in NEEDLES:
    pos = 0
    while True:
        i = data.find(needle, pos)
        if i == -1:
            break
        s = i
        while s > 0 and 32 <= data[s - 1] < 127:
            s -= 1
        e = i
        while e < len(data) and 32 <= data[e] < 127:
            e += 1
        va = TEXT + s
        txt = data[s:e].decode()
        if (va, txt) not in cstrs:
            cstrs.append((va, txt))
        pos = i + 1

print("=== cstrings ===")
for va, txt in cstrs:
    print(f"  {va:#x}: {txt!r}")

# structs
structs = {}
for cva, txt in cstrs:
    want_low = (cva - TEXT) & 0xFFFFFFFF
    pat = struct.pack("<I", want_low)
    p = 0
    while True:
        j = data.find(pat, p)
        if j == -1:
            break
        if j % 8 == 0 and (struct.unpack_from("<Q", data, j)[0] & 0xFFFFFFFF) == want_low:
            lnv = struct.unpack_from("<Q", data, j + 8)[0]
            if lnv == len(txt):
                for seg in m.segments:
                    if seg["fileoff"] <= j < seg["fileoff"] + seg["filesize"]:
                        structs.setdefault(cva, []).append(seg["vmaddr"] + (j - seg["fileoff"]) - 16)
                        break
        p = j + 1

# pools
pool_targets = set()
for cva, lst in structs.items():
    for sva in lst:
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

print("\n=== structs ===")
for cva, lst in structs.items():
    print(f"  {read_cstr(cva, 60)!r}: {[hex(x) for x in lst]}")
print(f"pools: {[hex(x) for x in sorted(pool_targets)]}")

targets = pool_targets | {s for lst in structs.values() for s in lst} | {cva for cva, _ in cstrs}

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

# adrp/add xrefs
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

print(f"\n=== xrefs: {len(xrefs)} ===")
for a, v in xrefs:
    label = read_cstr(v, 50) if v in [c for c, _ in cstrs] else ""
    print(f"  {a:#x} -> {v:#x} {label!r}")
    annotate(a - 0x40, a + 0x50, f"xref {a:#x}", mark_addrs=(a,))
