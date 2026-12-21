"""Identify the config class behind should_hactivate and decode its IMP.

- classref @ 0x1003fb038 (loaded by _use_hactivation) -> class_t -> class_ro_t
  -> name + method list; find should_hactivate IMP; dump it.
- dump 2 sibling config methods (is_dev_board, device_supports_dcrt_oob) from
  the same class to see the shared backing store.
- context around cstring 'HactivationEnabled' (0x10040e75a region) and
  'should_hactivate'.
- BL callers of _use_hactivation / _dealwith_activation (fixed find_calls).
- fresh disasm 0x1002f4560..0x1002f45b0 (settle x22-as-key question).
"""
from __future__ import annotations
import pathlib, struct, sys, collections
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

USE_H = 0x1002EC654
DEALWITH = 0x1002F401C
CLASSREF = 0x1003FB038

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

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def find_calls(target):
    sites = []
    for off in range(0, min(len(data) - 4, 0x3D0000), 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFC000000) != 0x94000000:
            continue
        imm26 = w & 0x3FFFFFF
        if imm26 & (1 << 25):
            imm26 -= 1 << 26
        if TEXT + off + imm26 * 4 == target:
            sites.append(TEXT + off)
    return sites

def dump(start, end, title):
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
            base = regs.get(p[1])
            if isinstance(base, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = base + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    s = read_cstr(v, 80)
                    if s and all(32 <= ord(c) < 127 for c in s) and len(s) > 2:
                        ann = f"  ; -> {s!r}"
                    else:
                        # pool slot?
                        try:
                            pv = dec(qword(v))
                            s2 = read_cstr(pv, 80)
                            if s2 and all(32 <= ord(c) < 127 for c in s2) and len(s2) > 2:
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
                        imm = int(is_, 16) if is_.startswith("0x") else int(is_)
                    else:
                        b, imm = inner.strip(), 0
                    bv = regs.get(b)
                    if isinstance(bv, int):
                        pv = dec(qword(bv + imm))
                        s = read_cstr(pv, 80)
                        if s and all(32 <= ord(c) < 127 for c in s) and len(s) > 2:
                            ann = f"  ; = {s!r}"
                            regs[p[0]] = ("str", s)
                        else:
                            regs[p[0]] = ("val", pv)
                            if pv > 0x100000000 and pv < 0x100500000:
                                ann = f"  ; ptr {pv:#x}"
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
        mark = " <<<" if ins.mnemonic in ("b", "b.eq", "b.ne", "cbz", "cbnz", "tbz", "tbnz", "ret", "retab") else ""
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

# ---------- class identification ----------
print("=== classref 0x1003fb038 ===")
raw = qword(CLASSREF)
class_va = dec(raw)
print(f"  raw={raw:#x} -> class object = {class_va:#x}")

def read_ptr(va):
    return dec(qword(va))

# class_t: +0 isa, +8 super, +16 cache, +24 vtable, +32 data(ro)
ro = read_ptr(class_va + 32) & ~0x7
print(f"  class_ro_t = {ro:#x}")
name_va = read_ptr(ro + 24)
print(f"  name ptr = {name_va:#x} -> {read_cstr(name_va)!r}")

# method list at ro+32 (baseMethods)
ml = read_ptr(ro + 32)
print(f"  baseMethods = {ml:#x}")

def parse_method_list(ml_va, label):
    if ml_va == 0:
        print(f"  {label}: none")
        return {}
    flags = dword(ml_va)
    count = dword(ml_va + 4)
    print(f"  {label}: flags={flags:#x} count={count}")
    out = {}
    rel = bool(flags & 0x80000000)
    entry = 12 if rel else 24   # relative method list entry = 12 bytes (selOff, impOff, typesOff? actually 3x int32? no: selOff int32, impOff int32, typesOff int32 -> but classic is 24)
    # classic method_t: sel(8) types(8) imp(8) = 24; relative: selOff(4) impOff(4) typesOff(4)=12
    base = ml_va + 8
    for i in range(count):
        try:
            if rel:
                e = base + i * 12
                sel_off = struct.unpack_from("<i", data, m.vm_to_off(e))[0]
                imp_off = struct.unpack_from("<i", data, m.vm_to_off(e + 4))[0]
                sel_va = (e + sel_off) & 0xFFFFFFFFFFFFFFFF
                imp_va = (e + 4 + imp_off) & 0xFFFFFFFFFFFFFFFF
                # relative sel may be offset to a cstring (older) or to selref ptr
                sel = read_cstr(sel_va, 80)
                if not sel or not all(32 <= ord(c) < 127 for c in sel):
                    # maybe it points at a pointer to string
                    try:
                        sel = read_cstr(dec(qword(sel_va)), 80)
                    except Exception:
                        sel = f"<sel@{sel_va:#x}>"
                out[sel] = imp_va
            else:
                e = base + i * 24
                sel = read_cstr(read_ptr(e), 80)
                imp = read_ptr(e + 16)
                out[sel] = imp
        except Exception as ex:
            print(f"    entry {i} err {ex}")
            break
    return out

methods = parse_method_list(ml, "class methods")
print(f"  parsed {len(methods)} methods")

# also instance methods (ro+40 is baseProtocols; instance methods live in class_ro too?
# For ObjC, instance methods are in class_ro.baseMethods of the CLASS object's ro... actually
# class method list (metaclass) is at isa->ro. Get metaclass:
metaclass = read_ptr(class_va) & ~0x7
mro = read_ptr(metaclass + 32) & ~0x7
mml = read_ptr(mro + 32)
print(f"  metaclass={metaclass:#x} ro={mro:#x} methods={mml:#x}")
mmeths = parse_method_list(mml, "metaclass (class) methods")

# combine: class methods = mmeths, instance = methods
allm = dict(methods)
allm.update(mmeths)
print("\n  all methods:")
for s, imp in sorted(allm.items()):
    mark = "  <<<" if "hactivate" in s.lower() else ""
    print(f"    {s!r} -> {imp:#x}{mark}")

imp = allm.get("should_hactivate")
if imp:
    dump(imp, imp + 0x200, "should_hactivate IMP")

# siblings from same class (config getters) - first 3 non-hactivate with impl
shown = 0
for s, i in sorted(allm.items()):
    if s == "should_hactivate":
        continue
    if shown >= 3:
        break
    if i > TEXT:
        dump(i, i + 0x90, f"sibling {s}")
        shown += 1

# ---------- string contexts ----------
print("\n=== string contexts ===")
for needle in (b"HactivationEnabled", b"should_hactivate", b"Hactivation"):
    pos = 0
    while True:
        i = data.find(needle, pos)
        if i == -1:
            break
        lo = max(0, i - 40)
        ctx = data[lo:i + len(needle) + 40]
        printable = "".join(chr(c) if 32 <= c < 127 else "." for c in ctx)
        print(f"  {TEXT + i:#x}: ...{printable}...")
        pos = i + 1

# ---------- callers ----------
print("\n=== callers of _use_hactivation ===")
for s in find_calls(USE_H):
    print(f"  {s:#x}")
print("=== callers of _dealwith_activation ===")
for s in find_calls(DEALWITH):
    print(f"  {s:#x}")

# ---------- settle the x22 question ----------
dump(0x1002F4560, 0x1002F45B0, "set @0x1002f4588/0x1002f45a8 region")
