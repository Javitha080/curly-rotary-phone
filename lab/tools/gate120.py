"""gate120 -- comprehensive key-slot (#0x58) access map + ingest wrapper.

[A] _xtiKg wrapper 0x1003413b8..0x100341500 (how kp bytes enter the frame)
[B] _mbdz5ztWyQD wrapper 0x100340d54..0x100340ea0 head
[C] ALL ldr/str with #0x58 in island 0x1001f0000..0x1002b0000 (mega-fn
    0x100200e74 included) -- with enclosing fn + 6-insn context
[D] ALL ldr/str with #0x58 in 0x100320000..0x100355000 (session/handshake
    region) -- excluding obvious objc property offsets? no, print all,
    we classify after
[E] FSM head 0x1001ef8b8..0x1001efa20 (frame layout decode)

Evidence: lab/logs/gate120-out.txt
"""
from __future__ import annotations

import pathlib
import re
import struct
import sys

sys.stdout.reconfigure(encoding="encoding=utf-8" if False else "utf-8",
                       errors="replace")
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


def ann_bl(t: int) -> str:
    nm = stub_got(t)
    if nm:
        return nm
    return name_at(t)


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
                adrp.pop(ops[0], None)
            else:
                adrp.pop(ops[0], None)
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                note = f"  ; -> {hex(t)} {ann_bl(t)}"
            except ValueError:
                pass
        elif ins.mnemonic in ("str", "stp", "stur", "strb", "strh"):
            note += "  ; **STORE**"
        out.append(f"    {hex(cur)}: {ins.mnemonic} {ins.op_str}{note}")
        cur += 4
    out.append("")
    return out


def scan58(vlo: int, vhi: int, label: str) -> list[str]:
    out = [f"[{label}] #0x58 accesses {hex(vlo)}..{hex(vhi)}:"]
    cur = vlo
    hits: list[tuple[int, str, str]] = []
    while cur < vhi:
        o = m.vm_to_off(cur)
        if o is None:
            cur += 4
            continue
        chunk = data[o:o + min(0x8000, vhi - cur)]
        prev: list[str] = []
        for ins in md.disasm(chunk, cur):
            if re.search(r"\[.*#0x58\]", ins.op_str) and ins.mnemonic.startswith(
                    ("ldr", "str", "ldp", "stp", "ldur", "stur", "ldrb", "strb")):
                kind = "READ" if ins.mnemonic.startswith("ldr") else "WRITE"
                # enclosing: nearest pacibsp/paciasp within 0x2000 back
                enc = 0
                c = ins.address
                stop = max(vlo, ins.address - 0x2000)
                while c > stop:
                    oo = m.vm_to_off(c)
                    if oo is None:
                        c -= 4
                        continue
                    ii = next(iter(md.disasm(data[oo:oo + 4], c)), None)
                    if ii and ii.mnemonic in ("pacibsp", "paciasp"):
                        enc = c
                        break
                    c -= 4
                hits.append((ins.address, kind,
                             f"{ins.mnemonic} {ins.op_str} | enc={hex(enc)} "
                             f"{name_at(enc)}"))
            if ins.address >= vhi:
                break
        cur += 0x8000
    out.append(f"  {len(hits)} hits")
    for va, kind, txt in hits:
        out.append(f"    {hex(va)} [{kind}] {txt}")
    out.append("")
    return out


all_lines: list[str] = []
all_lines += window(0x1003413B8, 0x100341500, "_xtiKg wrapper")
all_lines += window(0x100340D54, 0x100340E50, "_mbdz5ztWyQD wrapper head")
all_lines += window(0x1001EF8B8, 0x1001EFA40, "FSM head")

L += scan58(0x1001F0000, 0x1002B0000, "island")
L += scan58(0x100320000, 0x100355000, "session-region")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate120-out.txt")
outp.write_text("\n".join(L + all_lines), encoding="utf-8", errors="replace")
print("\n".join(L))
print(f"SAVED {len(L) + len(all_lines)} lines -> {outp}")
