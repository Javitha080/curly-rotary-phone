"""DeviceType class: where does _should_hactivate come from?

1. hexdump + correct parse of instance method list @0x100352948
   (relative entsize=12; fields = nameOff, typesOff, impOff; resolve each
   field as offset-from-field-address; classify by section/content).
2. class_ro ivar list -> _should_hactivate offset value.
3. scan __TEXT for STR with that imm -> ivar writers; dump contexts.
4. dump DeviceType init + a writer.
5. context of the 2 _dealwith_activation callers (0x1002f2d44, 0x1002fef3c).
6. tail of the 0x1002f4560-0x1002f45b0 dump (the x22 set).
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
CLASS_RO = 0x1003FC938
INIT_GUESS = None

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

def dump_ctx(addr, n=28):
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
            base_ = regs.get(p[1])
            if isinstance(base_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = base_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    s = read_cstr(v, 60)
                    if s and all(32 <= ord(c) < 127 for c in s) and len(s) > 2:
                        ann = f"  ; -> {s!r}"
                    else:
                        try:
                            s2 = read_cstr(dec(qword(v)), 60)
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
                        immv = int(is_, 16) if is_.startswith("0x") else int(is_)
                    else:
                        b, immv = inner.strip(), 0
                    bv = regs.get(b)
                    if isinstance(bv, int):
                        s = read_cstr(dec(qword(bv + immv)), 60)
                        if s and all(32 <= ord(c) < 127 for c in s) and len(s) > 2:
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

# section bounds for classification
secs = getattr(m, "sections", []) or []
methname = None
for s in (secs if isinstance(secs, list) else []):
    nm = ""
    if isinstance(s, dict):
        nm = str(s.get("name", ""))
    if "methname" in nm:
        methname = (s["addr"], s["addr"] + s["size"])
        break
print(f"methname section: {methname}")

# ---------- 1. method list ----------
print("\n=== instance method list raw ===")
flags = dword(ML)
count = dword(ML + 4)
print(f"  flags={flags:#x} count={count} entsize={flags & 0xFF}")
base = ML + 8
methods = {}
for i in range(count):
    e = base + i * 12
    f0, f1, f2 = (struct.unpack_from("<i", data, m.vm_to_off(e + 4 * k))[0] for k in range(3))
    cands = []
    for k, off in enumerate((f0, f1, f2)):
        tgt = (e + 4 * k + off) & 0xFFFFFFFFFFFFFFFF
        s = read_cstr(tgt, 60)
        ok = bool(s) and all(32 <= ord(c) < 127 for c in s) and len(s) >= 2
        cands.append((k, off, tgt, s if ok else None))
    name = types = imp = None
    for k, off, tgt, s in cands:
        if s and (methname and methname[0] <= tgt < methname[1]):
            name = s
        elif s and (s.startswith(("v", "@", "B", "i", "Q", ":", "f", "d", "{", "^", "r", "n", "N", "V")) or "@" in s or ":" in s) and len(s) <= 40:
            if types is None:
                types = s
    # imp: the field whose target is code-like (in __TEXT, not methname, no printable short string)
    for k, off, tgt, s in cands:
        if TEXT <= tgt < TEXT + 0x3D0000:
            if methname and methname[0] <= tgt < methname[1]:
                continue
            if s and all(32 <= ord(c) < 127 for c in s) and len(s) < 40 and k != 0:
                # could be types string; prefer field 2 for imp when ambiguous
                continue
            if k == 2 or imp is None:
                imp = tgt
    if name is None:
        # fallback: any printable
        for k, off, tgt, s in cands:
            if s:
                name = s
                break
    methods[name] = (imp, types)
    print(f"  [{i:2d}] name={name!r:45} imp={imp and hex(imp)} types={types!r}")

# ---------- 2. ivars ----------
print("\n=== ivar list ===")
ivl = qword(CLASS_RO + 48)
ivl = dec(ivl) if ivl else 0
print(f"  ivar_list = {ivl:#x}")
if ivl:
    iflags = dword(ivl)
    icount = dword(ivl + 4)
    print(f"  flags={iflags:#x} count={icount} entsize={iflags & 0xFF}")
    esize = iflags & 0xFF or 32
    ivar_off = None
    for i in range(icount):
        e = ivl + 8 + i * esize
        try:
            off_ptr = dec(qword(e))
            iname = read_cstr(dec(qword(e + 8)), 60)
            itype = read_cstr(dec(qword(e + 16)), 40)
            sz = dword(e + 28) if esize >= 32 else 0
            mark = ""
            if iname == "_should_hactivate":
                ivar_off = dword(off_ptr)
                mark = "  <<< TARGET"
            print(f"  ivar {i:2d} name={iname!r:35} off_ptr={off_ptr:#x} type={itype!r} size={sz}{mark}")
        except Exception as ex:
            print(f"  ivar {i} err {ex}")
            break
    print(f"\n  _should_hactivate ivar offset = {ivar_off and hex(ivar_off)}")

    # ---------- 3. writers: str wN, [xM, #imm] with imm == ivar_off ----------
    if ivar_off is not None:
        imm = ivar_off
        print(f"\n=== STR sites with imm={imm:#x} ({imm}) ===")
        o0 = m.vm_to_off(TEXT)
        hits = []
        for off in range(0, 0x3D0000 - 4, 4):
            w = struct.unpack_from("<I", data, o0 + off)[0]
            # str wN, [xM, #imm12*4]  (unsigned offset, size=word=10): 1011100000 imm12 Rn Rt
            if (w & 0xFFC00000) == 0xB9000000:
                i12 = (w >> 10) & 0xFFF
                if i12 * 4 == imm:
                    hits.append(TEXT + off)
            # str xN, [xM, #imm12*8]
            if (w & 0xFFC00000) == 0xF9000000:
                i12 = (w >> 10) & 0xFFF
                if i12 * 8 == imm:
                    hits.append(TEXT + off)
        print(f"  {len(hits)} hits: {[hex(h) for h in hits]}")
        for h in hits:
            dump_ctx(h, 28)

# ---------- 5. dealwith callers ----------
for c in (0x1002F2D44, 0x1002FEF3C):
    dump_ctx(c, 20)
