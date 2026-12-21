"""Resolve pool slots (CFStringRef globals) + all isEntitled: callers with
their entitlement names + the data_ark_remove keys in main + w26 branches.

Pool slot resolution: ldr xN, [pool_addr] -> qword -> if in __cfstring
range, struct+16 = cstring ptr (mask low32|TEXT); else if in cstring
range read directly.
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

# section ranges (keys: name, seg, addr, size, offset)
cfstr_range = []
cstr_range = []
for s in m.sections:
    nm = s["name"].lower()
    if "cfstring" in nm:
        cfstr_range.append((s["addr"], s["addr"] + s["size"]))
    if nm in ("__cstring", "__oslogstring", "__const") and s["seg"] == "__TEXT":
        cstr_range.append((s["addr"], s["addr"] + s["size"]))
print("cfstring ranges:", [hex(a) + "-" + hex(b) for a, b in cfstr_range])
print("cstring-ish ranges:", [hex(a) + "-" + hex(b) for a, b in cstr_range][:8])

def in_ranges(va, rngs):
    return any(a <= va < b for a, b in rngs)

def resolve_cfstring_struct(va):
    """CFConstantString: [0]=isa, [8]=flags, [16]=char* str"""
    try:
        p = dec(qword(va + 16))
        return read_cstr(p)
    except Exception:
        return ""

def resolve_slot(slot_addr):
    """qword at slot -> string"""
    v = qword(slot_addr)
    if v == 0:
        return "(null)"
    dv = dec(v)
    if in_ranges(v, cfstr_range) or in_ranges(dv, cfstr_range):
        base = v if in_ranges(v, cfstr_range) else dv
        s = resolve_cfstring_struct(base)
        return f"CFString({s!r}) @ {base:#x}"
    # direct cstring?
    for cand in (v, dv):
        if in_ranges(cand, cstr_range):
            s = read_cstr(cand)
            if s and all(32 <= ord(c) < 127 for c in s[:40]):
                return f"cstring({s!r}) @ {cand:#x}"
    # maybe the slot holds a CFString struct pointer already handled; else raw
    return f"raw={v:#x} dec={dv:#x} -> {read_cstr(dv, 60)!r}"

# ---- 1. pools of interest ----
print("\n== pool slot resolution ==")
SLOTS = {
    "performMigration isEntitled arg": 0x1003D12C8,
    "performMigration notEntitled err dom": 0x1003D1120,
    "main ark_remove 1": 0x1003D17E8,
    "main ark_remove 2": 0x1003D1938,
    "main ark_remove 3": 0x1003D17F0,
    "main ark_remove 4": 0x1003D1928,
    "main ark_remove 5": 0x1003D17F8,
    "main ark_remove 6": 0x1003D1930,
}
for name, addr in SLOTS.items():
    print(f"  {name} [{addr:#x}]: {resolve_slot(addr)}")

# ---- 2. all isEntitled: callers (stub 0x100350e20) ----
IS_ENT = 0x100350E20
print("\n== isEntitled: call sites (stub 0x100350e20) ==")
o0 = m.vm_to_off(TEXT)
callers = []
for off4 in range(0, 0x3D0000 - 4, 4):
    w = struct.unpack_from("<I", data, o0 + off4)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm26 = w & 0x3FFFFFF
        if imm26 & (1 << 25):
            imm26 -= (1 << 26)
        if TEXT + off4 + imm26 * 4 == IS_ENT:
            callers.append(TEXT + off4)
print(f"count={len(callers)}")

def find_start(anchor, maxback=0x9000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

for c in callers:
    fs = find_start(c)
    # find the adrp/add pool load feeding x2 (3rd arg) within previous 0x40 bytes
    # heuristic: scan back for adrp+add pattern whose add imm -> slot; resolve
    slot_val = "?"
    lo = c - 0x60
    o = m.vm_to_off(lo)
    regs = {}
    for ins in md.disasm(data[o:o + (c - lo) + 4], lo):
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
                    regs[p[0]] = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic == "ldr" and ins.address < c:
            # record last ldr result as candidate slot value holder
            pass
    # simpler: look at the 3 instructions before the bl: often adrp/add/ldr x2
    # -> parse manually: find last 'ldr x2, [xN, #imm]' before bl
    seq = []
    o2 = m.vm_to_off(c - 0x40)
    for ins in md.disasm(data[o2:o2 + 0x44], c - 0x40):
        seq.append(ins)
    slot_addr = None
    # track regs up to the bl
    regs = {}
    for ins in seq:
        if ins.address >= c:
            break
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
                    regs[p[0]] = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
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
                        # this ldr's destination
                        dst = p[0]
                        regs[dst] = ("mem", tgt)
                        if dst in ("x2", "x1", "x0") and slot_addr is None:
                            # candidate: slot holds the entitlement CFString ptr
                            slot_addr = tgt
            except Exception:
                pass
    ent = resolve_slot(slot_addr) if slot_addr else "?"
    print(f"  {c:#x} func={fs and hex(fs)} slot={slot_addr and hex(slot_addr)} -> {ent}")

# ---- 3. w26 branches in main ----
print("\n== w26 assignments in main (0x10033b21c..0x10033d000) ==")
for va in range(0x10033B21C, 0x10033D000, 4):
    w = struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    # mov w26, #imm : 0x52800000 | (imm<<5) | 26  -> sf=0 opc=10 -> 0x52800000
    if (w & 0xFFE003FF) == 0x52800000:
        imm = (w >> 5) & 0xFFFF
        print(f"  {va:#x}  mov w26, #{imm}")
    # movz w26 variants handled above; also 'mov w26, xN' via orr aliases skipped

# ---- 4. path to the w26=1 branch: what condition jumps to 0x10033c2c0? ----
print("\n== branches targeting 0x10033c000..0x10033c2c0 region ==")
for va in range(0x10033B21C, 0x10033C2C0, 4):
    w = struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    # conditional branch imm19
    if (w & 0xFF000010) == 0x54000000:
        imm19 = (w >> 5) & 0x7FFFF
        if imm19 & (1 << 18):
            imm19 -= (1 << 19)
        tgt = va + imm19 * 4
        if 0x10033C000 <= tgt <= 0x10033C2C4:
            cond = w & 0xF
            conds = ["eq","ne","cs","cc","mi","pl","vs","vc","hi","ls","ge","lt","gt","le","al","nv"]
            print(f"  {va:#x} b.{conds[cond]} -> {tgt:#x}")
    # unconditional b
    if (w & 0xFC000000) == 0x14000000:
        imm26 = w & 0x3FFFFFF
        if imm26 & (1 << 25):
            imm26 -= (1 << 26)
        tgt = va + imm26 * 4
        if 0x10033C000 <= tgt <= 0x10033C2C4:
            print(f"  {va:#x} b -> {tgt:#x}")

# dump region just before 0x10033c2c0 to see the condition
print("\n== main region before data_ark_remove branch (0x10033c1e0..0x10033c2c4) ==")
o = m.vm_to_off(0x10033C1E0)
regs = {}
for ins in md.disasm(data[o:o + 0xE4], 0x10033C1E0):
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
                            r = resolve_slot(v)
                            ann = f"  ; slot {r}"
                    except Exception:
                        pass
            except Exception:
                regs[p[0]] = None
        else:
            regs[p[0]] = None
    elif ins.mnemonic in ("ldr", "ldur"):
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
                        s2 = read_cstr(pv, 90)
                        if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                            ann = f"  ; = {s2!r}"
                        else:
                            r = resolve_slot(tgt)
                            if not r.startswith("raw="):
                                ann = f"  ; slot {r}"
                            else:
                                bn = (m.bind_slots if isinstance(m.bind_slots, dict) else {}).get(tgt)
                                if bn:
                                    ann = f"  ; bind {bn}"
                    except Exception:
                        pass
        except Exception:
            pass
    elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"
    print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")
