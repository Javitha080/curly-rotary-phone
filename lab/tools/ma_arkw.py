"""Find every writer of ActivationState='Activated':
1. resolve pool slot 0x1003d1348 -> 'Activated' cfstring struct VA
2. scan __text for adrp/add pairs materializing 0x1003d1348 (pool load)
   AND for adrp/add materializing the cfstring struct VA directly
3. for each hit: find enclosing function (pacibsp back-walk), annotate
   +/-0x60 to identify the data_ark_set call + gates
4. also dump cstrings containing: Factory, Salvage, SalvageState, Recerity,
   Repair, forced, 'Setting activation'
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

# ---- 1. resolve 'Activated' cfstring struct ----
POOL_ACT = 0x1003D1348
v = qword(POOL_ACT)
act_struct = dec(v)
act_str_addr = dec(qword(act_struct + 16))
print(f"pool 0x1003d1348 -> struct {act_struct:#x} -> cstring {act_str_addr:#x} {read_cstr(act_str_addr)!r}")

# also the literal 'Unactivated' pool 0x1003d1340 for completeness
v2 = qword(0x1003D1340)
un_struct = dec(v2)
un_str = dec(qword(un_struct + 16))
print(f"pool 0x1003d1340 -> struct {un_struct:#x} -> {read_cstr(un_str)!r}")

# ---- 2. scan for materialization of pool addr / struct addr ----
targets = {POOL_ACT: "pool_Activated", act_struct: "cfstr_Activated"}
hits = {k: [] for k in targets}

o0 = m.vm_to_off(TEXT)
# precompute adrp results
adrp_res = {}
for off4 in range(0, 0x3D0000 - 4, 4):
    w = struct.unpack_from("<I", data, o0 + off4)[0]
    if (w & 0x9F000000) == 0x90000000:
        rd = w & 0x1F
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        adrp_res[TEXT + off4] = (rd, (TEXT + off4 & ~0xFFF) + (imm << 12))

# walk: for each adrp, check following add (same rd) reaching a target,
# or ldr directly off adrp+imm
for va, (rd, page) in sorted(adrp_res.items()):
    # check add rd, rd, #imm within next 4 instrs
    for k in range(1, 5):
        a = va + 4 * k
        if a >= TEXT + 0x3D0000:
            break
        w = struct.unpack_from("<I", data, m.vm_to_off(a))[0]
        # ADD (imm) 64-bit: sf=1 op=0 S=0 -> 0x91000000
        if (w & 0xFFC00000) == 0x91000000 and (w & 0x1F) == rd and ((w >> 5) & 0x1F) == rd:
            imm12 = (w >> 10) & 0xFFF
            sh = (w >> 22) & 1
            val = page + (imm12 << (12 if sh else 0))
            if val in targets:
                hits[val].append((va, a))
            break  # first add off this adrp only (approx)

for tva, name in targets.items():
    print(f"\n== materializations of {name} ({tva:#x}): {len(hits[tva])} ==")
    for adrp_va, add_va in hits[tva]:
        print(f"  adrp@{adrp_va:#x} add@{add_va:#x}")

# ---- 3. enclosing function + context ----
def find_start(anchor, maxback=0x9000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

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
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v_
                    s = read_cstr(v_, 90)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        try:
                            if v_ in targets:
                                ann = f"  ; {targets[v_]}"
                            else:
                                pv = dec(qword(v_))
                                s2 = read_cstr(pv, 90)
                                if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                    ann = f"  ; cfstr {s2!r}"
                                else:
                                    bn = (m.bind_slots if isinstance(m.bind_slots, dict) else {}).get(v_)
                                    if bn:
                                        ann = f"  ; bind {bn}"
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
                                regs[p[0]] = ("s", s2)
                            else:
                                bn = (m.bind_slots if isinstance(m.bind_slots, dict) else {}).get(tgt)
                                if bn:
                                    ann = f"  ; bind {bn}"
                                elif tgt in targets:
                                    ann = f"  ; {targets[tgt]}"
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

# dedupe by enclosing function
seen = set()
for tva in targets:
    for adrp_va, add_va in hits[tva]:
        fs = find_start(add_va)
        if fs in seen:
            continue
        seen.add(fs)
        annotate(max(fs, add_va - 0x70), min(add_va + 0x50, fs + 0x600),
                 f"ActivationState writer (func {fs and hex(fs)})", mark_addrs=(add_va,))

# ---- 4. keyword cstrings ----
print("\n== keyword cstrings ==")
for kw in (b"Factory", b"alvage", b"eceri", b"epair", b"orced", b"etting activation",
           b"hactivate", b"short circuit", b"BrickState", b"Unbrick", b"yunbrick"):
    p = 0
    while True:
        j = data.find(kw, p)
        if j == -1:
            break
        s = j
        while s > 0 and 32 <= data[s - 1] < 127:
            s -= 1
        e = j
        while e < len(data) and 32 <= data[e] < 127:
            e += 1
        txt = data[s:e].decode("utf-8", "replace")
        if len(txt) < 120:
            print(f"  {TEXT+s:#x} {txt!r}")
        p = j + 1
