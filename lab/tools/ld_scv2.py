"""(1) handle_set_value 0x10001dd78..0x10001de94 -- how x27/w27 (SCV result)
    is consumed after the finegrained-fail path; resolve str at 0x100097ee9;
(2) fn_0x10000e4cc -- the pref/ark getter behind fn_0x10001e3f8;
(3) xrefs to data slot 0x1000bdb20 ('SecureCopyValue') and cfstring struct
    for 'SecureCopyValue' -- who writes/sets it."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def _valid(s):
    return bool(s) and all(32 <= ord(c) < 127 for c in s)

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
            if _valid(s): return s
    except Exception: pass
    try:
        sva = dec(qword(cva)); ptr = dec(qword(sva + 16)); ln = qword(sva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if _valid(s): return s
    except Exception: pass
    return ""

def sym(va):
    try:
        s = m.symbol_at(va)
        if isinstance(s, tuple): return s[0]
        if isinstance(s, str) and s and s != "None": return s
    except Exception: pass
    return None

def stub(va):
    try:
        n = m.stub_name(va)
        if n: return n
    except Exception: pass
    return sym(va)

def fn_start(a, span=0x4000):
    p = a
    while p > a - span:
        try:
            if struct.unpack_from("<I", data, m.vm_to_off(p))[0] == 0xD503237F:
                return p
        except Exception:
            return None
        p -= 4
    return None

def disasm(start, end, title, maxn=200):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    n = 0
    off0 = m.vm_to_off(start)
    for insn in md.disasm(data[off0:off0 + (end - start)], start):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try: regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception: pass
        elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            try:
                base = regs.get(p[1])
                if base is not None:
                    imm = p[2][1:]
                    v = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                    regs[p[0]] = v
                    s = cfstr(v) or read_cstr(v)
                    if s: ann = f"  ; {s!r}"
            except Exception: pass
        elif insn.mnemonic in ("ldr", "ldur") and "[" in insn.op_str:
            try:
                dst = p[0]
                mem = insn.op_str[insn.op_str.index("[") + 1:insn.op_str.index("]")]
                if ", #" in mem:
                    rn, is_ = mem.split(", #")
                    base = regs.get(rn)
                    if base is not None:
                        imm = int(is_, 16) if is_[:2] == "0x" else int(is_)
                        addr = base + imm
                        ann = f"  ; [{addr:#x}]"
                        s = cfstr(addr)
                        if not s and 0x1000C0000 <= addr < 0x1000E0000:
                            s = read_cstr(dec(qword(addr)))
                        if s: ann += f" = {s!r}"
                else:
                    base = regs.get(mem.strip())
                    if base is not None:
                        ann = f"  ; [{base:#x}]"
                        s = cfstr(base)
                        if s: ann += f" = {s!r}"
                regs[dst] = None
            except Exception: pass
        elif insn.mnemonic == "bl":
            try:
                tv = int(insn.op_str.lstrip("#"), 16)
                nm = stub(tv)
                if nm: ann = f"  ; {nm}"
            except Exception: pass
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")
        n += 1
        if n >= maxn: break

# 1. the fork continuation
print("### raw string at 0x100097ee9:", repr(read_cstr(0x100097EE9)))
disasm(0x10001DD78, 0x10001DE98, "handle_set_value: finegrained-fail -> SCV -> decision", 140)

# 2. getter
disasm(0x10000E4CC, 0x10000E5C0, "fn_0x10000e4cc (getter)", 100)

# 3. xrefs to slot 0x1000bdb20
print("\n=== code refs (adrp+add) to 0x1000bdb20 ===")
locs = {0x1000BDB20}
# also find cfstring struct for 'SecureCopyValue'
i = data.find(b"SecureCopyValue")
starts = set()
while i != -1:
    s = data.rfind(b"\x00", 0, i) + 1
    end = data.index(b"\x00", i)
    starts.add(TEXT + s)
    i = data.find(b"SecureCopyValue", i + 1)
print("cstring starts:", [hex(s) for s in starts])
for v in range(0x1000A0000, 0x1000E0000, 8):
    try:
        ptr = dec(qword(v + 16)); ln = qword(v + 24)
    except Exception:
        continue
    if ptr in starts and 0 < ln < 400:
        print(f"  cfstring struct {v:#x} -> {read_cstr(ptr, ln)!r}")
        locs.add(v)
for v in range(0x1000A0000, 0x1000E0000, 8):
    try:
        if qword(v) in starts:
            print(f"  ptr slot [{v:#x}]")
            locs.add(v)
    except Exception:
        pass

for off in range(4, min(0xC0000, len(data) - 7), 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFFC00000) != 0x91000000:
        continue
    imm12 = (w >> 10) & 0xFFF
    w2 = struct.unpack_from("<I", data, off - 4)[0]
    if (w2 & 0x9F000000) != 0x90000000:
        continue
    immlo = (w2 >> 29) & 3
    immhi = (w2 >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20): imm -= 1 << 21
    page = ((TEXT + off - 4) & ~0xFFF) + (imm << 12)
    tgt = page + imm12
    if tgt in locs:
        pc = TEXT + off
        st = fn_start(pc)
        st_s = f"{st:#x}" if st else "?"
        print(f"  {pc:#x} -> {tgt:#x} fn={st_s} {sym(st) if st else ''}")
