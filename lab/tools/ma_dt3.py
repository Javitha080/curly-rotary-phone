"""DeviceType init MIDDLE: the _should_hactivate decision tree.

- full annotated dump 0x1002ebb90..0x1002ebf0c (fuse results, getBoolAnswer,
  OFF switches, internal-build branch, every strb #0x15).
- NSNumber literals 0x1003f9d30/d48/d60/d78/d90/da8: raw qwords + value decode
  (NSConstantIntegerNumber: value likely at +8 or +16).
- cstring dump around 0x10040c4d0 (DisableHactivation / OverrideValue region)
  + xref scan: which code references those cstrings.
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

def dword(va):
    return struct.unpack_from("<I", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr_of(struct_va):
    try:
        ptr = dec(qword(struct_va + 16))
        ln = qword(struct_va + 24)
        if 0 < ln < 400:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s):
                return s
    except Exception:
        pass
    return None

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

bind_by_addr = m.bind_slots if isinstance(m.bind_slots, dict) else {}

def annotate(start, end, title):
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
                    s = read_cstr(v, 70)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        cs = cfstr_of(v)
                        if cs:
                            ann = f"  ; cfstr {cs!r}"
                        else:
                            bn = bind_by_addr.get(v)
                            if bn:
                                ann = f"  ; bind {bn}"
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
                            cs = cfstr_of(pv)
                            if cs:
                                ann = f"  ; = cfstr {cs!r}"
                                regs[p[0]] = ("s", cs)
                            else:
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
        mark = " <<<" if ins.mnemonic in ("ret", "retab") else ""
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

# ---------- 1. init middle ----------
annotate(0x1002EBB90, 0x1002EBF0C, "DeviceType init MIDDLE")

# ---------- 2. NSNumber constants ----------
print("\n=== NSNumber/CFString constants 0x1003f9d30..0x1003f9db8 ===")
for addr in range(0x1003F9D30, 0x1003F9DC0, 0x18):
    try:
        q0 = qword(addr)
        q8 = qword(addr + 8)
        q16 = qword(addr + 16)
        q24 = qword(addr + 24) if addr + 24 < 0x1003F9DC0 else 0
        bn = bind_by_addr.get(addr)
        cs = cfstr_of(addr)
        print(f"  {addr:#x}: bind={bn} q0={q0:#x} q8={q8:#x}({q8}) q16={q16:#x} q24={q24:#x} cfstr={cs!r}")
    except Exception as e:
        print(f"  {addr:#x} err {e}")

# ---------- 3. DisableHactivation string region ----------
print("\n=== cstrings around 0x10040c4d0 ===")
region_start = 0x10040C300
off = m.vm_to_off(region_start)
chunk = data[off:off + 0x600]
i = 0
strs = []
while i < len(chunk):
    if 32 <= chunk[i] < 127:
        j = i
        while j < len(chunk) and 32 <= chunk[j] < 127:
            j += 1
        if j < len(chunk) and chunk[j] == 0 and j - i >= 4:
            s = chunk[i:j].decode()
            strs.append((region_start + i, s))
            i = j + 1
            continue
    i += 1
for va, s in strs:
    print(f"  {va:#x}: {s!r}")

# xref scan for 'Hactivation' cstrings (adrp+add pairs)
print("\n=== xrefs to DisableHactivation-ish cstrings ===")
targets = [va for va, s in strs if "activation" in s.lower() or "Override" in s or "Key" in s]
o0 = m.vm_to_off(TEXT)
for off4 in range(0, 0x3D0000 - 8, 4):
    w = struct.unpack_from("<I", data, o0 + off4)[0]
    if (w & 0x9F000000) == 0x10000000:  # adrp
        rd = w & 0x1F
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = ((immhi << 2) | immlo)
        if imm & (1 << 20):
            imm -= (1 << 21)
        page = (TEXT + off4) & ~0xFFF
        tgt_page = page + (imm << 12)
        # look at next 1-3 insns for add rd, rd, #imm12
        for k in range(1, 4):
            w2 = struct.unpack_from("<I", data, o0 + off4 + 4 * k)[0]
            if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd and (w2 & 0x1F) == rd:
                imm12 = (w2 >> 10) & 0xFFF
                v = tgt_page + imm12
                if v in targets:
                    nm = stub(TEXT + off4)
                    print(f"  {TEXT+off4:#x}: -> {v:#x} {read_cstr(v,60)!r}  (next: {nm or ''})")
                break
