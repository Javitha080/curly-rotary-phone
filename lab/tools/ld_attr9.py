"""Runtime attr-set callers: every bl to data_ark_set_attr (0x10000eb30) and
_data_ark_set_attr_nolock (0x10000ec48) OUTSIDE load_preferences (fn
0x100011240), with the w3 type immediate and x1/x2 domain/key sources.
Also: any 'mov w3, #9' / '#0xa' near those calls (attr9 / attr10 setters)."""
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

def bl_callers(target, hi=0xC0000):
    out = []
    for off in range(0, min(hi, len(data) - 3), 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000: imm -= 0x4000000
            pc = TEXT + off
            if pc + (imm << 2) == target:
                out.append(pc)
    return out

# For each caller: look back up to 24 insns for the last mov w3 immediate
# and any adrp/add resolving domain/key strings.
def analyze_call(pc):
    insns = []
    for off in range(pc - 4, pc - 4 - 96, -4):
        w = struct.unpack_from("<I", data, m.vm_to_off(off))[0]
        insns.append((TEXT + off, w))
    insns.reverse()
    w3 = None
    dom = key = None
    regs = {}
    for va, w in insns:
        # MOVZ/MOVK w3
        if (w & 0xFF800000) == 0x52800000 and (w & 0x1F) == 3:  # MOVZ Wd
            imm = (w >> 5) & 0xFFFF
            hw = (w >> 21) & 3
            if hw == 0:
                w3 = imm
        # adrp + add pattern for strings
        if (w & 0x9F000000) == 0x90000000:
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20): imm -= 1 << 21
            rd = w & 0x1F
            page = (va & ~0xFFF) + (imm << 12)
            regs[rd] = page
        elif (w & 0xFFC00000) == 0x91000000:
            rd = w & 0x1F
            rn = (w >> 5) & 0x1F
            imm12 = (w >> 10) & 0xFFF
            if rn in regs and rd == rn:
                regs[rd] = regs[rn] + imm12
            elif rn in regs:
                tgt = regs[rn] + imm12
                s = cfstr(tgt) or read_cstr(tgt)
                if s:
                    if rd == 1: dom = s
                    elif rd == 2: key = s
    return w3, dom, key


for fn in (0x10000EB30, 0x10000EC48):
    print(f"=== callers of {fn:#x} ===")
    for c in bl_callers(fn):
        st = fn_start(c)
        if st == 0x100011240:  # load_preferences
            continue
        w3, dom, key = analyze_call(c)
        st_s = f"{st:#x}" if st else "?"
        print(f"  {c:#x} fn={st_s} type={w3} domain={dom!r} key={key!r} {sym(st) if st else ''}")

# also: who references cfstring structs for attr-meaning strings?
print("\n=== attr-name strings (RemoveProhibited/SetProhibited/etc) ===")
for needle in (b"RemoveProhibited", b"SetProhibited", b"ImmutableValue", b"SecureCopyValue"):
    i = data.find(needle)
    while i != -1:
        s = data.rfind(b"\x00", 0, i) + 1
        end = data.index(b"\x00", i)
        print(f"  {TEXT + s:#x} = {data[s:end].decode('utf-8', 'replace')!r}")
        i = data.find(needle, i + 1)
