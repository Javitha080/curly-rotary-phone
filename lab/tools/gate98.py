"""gate98 -- (a) status-code materialization, (b) div 0xc7c0 slots,
(c) x11 source at 0x100286ab8, (d) pacia scan with modifier resolution.

(a) find movz/movk building 0xa7b0 (-42928), 0xa795 (-42901),
    0xa7a4 (-42916) -> enclosing fns + 12-insn window
(b) table slots with stored diversity 0xc7c0 (FSM head 2nd dispatch)
(c) window 0x100286a90..0x100286ac0: where does x11 come from?
(d) whole-TEXT pacia/pacib (non-sp): resolve modifier reg -> list
    modifier==0xf8af sites (the [ctx+0] signer candidates) + window

Evidence: lab/logs/gate98-out.txt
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

TABLE = 0x1003E3FB0
TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]


def stub_got(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            va = tva + 4 * k
            o = m.vm_to_off(va)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], va)), None)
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


def enclosing(va: int) -> int:
    p = va
    for _ in range(0x4000):
        o = m.vm_to_off(p)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if w in (0xD503233F, 0xD503237F):
            return p
        p -= 4
    return 0


def cstr(va: int, n: int = 120) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        s = data[o:e][:n].decode("utf-8", "replace")
        return s if all(32 <= ord(c) < 127 for c in s) else ""
    except Exception:  # noqa: BLE001
        return ""


def win(va: int, n: int) -> list[str]:
    rows = []
    adrp: dict[str, int] = {}
    for k in range(n):
        o = m.vm_to_off(va + 4 * k)
        if o is None:
            break
        ins = next(iter(md.disasm(data[o:o + 4], va + 4 * k)), None)
        if ins is None:
            rows.append(f"{hex(va+4*k)}: ???")
            continue
        note = ""
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp:
            page = adrp[ops[0]] + int(ops[2][1:], 16)
            s = cstr(page)
            note = f"  ; STR '{s}'" if s else f"  ; ptr {hex(page)}"
        elif ins.mnemonic == "bl":
            tt = int(ins.op_str.lstrip("#"), 16)
            nm = stub_got(tt)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(tt)}"
        elif ins.mnemonic in ("braa", "blraa", "braaz", "blraaz", "br", "blr",
                              "pacia", "pacib", "paciasp", "paciaz", "pacibz",
                              "autia", "autib", "retaa", "retab"):
            note = "  ; *** PAC ***"
        elif ins.mnemonic.startswith("b") or ins.mnemonic in ("cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va+4*k)}: {ins.mnemonic:8s} {ins.op_str}{note}")
    return rows


def reg_value(site: int, reg: str) -> int | None:
    """nearest preceding constant build of reg (movz/movk only)."""
    rname = reg.lstrip("xw")
    if not rname.isdigit():
        return None
    rid = int(rname)
    wbit = 1 if reg.startswith("w") else 0
    vals: dict[int, int] = {}
    va = site - 4
    found_hw0 = False
    for _ in range(96):
        o = m.vm_to_off(va)
        if o is None:
            return None
        w = struct.unpack_from("<I", data, o)[0]
        if w == 0xD503233F:
            return None
        rd = w & 0x1F
        # movz/movk sf bit (31) must match register width
        sf = (w >> 31) & 1
        is_movz = (w & 0xFF800000) in (0xD2800000, 0x52800000) and sf == (1 - wbit)
        is_movk = (w & 0xFF800000) in (0xF2800000, 0x72800000) and sf == (1 - wbit)
        if is_movz and rd == rid:
            vals[(w >> 21) & 3] = (w >> 5) & 0xFFFF
            if (w >> 21) & 3 == 0:
                found_hw0 = True
            va -= 4
            continue
        if is_movk and rd == rid:
            vals[(w >> 21) & 3] = (w >> 5) & 0xFFFF
            va -= 4
            continue
        if found_hw0:
            break
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins and ins.op_str:
            ops = [x.strip() for x in ins.op_str.split(",")]
            READ_ONLY = {"cbz", "cbnz", "tbz", "tbnz", "cmp", "ccmp", "tst",
                         "br", "blr", "braa", "blraa", "braaz", "blraaz",
                         "b", "bl", "ret"}
            if ops and ops[0] in (f"x{rid}", f"w{rid}") \
                    and ins.mnemonic not in READ_ONLY \
                    and not str(ins.mnemonic).startswith("b."):
                return None
        va -= 4
    if not found_hw0:
        return None
    v = 0
    for hw, imm in vals.items():
        v |= imm << (hw * 16)
    if wbit:
        v &= 0xFFFFFFFF
    return v


# (a) status-code materialization
L.append("[a] status code materialization:")
for label, imm16 in (("0xa7b0/-42928", 0xA7B0), ("0xa795/-42901", 0xA795),
                     ("0xa7a4/-42916", 0xA7A4), ("0xa794/-42900", 0xA794)):
    va = TSTART
    hits = []
    while va < TEND:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        if (w & 0xFF800000) in (0xD2800000, 0x52800000) \
                and ((w >> 5) & 0xFFFF) == imm16:
            hits.append(va)
        va += 4
    L.append(f"  {label}: {len(hits)} movz sites")
    for h in hits[:12]:
        L.append(f"      {hex(h)} encfn {hex(enclosing(h))}")

# (b) div 0xc7c0 slots
L.append("[b] table slots div 0xc7c0:")
for idx in range(0, 0x4000):
    sv = TABLE + idx * 8
    o = m.vm_to_off(sv)
    if o is None:
        continue
    q = struct.unpack_from("<Q", data, o)[0]
    if q == 0 or ((q >> 32) & 0xFFFF) != 0xC7C0:
        continue
    r = fixups.slot(sv)
    tgt = r[1] if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int) \
        else (r if isinstance(r, int) else None)
    if tgt:
        L.append(f"    idx={hex(idx)} -> {hex(tgt)} encfn {hex(enclosing(tgt))}")

# (c) x11 source at 0x100286ab8
L.append("[c] window 0x100286a70..0x100286ac0:")
L.extend("    " + r for r in win(0x100286A70, 20))

# (d) pacia scan
L.append("[d] pacia/pacib non-sp with resolved modifier:")
count = 0
f8af_sites = []
va = TSTART
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    ins = next(iter(md.disasm(data[o:o + 4], va)), None)
    if ins and ins.mnemonic in ("pacia", "pacib", "pacda", "pacdb"):
        ops = [x.strip() for x in ins.op_str.split(",")]
        if len(ops) >= 2 and ops[1].startswith(("x", "w")):
            mod = reg_value(va, ops[1])
            count += 1
            if mod == 0xF8AF:
                f8af_sites.append(va)
                L.append(f"    {hex(va)} {ins.mnemonic} {ins.op_str} "
                         f"mod={hex(mod)} encfn {hex(enclosing(va))}")
    va += 4
L.append(f"    total non-sp pacia-family: {count}; mod==0xf8af: "
         f"{len(f8af_sites)}")

# windows for f8af signers
for s in f8af_sites[:8]:
    L.append(f"    -- window {hex(s)}:")
    L.extend("        " + r for r in win(s - 0x30, 32))

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate98-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
