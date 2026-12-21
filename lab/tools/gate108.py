"""gate108 -- decode the four CFString keys that populate struct+0x58/60/68,
plus caller chain of the deserializer 0x10031fdf8.

(a) decode CFStrings at 0x1003d1ef8 / f68 / fa8 / f70 / d2048 (the keys)
(b) window of caller 0x100320bc0 - 0x60 .. +0x90, its enclosing fn
(c) bl callers of that enclosing fn (chain up)
(d) more context: keys/constants used across 0x10031fdf8 body (all adrp+add
    to 0x1003d1xxx / 0x1003d2xxx before bl 0x1003515a0)

Evidence: lab/logs/gate108-out.txt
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
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []
fixups_got = dict(fixups.got_binds())

TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]


def word(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<I", data, o)[0]


def qword(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<Q", data, o)[0]


def enclosing(va: int, back: int = 0x10000) -> int:
    x = va & ~3
    while x > va - back:
        w = word(x)
        if w is None:
            return 0
        if w in (0xD503233F, 0xD503237F):
            return x
        x -= 4
    return 0


def decode_ptr(val: int) -> int:
    return (val & 0xFFFFFFFF) | 0x100000000


def cfstring(va: int) -> str:
    # try fixups helper first
    try:
        s = fixups.cfstring_at(va)
        if isinstance(s, str) and s:
            return repr(s)
    except Exception:  # noqa: BLE001
        pass
    isa = qword(va)
    ln = qword(va + 8)
    cp = qword(va + 16)
    if cp is None:
        return f"<gap isa={hex(isa or 0)}>"
    cpd = decode_ptr(cp)
    if ln is None or ln > 4096:
        return f"<len? isa={hex(isa or 0)} cp={hex(cp)} -> {hex(cpd)}>"
    o = m.vm_to_off(cpd)
    if o is None:
        return f"<chars@{hex(cpd)} unmapped cp_raw={hex(cp)}>"
    raw = data[o:o + ln]
    try:
        return repr(raw.decode("utf-8"))
    except Exception:  # noqa: BLE001
        return f"<bin {raw[:32].hex()}>"


def bl_callers(target: int) -> list[str]:
    res = []
    va = TSTART
    while va < TEND:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000:
                imm -= 0x4000000
            if va + imm * 4 == target:
                res.append(hex(va))
        va += 4
    return res


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            o = m.vm_to_off(tva + 4 * k)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], tva + 4 * k)), None)
            if ins is None:
                return None
            ops = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                base = ins.op_str.split("[")[1].split(",")[0].strip().rstrip("]")
                if base in regs:
                    g = regs[base]
                    if "#0x" in ins.op_str:
                        g += int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(g)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


def window(va: int, n: int) -> list[str]:
    out = []
    cur = va
    for _ in range(n):
        o = m.vm_to_off(cur)
        if o is None:
            out.append(f"    {hex(cur)}: <gap>")
            cur += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], cur)), None)
        if ins is None:
            out.append(f"    {hex(cur)}: .long")
            cur += 4
            continue
        note = ""
        if ins.mnemonic == "bl":
            try:
                t = int(ins.op_str, 16)
                nm = stub_got(t)
                note = f"  ; -> {hex(t)} {nm or ''}"
            except ValueError:
                pass
        out.append(f"    {hex(cur)}: {ins.mnemonic} {ins.op_str}{note}")
        cur += 4
    return out


# (a) keys
L.append("[a] CFString keys:")
for kva in (0x1003D1EF8, 0x1003D1F68, 0x1003D1FA8, 0x1003D1F70,
            0x1003D2048, 0x1003FB248):
    L.append(f"    {hex(kva)} = {cfstring(kva)}")

# (b) caller window
L.append("[b] caller 0x100320bc0 window:")
enc2 = enclosing(0x100320BC0)
L.append(f"    enclosing = {hex(enc2)}")
L.extend(window(0x100320BC0 - 0x60, 60))

# (c) chain up
L.append("[c] chain up:")
tgt = enc2
for _ in range(4):
    callers = bl_callers(tgt)
    L.append(f"    {hex(tgt)} <- {callers[:6]}")
    if not callers:
        break
    c0 = int(callers[0], 16)
    tgt = enclosing(c0)
    if tgt == 0:
        break

# (d) all keys in deserializer body 0x10031fdf8..0x1003207f0
L.append("[d] adrp+add constants feeding bl 0x1003515a0 in deserializer:")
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
    elif ins.mnemonic == "bl":
        try:
            t = int(ins.op_str, 16)
        except ValueError:
            va += 4
            continue
        if t == 0x1003515A0:
            # x2 register should hold key ptr
            kv = regs.get("x2")
            if kv:
                L.append(f"    {hex(va)}: key@{hex(kv)} = {cfstring(kv)}")
        # kill regs after call (caller-saved unknown -> keep, simple)
    elif ins.mnemonic in ("b", "ret", "retab") and ins.mnemonic != "b":
        regs.clear()
    va += 4

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate108-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:240])
