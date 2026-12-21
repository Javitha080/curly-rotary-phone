"""gate97 -- entry into the crypto region.

1. dump FSM head 0x1001ef8b8..0x1001ef9c0: does braa x13 read [ctx+0]
   directly or table[idx]?
2. reverse bl for UP-level encfns (callers of verify-mid/mid2 callers):
   0x100342ca4 0x100342cec 0x100342e34 0x100342ed0 0x100342f74
   0x100343010 0x1003430ac 0x100346988 0x100346c90 0x100346cd0
   0x100346d0c 0x100347038 0x10034707c 0x1003470c4 0x10034710c
   0x1003476dc 0x100347860 0x100347b24 0x100347dac 0x100347e00
   0x100344f38 0x100341aa4 0x10034836c
3. table reverse (idx 0..0x4000) for ANY target in 0x100340000..0x10034b000
4. whole-__TEXT paciza census: materialized ptr in 0x100340000..0x10034b000
   -> caller VA + enclosing fn

Evidence: lab/disasm/fsmhead97.asm + lab/logs/gate97-out.txt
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
UP = [0x100342CA4, 0x100342CEC, 0x100342E34, 0x100342ED0, 0x100342F74,
      0x100343010, 0x1003430AC, 0x100346988, 0x100346C90, 0x100346CD0,
      0x100346D0C, 0x100347038, 0x10034707C, 0x1003470C4, 0x10034710C,
      0x1003476DC, 0x100347860, 0x100347B24, 0x100347DAC, 0x100347E00,
      0x100344F38, 0x100341AA4, 0x10034836C, 0x100346B50, 0x100346F8C]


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
        elif ins.mnemonic in ("braa", "blraa", "braaz", "blraaz", "br", "blr"):
            note = "  ; *** PAC ***"
        elif ins.mnemonic.startswith("b") or ins.mnemonic in ("cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va+4*k)}: {ins.mnemonic:8s} {ins.op_str}{note}")
    return rows


# (1) FSM head dump
asm = ["# FSM head 0x1001ef8b8"] + win(0x1001EF8B8, 80)
L.append(f"[1] fsm head rows: {len(asm)-1}")

# (2) reverse bl for UP set
TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]
L.append("[2] bl callers of UP-level fns:")
rev: dict[int, list[int]] = {u: [] for u in UP}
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
        if t in rev:
            rev[t].append(va)
    va += 4
for u in UP:
    sites = rev[u]
    L.append(f"  {hex(u)}: {len(sites)} bls")
    for s in sites:
        L.append(f"      from {hex(s)} encfn {hex(enclosing(s))}")

# (3) table reverse -> 0x100340000..0x10034b000
L.append("[3] table slots targeting crypto region 0x100340000..0x10034b000:")
hits3 = 0
for idx in range(0, 0x4000):
    sv = TABLE + idx * 8
    o = m.vm_to_off(sv)
    if o is None:
        continue
    q = struct.unpack_from("<Q", data, o)[0]
    if q == 0:
        continue
    r = fixups.slot(sv)
    tgt = r[1] if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int) \
        else (r if isinstance(r, int) else None)
    if tgt and 0x100340000 <= tgt < 0x10034B000:
        div = (q >> 32) & 0xFFFF
        L.append(f"    idx={hex(idx)} div={hex(div)} -> {hex(tgt)}")
        hits3 += 1
L.append(f"    total: {hits3}")

# (4) whole-TEXT paciza -> crypto region
L.append("[4] paciza materializing 0x100340000..0x10034b000:")
va = TSTART
adrp: dict[str, int] = {}
hits4 = 0
while va < TEND:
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
        adrp[ops[0]] = int(ops[1][1:], 16)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp and ops[1] in adrp:
        adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
    elif ins.mnemonic == "paciza" and ops and ops[0] in adrp:
        t = adrp[ops[0]]
        if 0x100340000 <= t < 0x10034B000:
            L.append(f"    {hex(va)} paciza {ops[0]} = {hex(t)} "
                     f"encfn {hex(enclosing(va))}")
            hits4 += 1
    va += 4
L.append(f"    total: {hits4}")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\fsmhead97.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate97-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
