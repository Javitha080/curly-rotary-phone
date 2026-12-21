"""gate76 -- enumerate the OLLVM jump-table slots of verify fn 0x1001ef8b8.

gate75 dumped the head; the fn dispatches through table base 0x1003e3fb0 with
four index forms:
  A) sxtw main-state dispatch            (idx = f(session state))
  B) byte + 0x786  (blraa x17=0xd16)     (x0 = CFString-ish 0x10037dc50)
  C) byte + 0x718  (blraa x17=?)
  D) byte + 0x780  (blraa x17=0x8c0c)    (x0=sp+0x60 struct, x1=sp+0x48)  <-- real call
  E) byte + 0x6f1  (blraa x17=0x8c0c)    (x0=sp+0x60 struct, x1=sp+0x50)  <-- real call

byte = S-box(rolling global counter) so all 256 slots per range are statically
reachable.  Resolve EVERY slot idx 0..0xC00 of the table, group unique auth
targets, dump annotated windows -> identify the crypto callee + session ivars.

Evidence: lab/disasm/mbdz_slots.asm + lab/logs/gate76-out.txt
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
RANGES = {
    "E(byte+0x6f1)": (0x6F1, 0x6F1 + 256),
    "C(byte+0x718)": (0x718, 0x718 + 256),
    "D(byte+0x780)": (0x780, 0x780 + 256),
    "B(byte+0x786)": (0x786, 0x786 + 256),
}


def cstr(va: int, n: int = 100) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        s = data[o:e][:n].decode("utf-8", "replace")
        return s if all(32 <= ord(c) < 127 for c in s) else ""
    except Exception:  # noqa: BLE001
        return ""


def stub_name(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            va = tva + 4 * k
            ins = next(iter(md.disasm(data[m.vm_to_off(va):m.vm_to_off(va) + 4], va)), None)
            if ins is None:
                return None
            ops = [o.strip() for o in ins.op_str.split(",")]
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


fixups_got = dict(fixups.got_binds())

# ---- crypto-ish imports present in the binary (for callee recognition) ----
crypto_imp = sorted(
    {n for _, n in fixups_got.items()
     if any(k in n.lower() for k in (
         "seckey", "ccec", "ccsha", "hmac", "ccdigest", "ccmac", "memcmp",
         "bcmp", "timingsafe", "ccrsa", "ccsrp", "secrandom", "cccryptor",
         "seccertificate", "sectrust", "seckey"))})
L.append(f"[0] crypto-ish imports ({len(crypto_imp)}):")
for n in crypto_imp:
    L.append(f"      {n}")

# ---- resolve every slot 0..0xC00 ----
idx_map: dict[int, object] = {}
for idx in range(0xC00):
    r = fixups.slot(TABLE + idx * 8)
    idx_map[idx] = r

resolved = {i: r[1] for i, r in idx_map.items()
            if isinstance(r, tuple) and len(r) == 2 and r[0] == "auth"}
L.append(f"[1] resolved auth slots: {len(resolved)} / 0xC00")

# ---- per-range grouping ----
range_report: dict[str, dict[int, set[int]]] = {}
for name, (lo, hi) in RANGES.items():
    grp: dict[int, set[int]] = {}
    for i in range(lo, hi):
        t = resolved.get(i)
        if t is not None:
            grp.setdefault(t, set()).add(i)
    range_report[name] = grp
    L.append(f"[2] {name} idx {hex(lo)}..{hex(hi)}: "
             f"{sum(len(v) for v in grp.values())} slots -> {len(grp)} unique targets")
    for t, ids in sorted(grp.items()):
        L.append(f"      {hex(t)}  <- idx {hex(min(ids))}..{hex(max(ids))} ({len(ids)})")

# ---- union of D+E targets (the two blraa x17=0x8c0c real-call sites) ----
union = sorted(set(range_report["D(byte+0x780)"]) | set(range_report["E(byte+0x6f1)"]))
L.append(f"[3] D+E union unique targets: {len(union)}")

# ---- also union of B,C (dispatch/log sites) ----
union_bce = sorted(set(union)
                   | set(range_report["B(byte+0x786)"])
                   | set(range_report["C(byte+0x718)"]))
L.append(f"[4] B+C+D+E union unique targets: {len(union_bce)}")


def window(t: int, n: int = 72) -> list[str]:
    rows: list[str] = []
    adrp: dict[str, int] = {}
    va = t
    for _ in range(n):
        off = m.vm_to_off(va)
        if off is None or off + 4 > len(data):
            break
        ins = next(iter(md.disasm(data[off:off + 4], va)), None)
        if ins is None:
            va += 4
            continue
        note = ""
        ops = [o.strip() for o in ins.op_str.split(",")]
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
        elif ins.mnemonic in ("b", "b.eq", "b.ne", "b.gt", "b.lt", "b.hs", "b.lo",
                              "b.le", "b.ge", "cbz", "cbnz", "ret"):
            note = ""
        rows.append(f"    {hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}")
        if ins.mnemonic == "ret" and len(rows) > 4:
            break
        va += 4
    return rows


# ---- dump windows for D+E union (real-call candidates) ----
asm_lines: list[str] = [f"# verify-fn jump table targets  table {hex(TABLE)}"]
asm_lines.append("# === D+E (blraa x17=0x8c0c call sites) ===")
for t in union:
    head_mark = ""
    off0 = m.vm_to_off(t)
    if off0 is None or off0 + 4 > len(data):
        asm_lines.append(f"## target {hex(t)}  [UNMAPPED]")
        continue
    w0 = struct.unpack_from("<I", data, off0)[0]
    if w0 in (0xD503233F, 0xD503237F):
        head_mark = "  [PAC-HEAD]"
    asm_lines.append(f"## target {hex(t)}{head_mark}")
    asm_lines += window(t)

asm_lines.append("# === B+C union (other dispatch sites) ===")
only_bc = sorted((set(range_report["B(byte+0x786)"])
                  | set(range_report["C(byte+0x718)"])) - set(union))
for t in only_bc:
    off0 = m.vm_to_off(t)
    if off0 is None or off0 + 4 > len(data):
        asm_lines.append(f"## target {hex(t)}  [UNMAPPED]")
        continue
    w0 = struct.unpack_from("<I", data, off0)[0]
    head_mark = "  [PAC-HEAD]" if w0 in (0xD503233F, 0xD503237F) else ""
    asm_lines.append(f"## target {hex(t)}{head_mark}")
    asm_lines += window(t, 48)

# ---- full-scan unique target census (all idx 0..0xC00) ----
all_uniq = sorted(set(resolved.values()))
L.append(f"[5] full-scan unique auth targets idx 0..0xC00: {len(all_uniq)}")
def _is_head(t: int) -> bool:
    o = m.vm_to_off(t)
    if o is None or o + 4 > len(data):
        return False
    return struct.unpack_from("<I", data, o)[0] in (0xD503233F, 0xD503237F)


head_targets = [t for t in all_uniq if _is_head(t)]
L.append(f"[5] of which PAC function heads: {len(head_targets)}")
for t in head_targets:
    # which idx ranges hit it
    hits = sorted(i for i, v in resolved.items() if v == t)
    L.append(f"      HEAD {hex(t)}  idx {hex(hits[0])}..{hex(hits[-1])} ({len(hits)})")

# ---- bl census over all dumped windows: find crypto callees ----
bl_names: dict[str, int] = {}
for ln in asm_lines:
    if "; -> " in ln and ": bl " in ln:
        nm = ln.split("; -> ")[-1].strip()
        bl_names[nm] = bl_names.get(nm, 0) + 1
L.append("[6] bl census across D/E/B/C targets:")
for k, v in sorted(bl_names.items(), key=lambda kv: -kv[1]):
    L.append(f"    {v:3d}  {k}")

out_asm = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\mbdz_slots.asm")
out_asm.write_text("\n".join(asm_lines), encoding="utf-8", errors="replace")
L.append(f"[7] wrote {len(asm_lines)} lines -> {out_asm.name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate76-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
