"""gate105 -- DECISIVE H1/H2 trace: who WRITES session struct+0x58 (the key blob).

(a) function boundaries 0x100341300..0x100341e00 (pacibsp/paciasp heads)
(b) enclosing fn of the 5 add #0x58 sites (0x1003418b4..0x100341a5c):
    - dump ±0x50 bytes around each add site
    - classify: track the add result forward until overwrite; note
      str/stp (WRITE), bl arg (READ), cmp/ccmp (bounds)
(c) scan the whole enclosing fn for direct str/stp with #0x58/#0x60/#0x68
(d) bl xrefs to that fn head (who calls it)
(e) same classification for verify-upper add sites 0x10034a528/610/620
    (confirm READ side: struct+0x58 is consumed there)

Evidence: lab/logs/gate105-out.txt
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

PACIBSP = 0xD503233F
PACIASP = 0xD503237F


def word(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None:
        return None
    return struct.unpack_from("<I", data, o)[0]


def heads_between(lo: int, hi: int) -> list[int]:
    out = []
    va = lo
    while va < hi:
        w = word(va)
        if w in (PACIBSP, PACIASP):
            out.append(va)
        va += 4
    return out


def enclosing(va: int, back: int = 0x20000) -> int:
    x = va & ~3
    while x > va - back:
        w = word(x)
        if w is None:
            return 0
        if w in (PACIBSP, PACIASP):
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


def window(va: int, n: int) -> list[tuple[int, str, str]]:
    out = []
    cur = va
    for _ in range(n):
        o = m.vm_to_off(cur)
        if o is None:
            out.append((cur, ".long", "gap"))
            cur += 4
            continue
        ins = next(iter(md.disasm(data[o:o + 4], cur)), None)
        if ins is None:
            out.append((cur, ".long", hex(struct.unpack_from("<I", data, o)[0])))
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
        out.append((cur, ins.mnemonic, ins.op_str + note))
        cur += 4
    return out


def fmt(win: list[tuple[int, str, str]]) -> list[str]:
    return [f"    {hex(a)}: {mn} {op}" for a, mn, op in win]


def classify(head: int, end: int, add_va: int) -> list[str]:
    """Track forward from add site: which regs are the result, what happens."""
    res: list[str] = []
    win = window(add_va, 48)
    # find dest reg of the add at add_va
    dest = None
    for a, mn, op in win:
        if a == add_va and mn == "add" and op.startswith("x"):
            dest = op.split(",")[0].strip()
            break
    if dest is None:
        # try reading the add directly
        for a, mn, op in win:
            if a == add_va and mn == "add":
                dest = op.split(",")[0].strip()
                break
    res.append(f"  add site {hex(add_va)} dest={dest}")
    if dest is None:
        return res
    hit = False
    for a, mn, op in win:
        if a <= add_va:
            continue
        # overwrite of dest by a different-value add/ldr/mov => stop
        uses = dest in op
        if not uses:
            continue
        if mn in ("str", "stp") and op.startswith((",", "")) is False:
            pass
        if mn in ("str", "stp"):
            # store where dest is base (before first comma inside brackets context)
            head_part = op.split("[")[0]
            if dest in head_part.split(",")[0]:
                res.append(f"    {hex(a)}: {mn} {op}   <-- STORE via {dest}")
                hit = True
                break
        if mn == "bl":
            res.append(f"    {hex(a)}: bl {op} (arg may contain {dest})")
        if mn in ("cmp", "ccmp", "b.hi", "b.ls", "b.lo", "b.hs"):
            res.append(f"    {hex(a)}: {mn} {op}")
        if mn in ("add", "ldr", "mov", "orr") and op.split(",")[0].strip() == dest:
            # redefinition without brackets => address reused
            if "[" not in op:
                res.append(f"    {hex(a)}: redefined {mn} {op} -- stop")
                break
    if not hit:
        res.append("    (no direct store through add result in 48 ins)")
    return res


# ---------- (a) boundaries ----------
L.append("[a] function heads 0x100341300..0x100341e00:")
heads1 = heads_between(0x100341300, 0x100341E00)
for h in heads1:
    L.append(f"    {hex(h)}")

# ---------- (b) enclosing + windows ----------
ADD_SITES = [0x1003418B4, 0x10034192C, 0x100341958, 0x1003419D8,
             0x100341A5C, 0x100341AA4]
L.append("[b] enclosing fn of add-#0x58 sites + classification:")
h1 = enclosing(ADD_SITES[0])
L.append(f"    enclosing head = {hex(h1)}")
# fn end = next head after h1
nxt = [h for h in heads_between(h1 + 4, h1 + 0x40000)]
end1 = nxt[0] if nxt else h1 + 0x40000
L.append(f"    fn end (next head) = {hex(end1)}  size={hex(end1 - h1)}")

for s in ADD_SITES:
    w = window(s - 8, 14)
    L.append(f"  -- window @{hex(s)}:")
    L.extend(fmt(w))
    L.extend(classify(h1, end1, s))

# ---------- (c) direct stores in enclosing fn ----------
L.append("[c] direct str/stp with #0x58/#0x60/#0x68 in enclosing fn:")
va = h1
while va < end1:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    ins = next(iter(md.disasm(data[o:o + 4], va)), None)
    if ins is not None and ins.mnemonic in ("str", "stp", "ldr", "ldp"):
        for imm in ("#0x58", "#0x60", "#0x68"):
            if imm in ins.op_str:
                L.append(f"    {hex(va)}: {ins.mnemonic} {ins.op_str}")
                break
    va += 4

# ---------- (d) bl xrefs ----------
L.append(f"[d] bl xrefs to {hex(h1)}:")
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
        t = va + imm * 4
        if t == h1:
            enc = enclosing(va, 0x8000)
            L.append(f"    caller {hex(va)} (enc {hex(enc)})")
    va += 4

# ---------- (e) verify-upper read side ----------
L.append("[e] verify-upper add #0x58 sites classification:")
vu_sites = [0x10034A528, 0x10034A610, 0x10034A620]
hv = enclosing(vu_sites[0])
L.append(f"    enclosing head = {hex(hv)}")
for s in vu_sites:
    w = window(s - 8, 12)
    L.append(f"  -- window @{hex(s)}:")
    L.extend(fmt(w))
    L.extend(classify(hv, hv + 0x1000, s))

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate105-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:240])
