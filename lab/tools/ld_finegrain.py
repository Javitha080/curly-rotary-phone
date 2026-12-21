"""lockdownd: finegrained-set entitlement path + remove type-4 branch.

(1) handle_remove_value 0x10001eea8..0x10001ef80 -- type-4 finegrained
    branch: DENY or fall-through to attr path? (interprets the live probe)
(2) entitlement strings ('finegrained', 'com.apple.private.lockdown')
    -> every code ref (raw cstring / direct cfstring struct / slot shape)
    with enclosing functions
(3) fn_0x100028840 disasm -- where the client's entitlement list comes from
    (conn field / certificate / XPC)
(4) bl-callers of conn-type fn 0x100002d10 and of fn_0x100028840
"""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)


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


def cfstr(cva):
    try:
        sva = dec(qword(cva))
        _i, _f, ptr, _l = struct.unpack_from("<QQQQ", data, m.vm_to_off(sva))
        return read_cstr(dec(ptr))
    except Exception:
        return ""


def sym(va):
    try:
        s = m.symbol_at(va)
        if isinstance(s, tuple):
            return s[0]
        if isinstance(s, str) and s and s != "None":
            return s
    except Exception:
        pass
    return None


def stub(va):
    try:
        n = m.stub_name(va)
        if n:
            return n
    except Exception:
        pass
    return sym(va)


def disasm(start, end, title, maxn=150):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    n = 0
    off0 = m.vm_to_off(start)
    for insn in md.disasm(data[off0:off0 + (end - start)], start):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try:
                regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception:
                pass
        elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            try:
                base = regs.get(p[1])
                if base is not None:
                    imm = p[2][1:]
                    v = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                    regs[p[0]] = v
                    s = cfstr(v) or read_cstr(v)
                    if not s:
                        try:
                            s = read_cstr(dec(qword(v + 16)))
                        except Exception:
                            s = ""
                    if s:
                        ann = f"  ; {s!r}"
            except Exception:
                pass
        elif insn.mnemonic in ("ldr", "ldur") and "[" in insn.op_str:
            try:
                dst = p[0]
                mem = insn.op_str[insn.op_str.index("[") + 1:insn.op_str.index("]")]
                if ", #" in mem:
                    rn, is_ = mem.split(", #")
                    base = regs.get(rn)
                    if base is not None:
                        imm = int(is_, 16) if is_[:2] == "0x" else int(is_)
                        addr = base + imm
                        ann = f"  ; [{addr:#x}]"
                        s = cfstr(addr)
                        if not s and 0x1000D4000 <= addr < 0x1000D5000:
                            s = read_cstr(dec(qword(addr)))
                        if s:
                            ann += f" = {s!r}"
                else:
                    base = regs.get(mem.strip())
                    if base is not None:
                        ann = f"  ; [{base:#x}]"
                        s = cfstr(base)
                        if s:
                            ann += f" = {s!r}"
                regs[dst] = None
            except Exception:
                pass
        elif insn.mnemonic == "bl":
            try:
                tv = int(insn.op_str.lstrip("#"), 16)
                nm = stub(tv)
                if nm:
                    ann = f"  ; {nm}"
            except Exception:
                pass
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}")
        n += 1
        if n >= maxn:
            break


def fn_start(a, span=0x4000):
    p = a
    while p > a - span:
        try:
            if struct.unpack_from("<I", data, m.vm_to_off(p))[0] == 0xD503237F:
                return p
        except Exception:
            return None
        p -= 4
    return None


def bl_callers(target, hi=0xC0000):
    out = []
    for off in range(0, min(hi, len(data) - 3), 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000:
                imm -= 0x4000000
            pc = TEXT + off
            if pc + (imm << 2) == target:
                out.append(pc)
    return out


# (1) remove type-4 branch
disasm(0x10001EEA8, 0x10001EF80, "remove type-4 branch (after finegrained call)")

# (2) entitlement strings + refs
print("\n=== entitlement strings ===")
targets: dict[int, str] = {}
for needle in (b"finegrained", b"com.apple.private.lockdown"):
    i = data.find(needle)
    while i != -1:
        try:
            end = data.index(b"\x00", i)
            s = data[i:end].decode("utf-8", "replace")
        except Exception:
            i = data.find(needle, i + 1)
            continue
        vm = TEXT + i
        try:
            mapped = m.vm_to_off(vm) == i
        except Exception:
            mapped = False
        if mapped and s not in targets.values():
            targets[vm] = s
        i = data.find(needle, i + 1)
for vm, s in sorted(targets.items()):
    print(f"  cstring {vm:#x} = {s!r}")


def shape_at(v, s):
    if cfstr(v) == s:
        return "slot"
    try:
        if read_cstr(dec(qword(v + 16))) == s:
            return "struct"
    except Exception:
        pass
    if read_cstr(v) == s:
        return "raw"
    return None


print("\n=== code refs ===")
refs = []
for off in range(4, min(0xC0000, len(data) - 7), 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFFC00000) != 0x91000000:
        continue
    imm12 = (w >> 10) & 0xFFF
    w2 = struct.unpack_from("<I", data, off - 4)[0]
    if (w2 & 0x9F000000) != 0x90000000:
        continue
    immlo = (w2 >> 29) & 3
    immhi = (w2 >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    page = ((TEXT + off - 4) & ~0xFFF) + (imm << 12)
    tgt = page + imm12
    for svm, s in targets.items():
        if tgt == svm:
            refs.append((TEXT + off, s, "raw", tgt))
            continue
        sh = shape_at(tgt, s)
        if sh:
            refs.append((TEXT + off, s, sh, tgt))

print("\n=== data-struct fallback ===")
found = []
for v in range(0x1000B0000, 0x1000E0000, 8):
    try:
        p = dec(qword(v + 16))
    except Exception:
        continue
    for svm, s in targets.items():
        if p == svm:
            found.append((v, s))
for v, s in found:
    print(f"  struct {v:#x} -> {s!r}")

for pc, s, sh, tgt in refs:
    st = fn_start(pc)
    print(f"  {pc:#x} [{sh}] {s!r} tgt={tgt:#x} fn={st:#x} {sym(st) if st else ''}")
if not refs:
    print("  (no adrp+add code refs)")

# (3) finegrained check
disasm(0x100028840, 0x100028A40, "fn_0x100028840 finegrained check")

# (4) callers
print("\n=== bl callers ===")
for t in (0x100002D10, 0x100028840):
    cs = bl_callers(t)
    print(f"  {t:#x}: {len(cs)}")
    for c in cs:
        st = fn_start(c)
        print(f"    {c:#x} fn={st:#x} {sym(st) if st else ''}")
