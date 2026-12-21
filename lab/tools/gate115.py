"""gate115 -- locate the serverKP parser and settle whether C (bytes 65..85) is read.

Questions:
  [A] symtab names: any parse/import/key-with-data symbols?
  [B] echo window 0x10032b894..0x10032b954 (what exactly is echoed:
      raw NSData stored in session, or re-derived?)
  [C] keyparse candidate 0x100345d00..0x100345e80 (len-clamp from gate102)
  [D] whole-crypto-region scan for C-shape reads:
        - ldrb/ldr with offset #0x41 (65) or #0x45 (69)
        - add/sub immediate #0x41 / #0x51(81) / #0x55(85)
        - cmp #0x55 (85-length check)
      in 0x1001ef000..0x100355000 excluding PAC-trap padding
  [E] for each hit: enclosing fn + name_at + 12-insn context

Evidence: lab/logs/gate115-out.txt
"""
from __future__ import annotations

import pathlib
import re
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


# [A] symtab name grep
L.append("[A] symtab name hits:")
KEYS = ("keyparse", "parsekey", "serverkey", "sessionkey", "publickey",
        "createwithdata", "withdata", "importkey", "secitem", "ecpoint",
        "keyfrom", "point", "0x58")
seen = set()
for d, n in syms:
    low = n.lower()
    if any(k in low for k in ("keyparse", "parsekey", "serverkey",
                              "sessionkey", "createwithdata", "importkey",
                              "ecpoint", "keyfromdata", "pubkey")):
        if n not in seen:
            seen.add(n)
            L.append(f"  {hex(d)}  {n}")
if not seen:
    L.append("  (none)")

# [B] echo window
all_lines: list[str] = []
all_lines += window(0x10032B894, 0x10032B954, "echo site block.202")

# [C] keyparse candidate
all_lines += window(0x100345D00, 0x100345E80, "keyparse cand 0x100345d54")

# [D] C-shape scan
L.append("\n[D] C-shape reads in 0x1001ef000..0x100355000:")
hits: list[tuple[int, str]] = []
cur = 0x1001EF000
end = 0x100355000
while cur < end:
    o = m.vm_to_off(cur)
    if o is None:
        cur += 4
        continue
    chunk = data[o:o + 0x4000]
    for ins in md.disasm(chunk, cur):
        op = ins.op_str
        keep = False
        # offset-65/69/81/85 memory operands (exact imm, not prefix of 0x410)
        if "[" in op and any(
                re.search(rf"#0x{x}(?![0-9a-f])", op)
                for x in ("41", "45", "51", "55")):
            if ins.mnemonic.startswith(("ldr", "ldrb", "ldrh", "ldur", "str")):
                keep = True
        # add/sub/cmp immediate 65/85
        if ins.mnemonic in ("add", "sub", "cmp", "subs") and \
                any(re.search(rf"#0x{x}(?![0-9a-f])", op)
                    for x in ("41", "45", "51", "55")):
            keep = True
        if keep:
            hits.append((ins.address, f"{ins.mnemonic} {op}"))
        if ins.address >= end:
            break
    cur += 0x4000

# filter: keep only hits whose immediate is small-offset style (already) and
# dedup; cap output
by_fn: dict[int, list[tuple[int, str]]] = {}
for va, txt in hits:
    # enclosing: nearest pacibsp/paciasp at or before va within 0x4000
    enc = 0
    c = va
    while c > va - 0x4000:
        o = m.vm_to_off(c)
        if o is None:
            c -= 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], c)), None)
        if ins and ins.mnemonic in ("pacibsp", "paciasp"):
            enc = c
            break
        c -= 4
    by_fn.setdefault(enc, []).append((va, txt))

L.append(f"  total raw hits: {len(hits)} in {len(by_fn)} fns")
for enc in sorted(by_fn):
    nm = name_at(enc) if enc else "?"
    # skip obvious objc_msgSend stubs / stack chk
    if "_objc_msgSend" in nm or "stack_chk" in nm:
        continue
    L.append(f"  fn {hex(enc)} {nm}: {len(by_fn[enc])} hits")
    for va, txt in by_fn[enc][:8]:
        L.append(f"      {hex(va)}: {txt}")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate115-out.txt")
outp.write_text("\n".join(L + all_lines), encoding="utf-8", errors="replace")
print("\n".join(L))
print(f"\nSAVED {len(L) + len(all_lines)} lines -> {outp}")
