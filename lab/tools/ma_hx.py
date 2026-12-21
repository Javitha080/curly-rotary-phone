"""Every *Hactivation* string in mobileactivationd + who references it.

1. all cstrings containing 'Hactivation' (any case) -> addresses.
2. for each: find CFString struct(s) in __DATA pointing at it (qword+16 == dec
   cstring, len sane at +24), then find pool slots holding the struct, then
   adrp/add or adrp/ldr code xrefs to those pools -> dump ctx of each xref.
3. also scan code for direct adrp/add -> cstring (pooled strings only).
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

def read_cstr(va, limit=200):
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

# ---------- 1. all Hactivation/OverrideValue cstrings ----------
hits = []
for needle in (b"Hactivation", b"OverrideValue"):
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
        if va not in [h[0] for h in hits]:
            hits.append((va, data[s:e].decode()))
        pos = i + 1

print("=== target cstrings ===")
for va, s in hits:
    print(f"  {va:#x}: {s!r}")

# raw bytes around the 0x10040c4c0 region (fragment analysis)
print("\n=== raw 0x10040c4a0..0x10040c510 ===")
ro = m.vm_to_off(0x10040C4A0)
print(" ", data[ro:ro + 0x70])

# ---------- 2. CFString structs pointing at them ----------
structs = {}  # cstring va -> [struct va]
seg_list = m.segments
for cva, s in hits:
    want_low = (cva - TEXT) & 0xFFFFFFFF   # on-disk chained-fixup: low32=target
    ln = len(s)
    pat = struct.pack("<I", want_low)
    p = 0
    while True:
        j = data.find(pat, p)
        if j == -1:
            break
        if j % 8 == 0:
            raw = struct.unpack_from("<Q", data, j)[0]
            if (raw & 0xFFFFFFFF) == want_low:
                lnv = struct.unpack_from("<Q", data, j + 8)[0]
                if lnv == ln:
                    sva = None
                    for seg in seg_list:
                        if seg["fileoff"] <= j < seg["fileoff"] + seg["filesize"]:
                            sva = seg["vmaddr"] + (j - seg["fileoff"])
                            break
                    if sva is not None:
                        sva -= 16   # j points at the ptr field (struct+16)
                        structs.setdefault(cva, []).append(sva)
        p = j + 1

print("\n=== CFString structs ===")
for cva, s in hits:
    for sva in structs.get(cva, []):
        print(f"  {s!r}: struct @ {sva:#x}")

# ---------- 2b. pool slots holding those structs ----------
pools = {}  # struct va -> [pool slot va]
all_structs = {sva for lst in structs.values() for sva in lst}
for seg in m.segments:
    fo, fs, va, vs = seg["fileoff"], seg["filesize"], seg["vmaddr"], seg["vmsize"]
    chunk = data[fo:fo + fs]
    for sva in all_structs:
        want_low = sva & 0xFFFFFFFF
        pat = struct.pack("<I", want_low)
        p = 0
        while True:
            j = chunk.find(pat, p)
            if j == -1:
                break
            if j % 8 == 0:
                raw = struct.unpack_from("<Q", chunk, j)[0]
                if (raw & 0xFFFFFFFF) == want_low:
                    pools.setdefault(sva, []).append(va + j)
            p = j + 1

print("\n=== pool slots ===")
for sva, slots in pools.items():
    print(f"  struct {sva:#x}: pools {[hex(x) for x in slots]}")

# ---------- 3. code xrefs (adrp+add -> pool) ----------
targets = set()
for sva, slots in pools.items():
    targets.update(slots)
for cva in structs:
    targets.add(cva)  # direct adrp/add -> cstring also possible

o0 = m.vm_to_off(TEXT)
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

print(f"\n=== code xrefs: {len(xrefs)} ===")
for xa, v in xrefs:
    print(f"  {xa:#x} -> {v:#x}")

def dump_ctx(addr, n=22):
    print(f"\n  --- ctx {addr:#x} ---")
    o = m.vm_to_off(addr - 4 * n)
    regs = {}
    for ins in md.disasm(data[o:o + 4 * (n + 8)], addr - 4 * n):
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
                    s = read_cstr(v, 70)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        try:
                            pv = dec(qword(v))
                            s2 = read_cstr(pv, 70)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; pool-> {s2!r}"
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
                            s = read_cstr(pv, 70)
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
        mark = " <<<" if ins.address == addr else ""
        print(f"    {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

for xa, v in xrefs:
    dump_ctx(xa, 22)
