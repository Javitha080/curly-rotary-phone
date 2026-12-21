"""gate108b -- correct CFString decode: table slot -> ptr -> struct -> chars,
plus all keys feeding bl 0x1003515a0 in deserializer body, plus sel of
0x100320c30/0x100320b6c/0x10031cc94 via objc method list parse.

Evidence: lab/logs/gate108b-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\\tmp\\opencode\\pulled-24B156\\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd".replace("\\\\", "\\")
)
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []


def qword(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<Q", data, o)[0]


def decode_ptr(val: int) -> int:
    return (val & 0xFFFFFFFF) | 0x100000000


def cstr_at(va: int, n: int) -> str:
    o = m.vm_to_off(va)
    if o is None:
        return "<gap>"
    raw = data[o:o + n]
    try:
        return raw.decode("utf-8")
    except Exception:  # noqa: BLE001
        return raw.hex()


def cfstring_struct(sva: int) -> str:
    isa = qword(sva)
    ln = qword(sva + 8)
    cp = qword(sva + 16)
    if cp is None:
        return "<gap>"
    cpd = decode_ptr(cp)
    if ln is None or ln > 4096:
        return f"<? isa={hex(isa or 0)} cp={hex(cp)}>"
    o = m.vm_to_off(cpd)
    if o is None:
        return f"<chars unmapped {hex(cpd)}>"
    raw = data[o:o + ln]
    try:
        return raw.decode("utf-8")
    except Exception:  # noqa: BLE001
        return f"<bin {raw[:24].hex()}>"


def slot_to_str(slot: int) -> str:
    v = qword(slot)
    if v is None:
        return "<gap>"
    return cfstring_struct(decode_ptr(v))


# (a) direct table slots
L.append("[a] table slots -> CFString:")
for s in (0x1003D1EF8, 0x1003D1F68, 0x1003D1F70, 0x1003D1FA8, 0x1003D2048):
    raw = qword(s)
    target = decode_ptr(raw) if raw else 0
    L.append(f"    slot {hex(s)} raw={hex(raw or 0)} -> struct {hex(target)} "
             f"= {cfstring_struct(target)!r}")

# (b) keys feeding bl 0x1003515a0 in deserializer
L.append("[b] keys in deserializer body:")
va = 0x10031FDF8
end = 0x1003207F0
regs: dict[str, int] = {}
while va < end:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    ins = next(iter(md.disasm(data[o:o + 4], va)), None)
    if ins is None:
        va += 4
        continue
    ops = [x.strip() for x in ins.op_str.split(",")]
    if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
        regs[ops[0]] = int(ops[1][1:], 16)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in regs and ops[1] in regs:
        regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
    elif ins.mnemonic == "ldr" and "[" in ins.op_str and "]" in ins.op_str:
        dst = ops[0]
        inner = ins.op_str.split("[")[1].split("]")[0]
        parts = [p.strip() for p in inner.split(",")]
        base = parts[0]
        addr = regs.get(base)
        if addr is not None and len(parts) == 2 and parts[1].startswith("#0x"):
            addr += int(parts[1].lstrip("#"), 16)
        if addr is not None:
            val = qword(addr)
            regs[dst] = decode_ptr(val) if val else 0
        else:
            regs.pop(dst, None)
    elif ins.mnemonic == "bl":
        try:
            t = int(ins.op_str, 16)
        except ValueError:
            va += 4
            continue
        if t == 0x1003515A0:
            kv = regs.get("x2")
            if kv:
                L.append(f"    {hex(va)}: key slot val {hex(kv)} = "
                         f"{cfstring_struct(kv)!r}")
    elif ins.mnemonic in ("ret", "retab"):
        regs.clear()
    va += 4

# (c) objc method lists: find selector names whose imp == target VAs
L.append("[c] objc method lookup for target imps:")
TARGETS = {0x10031CC94, 0x10031FDF8, 0x100320B6C, 0x100320C30}
# parse __objc_classlist
seg_map = {}
for s in m.segments:
    nm = s.get("segname") or s.get("name")
    seg_map[nm] = s


def sec(name: str, seg: str):
    # list sections via m.sections? fall back: known layout search
    return None


# use fixups? simpler: locate __objc_classlist section via m API if present
sections = []
if hasattr(m, "sections"):
    try:
        sections = list(m.sections())
    except Exception:  # noqa: BLE001
        sections = []
cls_list = None
for secinfo in (sections or []):
    nm = secinfo.get("sectname") or secinfo.get("name") or ""
    if nm == "__objc_classlist":
        cls_list = secinfo
        break
L.append(f"    sections found: {len(sections or [])} "
         f"{'classlist=' + str(cls_list.get('addr')) if cls_list else 'NO-classlist'}")

if cls_list:
    addr = cls_list.get("addr")
    size = cls_list.get("size")
    ncls = size // 8
    found = []
    for i in range(ncls):
        p = qword(addr + i * 8)
        if not p:
            continue
        cls = decode_ptr(p)
        # class_ro at data offset 0x10? 64-bit objc class: data ptr at +0x20 masked
        dptr = qword(cls + 0x20)
        if not dptr:
            continue
        ro = dptr & 0x7FFFFFFF  # flags mask
        ro = decode_ptr(dptr & 0xFFFFFFFF)
        # class_ro: baseMethods at +0x20
        bm = qword(ro + 0x20)
        if not bm:
            continue
        mlist = decode_ptr(bm)
        ents = qword(mlist + 8) if qword(mlist + 8) is not None else 0
        nent = (ents & 0xFFFFFFFF)
        # relative method lists (iOS 14+): entsize int32 pairs
        mp = mlist + 16
        for j in range(min(nent, 4096)):
            rel = qword(mp + j * 12) if True else None
            if rel is None:
                break
            relname = rel & 0xFFFFFFFF
            if relname & 0x80000000:
                relname -= 0x100000000
            name_va = (mp + j * 12) + relname
            relo = m.vm_to_off(mp + j * 12 + 4)
            if relo is None:
                break
            relimp = struct.unpack_from("<i", data, relo)[0]
            # relimp from field+4? relative method: name@+0, types@+4, imp@+8 each int32
            # use standard: name off at +0, types off at +4, imp off at +8 relative to field
            n_off = struct.unpack_from("<i", data, m.vm_to_off(mp + j * 12))[0]
            t_off = struct.unpack_from("<i", data, m.vm_to_off(mp + j * 12 + 4))[0]
            i_off = struct.unpack_from("<i", data, m.vm_to_off(mp + j * 12 + 8))[0]
            nva = (mp + j * 12 + 0) + n_off
            iva = (mp + j * 12 + 8) + i_off
            nm2 = cstr_at(nva, 80).split("\x00")[0]
            if iva in TARGETS:
                found.append((hex(iva), nm2, hex(ro)))
    for f in found:
        L.append(f"    imp {f[0]} = {f[1]!r} (ro {f[2]})")
    if not found:
        L.append("    no target imp found in classlist methods")

# (d) symtab VA lookup for targets and the whole neighborhood
L.append("[d] symtab hits:")
symtab = None
ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x2:
        symtab = struct.unpack_from("<IIII", data, off + 8)
    off += cmdsz
if symtab:
    symoff, nsyms, stroff, _ = symtab
    for i in range(nsyms):
        so, sc, ti, si, d = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
        if not d:
            continue
        if d in TARGETS or 0x10031C000 <= d <= 0x100321000:
            name = data[stroff + so:stroff + so + 200].split(b"\0")[0].decode(
                "latin1")
            L.append(f"    {hex(d)}  {name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate108b-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:240])
