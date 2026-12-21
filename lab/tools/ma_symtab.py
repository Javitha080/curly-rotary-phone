"""1. parse LC_SYMTAB -> keyword symbols (Protocol, listener, MachService,
   unbrick, eactivation, erformMigration, yunbrick, alvage)
2. parse __OBJC_$_PROTOCOL_INSTANCE_METHODS_MobileActivationProtocol
   -> full XPC method list (selector + type encoding)
3. find listenerWithMachServiceName: / setExportedInterface: call sites
   -> mach service name string + validation in shouldAcceptNewConnection:
4. cstring context of 'yunbrick'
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

KEYS = (b"Protocol", b"isten", b"MachService", b"nbrick", b"eactivation",
        b"erformMigration", b"yunbrick", b"alvage", b"ecur", b"eception",
        b"obileActivation")

# ---- 1. symtab ----
magic, cputype, cpusubtype, filetype, ncmds, sizeofcmds, flags, reserved = struct.unpack_from("<8I", data, 0)
assert magic == 0xFEEDFACF, hex(magic)
lc = 32
symtab = None
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, lc)
    if cmd == 2:
        symtab = struct.unpack_from("<4I", data, lc + 8)
    lc += cmdsize
print(f"symtab: {symtab}")
syms = []
if symtab:
    symoff, nsyms, stroff, strsize = symtab
    for i in range(nsyms):
        o = symoff + i * 16
        n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from("<IBBhQ", data, o)
        if n_strx == 0 or n_strx >= strsize:
            continue
        end = data.index(b"\x00", stroff + n_strx)
        name = data[stroff + n_strx:end].decode("utf-8", "replace")
        syms.append((name, n_value, n_type, n_sect))
    print(f"nsyms={len(syms)}")
    print("\n== keyword symbols ==")
    for name, val, nt, ns in syms:
        if any(k in name.encode() for k in KEYS):
            print(f"  {val:#014x} type={nt:#04x} sect={ns} {name}")

# ---- 2. protocol method list ----
print("\n== MobileActivationProtocol instance methods ==")
target = None
for name, val, nt, ns in syms:
    if name == "__OBJC_$_PROTOCOL_INSTANCE_METHODS_MobileActivationProtocol":
        target = val
        break
if target:
    va = target
    off = m.vm_to_off(va)
    entsize_flags, count = struct.unpack_from("<II", data, off)
    print(f"list @ {va:#x} entsize_flags={entsize_flags:#x} count={count}")
    relative = bool(entsize_flags & 0x80000000)
    entsize = entsize_flags & 0x7FFFFFFF
    p = off + 8
    for _ in range(count):
        if relative:
            n_off, t_off = struct.unpack_from("<ii", data, p)
            entry_va = va + (p - off)
            nm = None
            try:
                nm_off = m.vm_to_off((entry_va + n_off) & 0xFFFFFFFFFFFFFFFF)
                nm = data[nm_off:data.index(b"\x00", nm_off)].decode("utf-8", "replace")
            except Exception:
                pass
            ty = None
            try:
                t_va = (entry_va + t_off) & 0xFFFFFFFFFFFFFFFF
                t_offs = m.vm_to_off(t_va)
                ty = data[t_offs:data.index(b"\x00", t_offs)].decode("utf-8", "replace")
            except Exception:
                pass
            print(f"  rel name={nm!r} types={ty!r}")
            p += max(entsize, 8) if entsize else 8
        else:
            np_, tp_ = struct.unpack_from("<QQ", data, p)
            nm = read = None
            try:
                no = m.vm_to_off(np_ & 0xFFFFFFFF)
                nm = data[no:data.index(b"\x00", no)].decode("utf-8", "replace")
            except Exception:
                pass
            try:
                to = m.vm_to_off(tp_ & 0xFFFFFFFF)
                ty = data[to:data.index(b"\x00", to)].decode("utf-8", "replace")
            except Exception:
                ty = None
            print(f"  ptr name={nm!r} types={ty!r}")
            p += entsize or 16

# ---- 3. listener setup ----
print("\n== listener / exported-interface call sites ==")

def stub_name_of(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def find_stub(target_name):
    # scan __stubs for symbol
    try:
        for seg in m.segments:
            if "__stubs" in seg.get("sectname", "") or seg.get("vmaddr", 0) <= 0:
                pass
    except Exception:
        pass
    # fallback: bind_slots values
    out = []
    for addr, nm in (m.bind_slots.items() if isinstance(m.bind_slots, dict) else []):
        if nm == target_name:
            out.append(addr)
    return out

o0 = m.vm_to_off(TEXT)

def bl_callers_of_stub(stub_va):
    hits = []
    for off4 in range(0, 0x3D0000 - 4, 4):
        w = struct.unpack_from("<I", data, o0 + off4)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            if TEXT + off4 + imm26 * 4 == stub_va:
                hits.append(TEXT + off4)
    return hits

def find_start(anchor, maxback=0x8000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

def read_cstr(va, limit=200):
    try:
        o = m.vm_to_off(va)
        return data[o:data.index(b"\x00", o)][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

bind_by_addr = m.bind_slots if isinstance(m.bind_slots, dict) else {}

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
            nm = stub_name_of(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        mark = " <<<" if ins.address in mark_addrs else ""
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

for meth in ("_objc_msgSend$listenerWithMachServiceName:",
             "_objc_msgSend$setExportedInterface:",
             "_objc_msgSend$setExportedObject:",
             "_objc_msgSend$interfaceWithProtocol:",
             "_objc_msgSend$listenerWithEndpoint:",
             "_objc_msgSend$resume"):
    stubs = find_stub(meth)
    print(f"\n{meth}: stubs={[hex(s) for s in stubs]}")
    for s in stubs:
        callers = bl_callers_of_stub(s)
        # keep only interesting callers (skip tiny stub helpers)
        for c in callers:
            cs = find_start(c)
            if cs and cs > 0x100330000:  # main / init region likely
                print(f"  caller {c:#x} in func {cs:#x}")
        # annotate around first few callers in 0x10033xxxx (startup)
        for c in callers:
            if 0x10033A000 <= c <= 0x100340000:
                annotate(c - 0x40, c + 0x60, f"{meth} @ {c:#x}", mark_addrs=(c,))

# shouldAcceptNewConnection
print("\n== shouldAcceptNewConnection ==")
sels = []
for cand in (b"listener:shouldAcceptNewConnection:", b"shouldAcceptNewConnection:"):
    p2 = 0
    while True:
        j = data.find(cand, p2)
        if j == -1:
            break
        s = j
        while s > 0 and 32 <= data[s - 1] < 127:
            s -= 1
        sels.append((TEXT + s, data[s:j + len(cand)].decode()))
        p2 = j + 1
for va, txt in sels:
    print(f"  cstring {va:#x} {txt!r}")

# ---- 4. yunbrick context ----
i = data.find(b"yunbrick")
if i != -1:
    s = i
    while s > 0 and 32 <= data[s - 1] < 127:
        s -= 1
    e = i
    while e < len(data) and 32 <= data[e] < 127:
        e += 1
    print(f"\n== yunbrick full string @ {TEXT+s:#x}: {data[s:e]!r}")
