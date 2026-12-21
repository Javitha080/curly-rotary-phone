"""gate107 -- writer candidates: windows + enclosing + callers, and fixed B/C.

(a) rerun Class B (add#imm -> store) and Class C (add#imm -> bl arg) with
    fixed imm parse (strip '#')
(b) windows around the non-stack 64-bit store sites:
    0x10031ce28/ce64/ceac, 0x1003201fc/240/284, 0x100345d54,
    0x10026cb54/58, 0x10027fde4, 0x10007f870..890
(c) enclosing fn + bl callers for each
(d) identify what 0x10031cc94 / 0x10031fdf8 are (string refs nearby,
    entry from generateSession region)

Evidence: lab/logs/gate107-out.txt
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
READ_HELPER = 0x1000045D0
IMMS = (0x58, 0x60, 0x68)


def word(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<I", data, o)[0]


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


# ---------- (a) fixed B/C ----------
L.append("[a] fixed Class B (add#imm -> store) / Class C (add#imm -> bl):")
hitsB: dict[int, list[tuple[int, str, int]]] = {}
hitsC: dict[int, list[tuple[int, str, int, int]]] = {}
va = TSTART
while va < TEND:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    ins = next(iter(md.disasm(data[o:o + 4], va)), None)
    if ins is None:
        va += 4
        continue
    mn, op = ins.mnemonic, ins.op_str
    if mn == "add" and "[" not in op:
        parts = [p.strip() for p in op.split(",")]
        if len(parts) >= 3 and parts[0].startswith(("x", "w")):
            dest = parts[0]
            try:
                immv = int(parts[2].lstrip("#"), 0)
            except ValueError:
                immv = -1
            if immv in IMMS:
                fwd = va
                for _ in range(24):
                    fwd += 4
                    fo = m.vm_to_off(fwd)
                    if fo is None:
                        break
                    fi = next(iter(md.disasm(data[fo:fo + 4], fwd)), None)
                    if fi is None:
                        break
                    fm, fo_ = fi.mnemonic, fi.op_str
                    if fm in ("add", "mov", "ldr", "orr", "sub", "adrp") \
                            and "[" not in fo_ and fo_.split(",")[0].strip() == dest:
                        break
                    if fm in ("str", "stp", "stur"):
                        pre = fo_.split("[")[0]
                        if dest in pre.split(",")[0]:
                            hitsB.setdefault(enclosing(va), []).append(
                                (va, dest, fwd))
                            break
                    if fm == "bl" and dest in ("x0", "x1", "x2", "x3"):
                        try:
                            callee = int(fo_, 16)
                        except ValueError:
                            break
                        hitsC.setdefault(enclosing(va), []).append(
                            (va, dest, fwd, callee))
                        break
    va += 4

L.append(f"  B: {sum(len(v) for v in hitsB.values())} in {len(hitsB)} fns")
for enc in sorted(hitsB):
    for addva, dest, stva in hitsB[enc]:
        L.append(f"    fn {hex(enc)}: add@{hex(addva)} -> str@{hex(stva)} via {dest}")
L.append(f"  C: {sum(len(v) for v in hitsC.values())} in {len(hitsC)} fns")
callees: dict[int, list[int]] = {}
for enc in hitsC:
    for addva, dest, blva, callee in hitsC[enc]:
        callees.setdefault(callee, []).append(addva)
for c in sorted(callees):
    tag = " (READ-HELPER)" if c == READ_HELPER else ""
    fns = sorted({hex(enclosing(a)) for a in callees[c]})
    L.append(f"    callee {hex(c)}{tag}: {len(callees[c])} sites fns={fns[:10]}")

# ---------- (b/c) windows + enclosing + callers ----------
SITES = [
    0x10031CE28, 0x10031CE64, 0x10031CEAC,
    0x1003201FC, 0x100320240, 0x100320284,
    0x100345D54, 0x10026CB54, 0x10027FDE4, 0x10007F870,
]
L.append("[b] windows:")
seen_enc: dict[int, int] = {}
for s in SITES:
    enc = enclosing(s)
    seen_enc[enc] = seen_enc.get(enc, 0) + 1
    L.append(f"  -- site {hex(s)} enc={hex(enc)}:")
    L.extend(window(s - 0x30, 26))

L.append("[c] enclosing fns + bl callers:")
for enc in sorted(seen_enc):
    callers = bl_callers(enc)
    L.append(f"  fn {hex(enc)}: {len(callers)} bl callers -> {callers[:8]}")

# ---------- (d) what are the candidate fns? string/CFString refs in head window ----------
L.append("[d] head windows of the two hot fns:")
for enc in (0x10031CC94, 0x10031FDF8):
    if word(enc) is None:
        continue
    L.append(f"  -- {hex(enc)} head:")
    L.extend(window(enc, 40))

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate107-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:240])
