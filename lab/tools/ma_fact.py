"""Scan for materializations of FactoryActivated cfstring struct 0x1003f3888
(and any pool slot holding it) -> enclosing func + context of each."""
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
    # chained ptr: top-2-bits 0b01/0b11 = bind (not a VA) -> None
    if (v >> 62) & 1:
        return None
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

TARGET = 0x1003F3888

# 1. find pool slots holding it
print("== pool slots holding FactoryActivated struct ==")
for off in range(0, len(data) - 8, 8):
    try:
        v = struct.unpack_from("<Q", data, off)[0]
    except Exception:
        continue
    if (v & 0xFFFFFFFF) == (TARGET & 0xFFFFFFFF) and ((v >> 62) & 1) == 0:
        # translate file off -> va via segments
        for seg in m.segments:
            if seg["fileoff"] <= off < seg["fileoff"] + seg["filesize"]:
                va = seg["vmaddr"] + (off - seg["fileoff"])
                if va >= 0x1003D0000 and va < 0x100404000:
                    print(f"  slot {va:#x}")
                break

# 2. adrp/add materializations of TARGET
o0 = m.vm_to_off(TEXT)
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

hits = []
for va, (rd, page) in sorted(adrp_res.items()):
    for k in range(1, 5):
        a = va + 4 * k
        if a >= TEXT + 0x3D0000:
            break
        w = struct.unpack_from("<I", data, m.vm_to_off(a))[0]
        if (w & 0xFFC00000) == 0x91000000 and (w & 0x1F) == rd and ((w >> 5) & 0x1F) == rd:
            imm12 = (w >> 10) & 0xFFF
            sh = (w >> 22) & 1
            val = page + (imm12 << (12 if sh else 0))
            if val == TARGET:
                hits.append((va, a))
            break
print(f"\n== materializations of FactoryActivated struct: {len(hits)} ==")
for ad, add in hits:
    print(f"  adrp@{ad:#x} add@{add:#x}")

def find_start(anchor, maxback=0x9000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

for ad, add in hits:
    fs = find_start(add)
    print(f"  -> func {fs and hex(fs)}")

# 3. annotate each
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
                            pv = dec(qword(v_))
                            s2 = read_cstr(pv, 90)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; cfstr {s2!r}"
                            else:
                                bn = bind_by_addr.get(v_)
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
                                regs[p[0]] = pv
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

seen = set()
for ad, add in hits:
    fs = find_start(add)
    if fs in seen:
        continue
    seen.add(fs)
    annotate(max(fs, add - 0x60), min(add + 0x60, (fs or add) + 0x700),
             f"FactoryActivated use (func {fs and hex(fs)})", mark_addrs=(add,))
