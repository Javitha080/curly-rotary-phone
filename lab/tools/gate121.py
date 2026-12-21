"""gate121 -- identify THE key-slot writer candidate and the EC validator's key source.

gate120 findings (with ldp/ldur misclassification corrected):
  - ONLY x-reg pointer WRITE to +0x58 outside stack slots in the whole
    session region = 0x1003201fc `str x0, [x20, #0x58]` (paired READ at
    0x1003201f8) -- THE latch-writer candidate.
  - `_validateSignatureEC` 0x1003424a0 `ldp x8, x3, [x21, #0x58]` is a
    READ of a {ptr,len} pair at +0x58/+0x60 -- the verify-key blob read.
  - No #0x41 (65) / #0x55 (85) length checks or [x+0x41] reads anywhere
    in ingest/validate path (gate115 [D]) -- C-field likely never read.

Dumps:
  [A] symtab entries 0x10031e000..0x100322000 (name the 0x1003201f8 fn)
  [B] enclosing fn walk-back for 0x1003201f8
  [C] window 0x100320140..0x1003202c0 (the read-modify-write context)
  [D] bl callers of _validateSignatureEC 0x100342314 (binary-wide)
  [E] window _validateSignatureEC 0x100342314..0x1003424e0 (x21 origin,
      what x8/x3 are)

Evidence: lab/logs/gate121-out.txt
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
        elif ins.mnemonic in ("str", "stp", "stur", "strb", "strh", "ldp", "ldur"):
            note += "  ; **STORE**" if ins.mnemonic[0] == "s" else "  ; (load)"
        if "#0x58" in ins.op_str:
            note += "  <== +0x58"
        out.append(f"    {hex(cur)}: {ins.mnemonic} {ins.op_str}{note}")
        cur += 4
    out.append("")
    return out


def find_bls(target: int) -> list[int]:
    out = []
    for seg in m.segments:
        nm = seg.get("name") or ""
        if nm not in ("__TEXT_EXEC", "__TEXT"):
            continue
        va0 = seg["vmaddr"]
        sz = seg.get("vmsize") or 0
        cur = va0
        while cur < va0 + sz:
            o = m.vm_to_off(cur)
            if o is None:
                cur += 4
                continue
            chunk = data[o:o + min(0x8000, va0 + sz - cur)]
            for ins in md.disasm(chunk, cur):
                if ins.mnemonic == "bl":
                    try:
                        t = int(ins.op_str.lstrip("#"), 16)
                    except ValueError:
                        continue
                    if t == target:
                        out.append(ins.address)
            cur += 0x8000
    return out


L.append("[A] symtab 0x10031e000..0x100322000:")
for d, n in syms:
    if 0x10031E000 <= d <= 0x100322000 and n:
        L.append(f"  {hex(d)}  {n}")

L.append("\n[B] enclosing fn walk-back for 0x1003201f8:")
enc = 0
c = 0x1003201F8
while c > 0x10031C000:
    o = m.vm_to_off(c)
    if o is None:
        c -= 4
        continue
    ins = next(iter(md.disasm(data[o:o + 4], c)), None)
    if ins and ins.mnemonic in ("pacibsp", "paciasp"):
        enc = c
        break
    c -= 4
L.append(f"  enc={hex(enc)} {name_at(enc)}" if enc else "  (none found)")

all_lines: list[str] = []
all_lines += window(0x100320140, 0x1003202C0, "writer-cand context")
all_lines += window(0x100342314, 0x1003424E0, "_validateSignatureEC")

L.append("\n[D] bl callers of _validateSignatureEC 0x100342314:")
cs = find_bls(0x100342314)
for c2 in cs:
    L.append(f"  {hex(c2)}  {name_at(c2)}")
if not cs:
    L.append("  (none -- table/PAC-reached only)")

L.append("\n[D2] bl callers of _validateSignatureRSA 0x100342038:")
cs2 = find_bls(0x100342038)
for c2 in cs2:
    L.append(f"  {hex(c2)}  {name_at(c2)}")
if not cs2:
    L.append("  (none)")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate121-out.txt")
outp.write_text("\n".join(L + all_lines), encoding="utf-8", errors="replace")
print("\n".join(L))
print(f"\nSAVED {len(L) + len(all_lines)} lines -> {outp}")
