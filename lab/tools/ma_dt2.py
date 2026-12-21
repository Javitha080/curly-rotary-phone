"""DeviceType writer function: start, sources, literals, non-internal tail.

- find pacibsp start of the function containing 0x1002ebbf4; dump 0x1002eb700..
  0x1002ebc00 annotated (see x23..x26 origin, _is_internal_build / _is_dev_board
  setters, x20 origin).
- resolve CFString structs: 0x1003eee28, 0x1003eee48, 0x1003eebc8,
  0x1003eeba8, 0x1003eee68, 0x1003eee88, plus every 0x1003eexxx add target
  seen in the window.
- read NSNumber literals 0x1003f9d90, 0x1003f9da8 (isa bind name + int64 value).
- dump non-internal tail 0x1002ebf0c..0x1002ec060.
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

ANCHOR = 0x1002EBBF4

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
        isa = qword(struct_va)
        ptr = dec(qword(struct_va + 16))
        ln = qword(struct_va + 24)
        if 0 < ln < 400:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s):
                return s, isa
    except Exception:
        pass
    return None, None

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

# bind name for an address (isa slots are binds)
bind_by_addr = m.bind_slots if isinstance(m.bind_slots, dict) else {}

def bind_name(addr):
    return bind_by_addr.get(addr)

def annotate_dump(start, end, title):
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
                    # direct cstring?
                    s = read_cstr(v, 70)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        # CFString struct?
                        cs, isa = cfstr_of(v)
                        if cs:
                            ann = f"  ; cfstr {cs!r}"
                        else:
                            # pool -> ptr -> cstring?
                            try:
                                pv = dec(qword(v))
                                s2 = read_cstr(pv, 70)
                                if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                    ann = f"  ; pool-> {s2!r}"
                                else:
                                    # NSNumber literal?
                                    val = qword(v + 8)
                                    ann = f"  ; obj@{v:#x} qword+8={val:#x}"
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
                            cs, isa = cfstr_of(pv)
                            if cs:
                                ann = f"  ; = cfstr {cs!r}"
                                regs[p[0]] = ("s", cs)
                            else:
                                s = read_cstr(pv, 70)
                                if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                                    ann = f"  ; = {s!r}"
                                    regs[p[0]] = ("s", s)
                                else:
                                    bn = bind_name(tgt)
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

# ---------- function start ----------
start = None
for back in range(0, 0x1200, 4):
    va = ANCHOR - back
    if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
        start = va
        break
print(f"function start (pacibsp) = {start and hex(start)}")

if start:
    annotate_dump(start, 0x1002EBB90, "DeviceType init part1 (start..)")
    annotate_dump(0x1002EBF0C, 0x1002EC060, "non-internal tail")

# ---------- literals ----------
print("\n=== literals ===")
for addr in (0x1003EEE28, 0x1003EEE48, 0x1003EEBC8, 0x1003EEBA8,
             0x1003EEE68, 0x1003EEE88, 0x1003EEC48):
    cs, isa = cfstr_of(addr)
    bn = bind_name(addr)
    print(f"  {addr:#x}: cfstr={cs!r} isa={isa and hex(isa)} bind={bn}")
    if cs is None:
        try:
            print(f"      raw qwords: {qword(addr):#x} {qword(addr+8):#x} {qword(addr+16):#x} {qword(addr+24):#x}")
        except Exception as e:
            print(f"      err {e}")

# NSNumber literals: isa (bind) + value
for addr in (0x1003F9D90, 0x1003F9DA8):
    try:
        isa = qword(addr)
        v8 = qword(addr + 8)
        v16 = qword(addr + 16)
        print(f"  NSNumber {addr:#x}: isa={isa:#x} bind={bind_name(addr)} q8={v8:#x}({v8}) q16={v16:#x}({v16})")
    except Exception as e:
        print(f"  {addr:#x} err {e}")
