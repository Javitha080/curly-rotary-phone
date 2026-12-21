"""gate114 -- settle where the ARS verify key slot comes from.

Q: does the handshake's serverKP ever feed [[session+8]+8]+0x58 (the slot
the validate FSM reads), or is that slot written ONLY by generateSession's
key material (0x100340ea8 blob -> 0x100350a80 session ctor)?

Dumps:
  [A] symtab names for the players
  [B] full .153 block 0x100329cc4..0x100329f34 (handshake processor;
      captures: +0x20 x24, +0x28 KeyResponse, +0x30 serverKP)
  [C] generateSession 0x100328d08..0x1003292c4 (key material + ctor call)
  [D] ctor 0x100350a80 head, keygen 0x100340ea8 head
  [E] decode CFString-ish constants 0x1003d17b0 / 0x1003d17c8
  [F] every #0x58/#0x60 store + every named bl in B/C/D

Evidence: lab/logs/gate114-out.txt (full); condensed stdout.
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

syms = []
p = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm"
    r"\syms-mad-24B156.txt")
for line in p.read_text(encoding="utf-8", errors="replace").splitlines():
    if "  " in line:
        a, n = line.split("  ", 1)
        try:
            syms.append((int(a, 16), n))
        except ValueError:
            pass
syms.sort()


def name_at(va: int) -> str:
    best = ("", 0)
    for d, n in syms:
        if d <= va and n:
            best = (n, d)
        elif d > va:
            break
    if best[0]:
        return f"{best[0]}+{hex(va - best[1])}" if va != best[1] else best[0]
    return "?"


def qword(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<Q", data, o)[0]


def decode_ptr(val: int) -> int:
    return (val & 0xFFFFFFFF) | 0x100000000


def cfstring_at(slotva: int) -> str:
    """slot QWORD -> (fixup?) ptr -> CFString struct -> chars."""
    v = qword(slotva)
    if v is None:
        return "<gap>"
    ptr = decode_ptr(v) if (v & 0x80000000) else v
    if ptr < 0x100000000 or ptr > 0x101000000:
        return f"<raw {v:#x}>"
    ln = qword(ptr + 8)
    cp = qword(ptr + 16)
    if cp is None or ln is None or ln > 4096:
        return f"<not-cfstr isa={qword(ptr)} @ {ptr:#x}>"
    cpd = decode_ptr(cp)
    o = m.vm_to_off(cpd)
    if o is None:
        return f"<chars unmapped {cpd:#x}>"
    raw = data[o:o + ln]
    try:
        return raw.decode("utf-8")
    except Exception:  # noqa: BLE001
        return f"<bin {raw[:24].hex()}>"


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


def window(va: int, end: int, label: str) -> list[str]:
    out = [f"[{label}] {hex(va)}..{hex(end)}:"]
    cur = va
    adrp: dict[str, int] = {}
    while cur < end:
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
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "ldr" and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q2.strip() for q2 in inner.split(",")]
            if parts[0] in adrp:
                base = adrp[parts[0]]
                if len(parts) == 2 and parts[1].startswith("#0x"):
                    base += int(parts[1].lstrip("#"), 16)
                v = qword(base)
                if v is not None:
                    note = f"  ; [{hex(base)}] = {v:#x}"
                    if (v & 0x80000000) and base in (
                            0x1003D17B0, 0x1003D17C8, 0x1003D1B78,
                            0x1003D1B88, 0x1003D1B90, 0x1003D1B98):
                        note += f"  cfstr={cfstring_at(base)!r}"
                adrp.pop(ops[0], None)
            else:
                adrp.pop(ops[0], None)
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str, 16)
                note = f"  ; -> {hex(t)} {stub_got(t) or name_at(t)}"
            except ValueError:
                pass
        elif ins.mnemonic in ("str", "stp", "stur", "sturh", "strb", "strh"):
            note += "  ; **STORE**"
            if "#0x58" in ins.op_str or "#0x60" in ins.op_str or "#0x68" in ins.op_str:
                note += " <== KEY-SLOT-SHAPED"
        out.append(f"    {hex(cur)}: {ins.mnemonic} {ins.op_str}{note}")
        cur += 4
    out.append("")
    return out


# [A] symtab
L.append("[A] symtab names:")
for va in (0x100329CC4, 0x100350A80, 0x100340EA8, 0x100351A60, 0x100351700,
           0x1002E1788, 0x10034ED4C, 0x1003501C0, 0x10034FAA0, 0x1003515A0,
           0x10033A1F0, 0x100321BF8, 0x10030DBB0, 0x1003413B8, 0x100340D54,
           0x100328D08, 0x100350760, 0x10034ED4C, 0x100351A20, 0x1003511C0,
           0x10034FAE0, 0x10034F02C):
    L.append(f"  {hex(va)}  {name_at(va)}")

# [E] constants
L.append("\n[E] constants:")
for c in (0x1003D17B0, 0x1003D17C8):
    L.append(f"  {hex(c)}: qword={qword(c) and hex(qword(c))} cfstr={cfstring_at(c)!r}")

# [B] .153
all_lines: list[str] = []
all_lines += window(0x100329CC4, 0x100329F34, ".153 block_invoke")

# [C] generateSession
all_lines += window(0x100328D08, 0x1003292C4, "generateSession")

# [D] ctor + keygen heads
all_lines += window(0x100350A80, 0x100350B40, "session-ctor 0x100350a80 head")
all_lines += window(0x100340EA8, 0x100340F60, "keygen 0x100340ea8 head")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate114-out.txt")
outp.write_text("\n".join(all_lines), encoding="utf-8", errors="replace")

# condensed stdout: A/E + KEY-SLOT + all bls
print("\n".join(L))
print(f"\nSAVED {len(all_lines)} lines -> {outp}")
print("\n== KEY-SLOT-SHAPED stores + named bls ==")
for ln in all_lines:
    if "KEY-SLOT-SHAPED" in ln or ("; ->" in ln and "name" is not None):
        if "KEY-SLOT-SHAPED" in ln or "; ->" in ln:
            print(ln[:230])
