"""1. Resolve startup maLog format structs 0x1003f96e8 / 0x1003f9708 (main property dump).
2. Resolve pools 0x1003d148, 0x1003d160, 0x1003d348 (dict keys / isEqualToString target).
3. Identify func 0x10030dda8 (caller of the hactivation NSNumber builder):
   dump head + all cstring refs inside -> name / log strings / selector.
4. Dump func 0x10030c0c4 body around dict construction to see the key used for
   the should_hactivation NSNumber (pool 0x1003d148?).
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

# 1. format structs
for sva in (0x1003F96E8, 0x1003F9708, 0x1003F96C8, 0x1003F9728):
    try:
        ptr = dec(qword(sva + 16))
        ln = qword(sva + 24)
        print(f"struct {sva:#x}: ptr={ptr:#x} len={ln} str={read_cstr(ptr, int(ln) if 0 < ln < 400 else 120)!r}")
    except Exception as e:
        print(f"struct {sva:#x}: ERR {e}")

# 2. pools
for pool in (0x1003D1D48, 0x1003D1D60, 0x1003D1348, 0x1003D1120, 0x1003D1340):
    raw = qword(pool)
    pv = dec(raw)
    s = read_cstr(pv, 100)
    ok = bool(s) and all(32 <= ord(c) < 127 for c in s) and len(s) > 2
    if ok:
        print(f"pool {pool:#x}: -> {pv:#x} {s!r}")
    else:
        try:
            ptr = dec(qword(pv + 16))
            ln = qword(pv + 24)
            s2 = read_cstr(ptr, int(ln)) if 0 < ln < 400 else ""
            print(f"pool {pool:#x}: pv={pv:#x} cfstr {s2!r}")
        except Exception as e:
            print(f"pool {pool:#x}: raw={raw:#x} pv={pv:#x} ({e})")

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

# 3. func 0x10030dda8
annotate(0x10030DDA8, 0x10030DDA8 + 0xC0, "func 0x10030dda8 head")
# scan its extent for cstring refs: walk up to 0x1200 bytes
print("\n--- string refs inside 0x10030dda8..+0x1200 ---")
o0 = m.vm_to_off(TEXT)
end_va = 0x10030DDA8 + 0x1200
for off4 in range(0, (end_va - 0x10030DDA8), 4):
    va = 0x10030DDA8 + off4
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
        for k in range(1, 6):
            w2 = struct.unpack_from("<I", data, m.vm_to_off(va) + 4 * k)[0]
            if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
                imm12 = (w2 >> 10) & 0xFFF
                v = tgt_page + imm12
                s = read_cstr(v, 90)
                if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                    print(f"  {va:#x} -> {v:#x} {s!r}")
                break

# 4. dict construction in 0x10030c0c4 around the NSNumber
annotate(0x10030C550, 0x10030C640, "dict build around hactivation NSNumber")
