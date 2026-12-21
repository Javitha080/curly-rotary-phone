"""For every bl to _data_ark_set (0x1002e1788): walk back 0x60 bytes,
track adrp/add/ldr/mov through regs, resolve x2 (key) and x3 (value)
-> print (call_site, func, key, value). Same for _data_ark_copy? no.
Also: find 'FactoryActivated' pool slot materializations (cfstring struct
for cstring 0x1003bd38f / 0x10040bb68).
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
bind_by_addr = m.bind_slots if isinstance(m.bind_slots, dict) else {}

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

def resolve_val(v):
    """a register-resolved value: int VA -> string guess"""
    if not isinstance(v, int):
        return repr(v)
    # direct cstring?
    s = read_cstr(v, 80)
    if s and len(s) > 1 and all(32 <= ord(c) < 127 for c in s):
        return f"str {s!r}"
    # cfstring struct?
    try:
        p = dec(qword(v + 16))
        s = read_cstr(p, 80)
        if s and len(s) > 1 and all(32 <= ord(c) < 127 for c in s):
            return f"CFString {s!r}"
    except Exception:
        pass
    # pool slot contents?
    try:
        pv = dec(qword(v))
        s = read_cstr(pv, 80)
        if s and len(s) > 1 and all(32 <= ord(c) < 127 for c in s):
            return f"slot-> {s!r}"
    except Exception:
        pass
    bn = bind_by_addr.get(v)
    if bn:
        return f"bind {bn}"
    return f"{v:#x}"

def find_start(anchor, maxback=0x9000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

# ---- find all data_ark_set call sites ----
SET = 0x1002E1788
o0 = m.vm_to_off(TEXT)
sites = []
for off4 in range(0, 0x3D0000 - 4, 4):
    w = struct.unpack_from("<I", data, o0 + off4)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm26 = w & 0x3FFFFFF
        if imm26 & (1 << 25):
            imm26 -= (1 << 26)
        if TEXT + off4 + imm26 * 4 == SET:
            sites.append(TEXT + off4)
print(f"data_ark_set call sites: {len(sites)}")

def resolve_args(call_va, back=0x70):
    """track regs backwards window; return dict of reg->value at call"""
    lo = call_va - back
    o = m.vm_to_off(lo)
    regs = {}
    for ins in md.disasm(data[o:o + back + 4], lo):
        if ins.address >= call_va:
            break
        p = [x.strip() for x in ins.op_str.split(",")]
        try:
            if ins.mnemonic == "adrp":
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
                b_ = regs.get(p[1])
                if isinstance(b_, int):
                    imm_s = ins.op_str.split(", ")[2][1:]
                    regs[p[0]] = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                else:
                    regs[p[0]] = None
            elif ins.mnemonic in ("ldr", "ldur"):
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
                            s = read_cstr(pv, 80)
                            if s and len(s) > 1 and all(32 <= ord(c) < 127 for c in s):
                                regs[p[0]] = pv  # resolved cstring via cfstring/pool
                            else:
                                # maybe the slot itself is a CFString ptr
                                regs[p[0]] = tgt  # unresolved; resolve_val handles
                        except Exception:
                            regs[p[0]] = None
                    else:
                        regs[p[0]] = None
                else:
                    regs[p[0]] = None
            elif ins.mnemonic == "mov" and len(p) == 2:
                if p[1].startswith("#"):
                    try:
                        regs[p[0]] = int(p[1][1:], 0)
                    except Exception:
                        regs[p[0]] = None
                else:
                    regs[p[0]] = regs.get(p[1])
            elif ins.mnemonic in ("str", "stp"):
                pass
        except Exception:
            pass
    return regs

for c in sites:
    fs = find_start(c)
    regs = resolve_args(c)
    key = resolve_val(regs.get("x2"))
    val = resolve_val(regs.get("x3"))
    w4 = regs.get("w4")
    print(f"  {c:#x} func={fs and hex(fs)}  key={key}  value={val}  w4={w4}")

# ---- FactoryActivated pool/struct refs ----
print("\n== FactoryActivated cfstring struct refs ==")
# find struct whose +16 cstring == 0x1003bd38f
for s in m.sections:
    if s["name"] == "__cfstring":
        lo, hi = s["addr"], s["addr"] + s["size"]
        break
for va in range(lo, hi, 16):
    try:
        p = dec(qword(va + 16))
        if p in (0x1003BD38F, 0x10040BB68):
            print(f"  struct {va:#x} -> {read_cstr(p)!r}")
    except Exception:
        pass
