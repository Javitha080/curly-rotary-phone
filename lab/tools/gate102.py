"""gate102 -- corrected status search + #0x58 writer census + decomp inventory.

(a) MOVN imm16: 0xa7af (-42928), 0xa7a3 (-42916), 0xa426 (-42023),
    0xa794 (-42901) -> enclosing fns + window 14 for the NEW hits
(b) `add xN, xM, #0x58` census (reg-indirect +0x58 addressing) in
    0x1001ef8b8..0x1001f0600, 0x100341000..0x10034b000,
    0x10026c000..0x100289000, 0x1002ed000..0x1002ef000
(c) full list of lab/decomp/*.c

Evidence: lab/disasm/gate102.asm + lab/logs/gate102-out.txt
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
                              "pacia", "pacib", "paciasp", "paciaz", "pacibz"):
            note = "  ; *** PAC ***"
        elif ins.mnemonic.startswith("b") or ins.mnemonic in ("cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va+4*k)}: {ins.mnemonic:8s} {ins.op_str}{note}")
    return rows


# (a) MOVN search
L.append("[a] MOVN status materialization (corrected imm):")
seen_sites: set[int] = set()
for label, imm in (("-42928 (imm 0xa7af)", 0xA7AF),
                   ("-42916 (imm 0xa7a3)", 0xA7A3),
                   ("-42023 (imm 0xa426)", 0xA426),
                   ("-42901 (imm 0xa794)", 0xA794)):
    va = TSTART
    hits = []
    while va < TEND:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        if (w & 0xFF800000) in (0x92800000, 0x12800000) \
                and ((w >> 5) & 0xFFFF) == imm:
            hits.append(va)
        va += 4
    L.append(f"  {label}: {len(hits)} sites")
    for h in hits[:14]:
        L.append(f"      {hex(h)} encfn {hex(enclosing(h))}")
        if imm in (0xA7AF, 0xA7A3) and h not in seen_sites:
            seen_sites.add(h)

asm: list[str] = []
first = True
for h in sorted(seen_sites):
    if first:
        asm += [f"# -42928/-42916 producers {hex(h)}"] + win(h - 0x20, 26)
        first = False
    else:
        asm += ["", f"# producer {hex(h)}"] + win(h - 0x20, 26)

# (b) add #0x58 census
L.append("[b] add reg,#0x58 census:")
REGIONS = ((0x1001EF8B8, 0x1001F0600, "fsm"),
           (0x100341000, 0x10034B000, "crypto"),
           (0x10026C000, 0x100289000, "disp26-28"),
           (0x1002ED000, 0x1002EF000, "ucrt"))
for lo, hi, tag in REGIONS:
    va = lo
    hits = 0
    while va < hi:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        # ADD imm12: 0x11000000/0x91000000 family, imm12 == 0x58
        if (w & 0xFFC00000) in (0x11000000, 0x91000000) \
                and ((w >> 10) & 0xFFF) == 0x58:
            rd, rn = w & 0x1F, (w >> 5) & 0x1F
            L.append(f"  {tag} {hex(va)}: add x{rd}, x{rn}, #0x58 "
                     f"encfn {hex(enclosing(va))}")
            hits += 1
        va += 4
    L.append(f"  {tag}: {hits}")

# (c) decomp inventory
L.append("[c] decomp inventory:")
d = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\decomp")
if d.is_dir():
    files = sorted(d.glob("*.c"))
    L.append(f"  total: {len(files)}")
    for f in files:
        L.append(f"  {f.name}")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\gate102.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate102-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines /", len(asm), "asm rows")
for ln in L:
    print(ln[:300])
