"""_should_hactivate writers (ivar offset 0x15) + correct method-list decode.

1. locate selector cstring 'should_hactivate' in __objc_methname.
2. raw dump of method list @0x100352948; brute-force decode each 12-byte
   entry: try bases {entry, entry+0/4/8, list} for each of the 3 int32
   fields against printable cstrings; classify selector (in methname),
   types (type-encoding pattern), imp (code addr).
3. STRB/STURB scan for imm=0x15 -> every writer of _should_hactivate; ctx.
4. LDRB scan (getters) to confirm.
5. dump DeviceType init (from decoded list) -> shows the data source.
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

ML = 0x100352948
IVAR_OFF = 0x15

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dword(va):
    return struct.unpack_from("<I", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=80):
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

secs = getattr(m, "sections", []) or []
methname = None
for s in secs:
    if isinstance(s, dict) and "methname" in str(s.get("name", "")):
        methname = (s["addr"], s["addr"] + s["size"])
        break
print(f"methname: {methname and (hex(methname[0]), hex(methname[1]))}")

TYPE_CHARS = set("v@BifdqQcs*:^{([")

def looks_selector(s):
    if not s or not all(32 <= ord(c) < 127 for c in s) or len(s) < 2 or len(s) > 60:
        return False
    if methname is None:
        return True
    return None  # decided by caller via addr

def looks_types(s):
    if not s or len(s) > 50 or len(s) < 2:
        return False
    if s[0] in TYPE_CHARS and any(c.isdigit() for c in s):
        return True
    if s.startswith("r^") or s.startswith("@?"):
        return True
    return False

# ---------- 1. selector address ----------
sel_va = None
pos = methname[0] if methname else 0
while True:
    i = data.find(b"should_hactivate\x00", pos if methname else 0)
    if i == -1:
        break
    va = TEXT + i
    if methname is None or methname[0] <= va < methname[1]:
        sel_va = va
        break
    pos = i + 1
print(f"'should_hactivate' selector @ {sel_va and hex(sel_va)}")

# ---------- 2. method list ----------
flags, count = dword(ML), dword(ML + 4)
print(f"\nmethod list flags={flags:#x} count={count}")
print("raw entries (3x int32):")
methods = {}   # name -> imp
for i in range(count):
    e = ML + 8 + i * 12
    ints = struct.unpack_from("<iii", data, m.vm_to_off(e))
    resolved = []
    for k, off in enumerate(ints):
        for base in (e + 4 * k, e):
            tgt = (base + off) & 0xFFFFFFFFFFFFFFFF
            s = read_cstr(tgt, 60)
            if s and all(32 <= ord(c) < 127 for c in s) and len(s) >= 2:
                in_mn = methname and methname[0] <= tgt < methname[1]
                resolved.append((k, base - e, tgt, s, bool(in_mn)))
                break
    # classify: selector = in methname; types = looks_types; imp = code addr not in methname
    name = types = imp = None
    for k, rel, tgt, s, in_mn in resolved:
        if in_mn:
            name = s
    for k, rel, tgt, s, in_mn in resolved:
        if types is None and looks_types(s) and not in_mn:
            types = s
    for k, rel, tgt, s, in_mn in resolved:
        if TEXT <= tgt < TEXT + 0x3D0000 and not in_mn and not looks_types(s):
            imp = tgt
    if name is None:
        for k, rel, tgt, s, in_mn in resolved:
            if not looks_types(s):
                name = s
                break
    if name and imp:
        methods[name] = imp
    print(f"  [{i:2d}] ints={ints} name={name!r} imp={imp and hex(imp)} types={types!r}")

print(f"\nparsed {len(methods)} methods:")
for s, imp in sorted(methods.items()):
    print(f"  {s!r} -> {imp:#x}")

# ---------- 3/4. strb/ldrb writers/getters at #0x15 ----------
def scan(ops, label):
    hits = []
    o0 = m.vm_to_off(TEXT)
    for off in range(0, 0x3D0000 - 4, 4):
        w = struct.unpack_from("<I", data, o0 + off)[0]
        for mask, val, kind in ops:
            if (w & mask) == val:
                i12 = (w >> 10) & 0xFFF
                # byte ops: imm12 = byte offset directly
                if kind == "byte" and i12 == IVAR_OFF:
                    hits.append((TEXT + off, "strb" if "str" in label else "ldrb"))
    print(f"\n=== {label}: {len(hits)} hits ===")
    return hits

strb = scan([(0xFFC00000, 0x39000000, "byte"), (0xFFC00000, 0x38000000, "byte")], "STRB/STURB #0x15")
print("  ", [hex(h) for h, _ in strb])

def dump_ctx(addr, n=26):
    print(f"\n  --- ctx {addr:#x} ---")
    o = m.vm_to_off(addr - 4 * n)
    regs = {}
    for ins in md.disasm(data[o:o + 4 * (n + 8)], addr - 4 * n):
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
                    s = read_cstr(v, 60)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; -> {s!r}"
                    else:
                        try:
                            s2 = read_cstr(dec(qword(v)), 60)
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
                        s = read_cstr(dec(qword(bv + immv)), 60)
                        if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; = {s!r}"
                            regs[p[0]] = ("s", s)
                        else:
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
        mark = " <<<" if ins.address == addr else ""
        print(f"    {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

for h, _ in strb:
    dump_ctx(h, 26)

# ---------- 5. init ----------
if "init" in methods:
    dump_ctx(methods["init"], 0)
    # full dump of init (find pacibsp start)
    start = methods["init"]
    back_o = m.vm_to_off(start - 0x80)
    found = None
    for ins in md.disasm(data[back_o:back_o + 0x80 + 4], start - 0x80):
        if ins.mnemonic == "pacibsp":
            found = ins.address
    if found:
        start = found
    print(f"\n=== DeviceType init {start:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + 0x400], start):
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
                    s = read_cstr(v, 60)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; -> {s!r}"
                    else:
                        try:
                            s2 = read_cstr(dec(qword(v)), 60)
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
                        s = read_cstr(dec(qword(bv + immv)), 60)
                        if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; = {s!r}"
                            regs[p[0]] = ("s", s)
                        else:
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
else:
    print("\n[!] init not decoded from method list")
