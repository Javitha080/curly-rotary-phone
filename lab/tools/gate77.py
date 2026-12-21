"""gate77 -- pin the four indirect-call sites of verify fn 0x1001ef8b8.

Two independent filters per site:
  (1) S-box constancy: byte = g(input), g(b) = (b ^ t2[t1[b]^eor]) & 0xff.
      If |{g(b) : b in 0..255}| == 1 the slot idx = base + c is unique no
      matter what the rolling counter / stack junk input is.
  (2) PAC diversity: blraa x8, x17 authenticates only slots whose arm64e
      stored diversity (qword bits 32..47) equals x17.  fixups.slot() strips
      diversity, so read raw qwords here.

Sites (from mbdz_target.asm):
  B: t1=0x1003a3a80 t2=0x1003a3b80 eor=0xeb base=0x786 x17=0xd16  (x0="Inside P.." str)
  C: t1=0x1003a3480 t2=0x1003a3580 eor=0x56 base=0x718 x17=0xcd9b (x0=sp+0x60 struct)
  D: t1=0x1003a3e80 t2=0x1003a3f80 eor=0x26 base=0x780 x17=0x8c0c (x0=sp+0x60, x1=sp+0x48)
  E: t1=0x1003a3880 t2=0x1003a3980 eor=0xd9 base=0x6f1 x17=0x8c0c (x0=sp+0x60, x1=sp+0x50)

Evidence: lab/disasm/mbdz_calls.asm + lab/logs/gate77-out.txt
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

TABLE = 0x1003E3FB0
SITES = {
    "B": dict(t1=0x1003A3A80, t2=0x1003A3B80, eor=0xEB, base=0x786, x17=0xD16),
    "C": dict(t1=0x1003A3480, t2=0x1003A3580, eor=0x56, base=0x718, x17=0xCD9B),
    "D": dict(t1=0x1003A3E80, t2=0x1003A3F80, eor=0x26, base=0x780, x17=0x8C0C),
    "E": dict(t1=0x1003A3880, t2=0x1003A3980, eor=0xD9, base=0x6F1, x17=0x8C0C),
}
fixups_got = dict(fixups.got_binds())


def cstr(va: int, n: int = 140) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        s = data[o:e][:n].decode("utf-8", "replace")
        return s if all(32 <= ord(c) < 127 for c in s) else ""
    except Exception:  # noqa: BLE001
        return ""


def bytes256(va: int) -> list[int] | None:
    o = m.vm_to_off(va)
    if o is None or o + 256 > len(data):
        return None
    return list(data[o:o + 256])


def stub_name(tva: int) -> str | None:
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
            ops = [o2.strip() for o2 in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                base = ins.op_str.split("[")[1].split(",")[0].strip()
                if base in regs and "#0x" in ins.op_str:
                    imm = int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(regs[base] + imm)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


def raw_q(va: int) -> int | None:
    o = m.vm_to_off(va)
    if o is None or o + 8 > len(data):
        return None
    return struct.unpack_from("<Q", data, o)[0]


def window(t: int, n: int = 64) -> list[str]:
    rows: list[str] = []
    adrp: dict[str, int] = {}
    va = t
    for _ in range(n):
        o = m.vm_to_off(va)
        if o is None or o + 4 > len(data):
            break
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins is None:
            va += 4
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
            nm = stub_name(tt)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(tt)}"
        rows.append(f"    {hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}")
        if ins.mnemonic == "ret" and len(rows) > 4:
            break
        va += 4
    return rows


# ---- site B x0 string ----
s = cstr(0x10037DC50)
L.append(f"[0] site-B x0 cstr @0x10037dc50 = '{s}'")

asm: list[str] = [f"# verify-fn call-site targets (table {hex(TABLE)})"]

for name, st in SITES.items():
    t1 = bytes256(st["t1"])
    t2 = bytes256(st["t2"])
    if t1 is None or t2 is None:
        L.append(f"[{name}] S-box tables unreadable")
        continue
    # (1) constancy of g(b) = (b ^ t2[t1[b]^eor]) & 0xff
    gset = {(b ^ t2[t1[b] ^ st["eor"]]) & 0xFF for b in range(256)}
    const = sorted(gset)
    L.append(f"[{name}] constancy |g|={len(gset)} set={const[:8]}{'...' if len(const) > 8 else ''}")

    # (2) diversity filter over the site's 256-slot window
    div_hits: list[tuple[int, int]] = []   # (idx, target)
    for idx in range(st["base"], st["base"] + 256):
        q = raw_q(TABLE + idx * 8)
        if q is None:
            continue
        auth = (q >> 63) & 1
        if not auth:
            continue
        div = (q >> 32) & 0xFFFF
        if div == st["x17"]:
            r = fixups.slot(TABLE + idx * 8)
            if isinstance(r, tuple) and r[0] == "auth":
                div_hits.append((idx, r[1]))
    L.append(f"[{name}] diversity=={hex(st['x17'])}: {len(div_hits)} slots")
    for idx, tgt in div_hits:
        L.append(f"      idx {hex(idx)} -> {hex(tgt)}")

    # constancy-pinned slot (if unique)
    pin: int | None = None
    if len(const) == 1:
        pin = st["base"] + const[0]
        r = fixups.slot(TABLE + pin * 8)
        L.append(f"[{name}] PINNED idx {hex(pin)} -> {r!r}")
        if isinstance(r, tuple) and r[0] == "auth":
            q = raw_q(TABLE + pin * 8)
            div = (q >> 32) & 0xFFFF if q else -1
            L.append(f"      stored diversity={hex(div)} (site x17={hex(st['x17'])}) "
                     f"match={div == st['x17']}")
            div_hits = [(pin, r[1])]   # pinned slot wins

    # dump targets (pinned first, then diversity matches)
    seen: set[int] = set()
    order: list[int] = []
    if pin is not None:
        rr = fixups.slot(TABLE + pin * 8)
        if isinstance(rr, tuple) and rr[0] == "auth":
            order.append(rr[1])
    for _, tgt in div_hits:
        if tgt not in order:
            order.append(tgt)
    for tgt in order:
        if tgt in seen:
            continue
        seen.add(tgt)
        o = m.vm_to_off(tgt)
        head = ""
        if o is not None and o + 4 <= len(data):
            w0 = struct.unpack_from("<I", data, o)[0]
            if w0 in (0xD503233F, 0xD503237F):
                head = "  [PAC-HEAD]"
        asm.append(f"## site {name} -> {hex(tgt)}{head}")
        asm += window(tgt)

out_asm = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\mbdz_calls.asm")
out_asm.write_text("\n".join(asm), encoding="utf-8", errors="replace")
L.append(f"[9] wrote {len(asm)} lines -> {out_asm.name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate77-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
