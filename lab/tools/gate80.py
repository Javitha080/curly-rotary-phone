"""gate80 -- the real signature check + the handshake-ingest latch.

(a) dump 0x1001a7e88 (site-C callee: receives ctx-struct x0, data x1,
    dlen x2, sig x3, slen x4 preserved from _mbdz5ztWyQD entry) -- find the
    actual crypto call (SecKeyVerifySignature / ccec_verify / hmac / memcmp).
(b) dump 0x1003413b8 (handleSessionResponse's ingest fn -- twin of
    _mbdz5ztWyQD) -- find which session fields it WRITES (the latch).

Evidence: lab/disasm/sitec_callee.asm, lab/disasm/ingest_fn.asm,
          lab/logs/gate80-out.txt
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


def cstr(va: int, n: int = 140) -> str:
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
                base = ins.op_str.split("[")[1].split(",")[0].strip()
                if base in regs and "#0x" in ins.op_str:
                    imm = int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(regs[base] + imm)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


def disasm_window(start: int, n: int, tag: str) -> list[str]:
    rows = [f"## {tag} @ {hex(start)}"]
    adrp: dict[str, int] = {}
    va = start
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
        elif ins.mnemonic in ("b", "b.eq", "b.ne", "b.gt", "b.lt", "b.hs", "b.lo",
                              "b.le", "b.ge", "cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}")
        va += 4
    return rows


def bl_census(rows: list[str]) -> None:
    seen: dict[str, int] = {}
    for r in rows:
        if ": bl " in r and "; ->" in r:
            tgt = r.split("; ->")[-1].strip()
            seen[tgt] = seen.get(tgt, 0) + 1
    L.append("  bl census:")
    for k, v in sorted(seen.items(), key=lambda kv: -kv[1]):
        L.append(f"    {v:3d}  {k}")


# ---- (a) site-C callee ----
sitec = disasm_window(0x1001A7E88, 600, "site-C callee (data+sig passthrough)")
L.append(f"[A] site-C callee 0x1001a7e88: {len(sitec)} rows")
bl_census(sitec)
# highlight rows that touch x1/x3 (data/sig) or call crypto-ish names
L.append("  rows touching x1/x2/x3/x4 or crypto-ish bl:")
for r in sitec:
    low = r.lower()
    if (": bl " in r and any(k in low for k in
        ("seckey", "ccecc", "ccrsa", "cchmac", "ccsha", "memcmp", "ccdigest",
         "0x10034", "0x10033"))) or \
       (any(t in r for t in (" x1", "x1,", "[x1", " x3", "x3,", "[x3"))):
        L.append("    " + r)

# ---- (b) ingest fn ----
ing = disasm_window(0x1003413B8, 600, "handshake ingest fn (handleSessionResponse)")
L.append(f"[B] ingest fn 0x1003413b8: {len(ing)} rows")
bl_census(ing)
L.append("  rows with str/stp to [x19/x20/x21/x22...] or crypto-ish bl:")
for r in ing:
    low = r.lower()
    if (": bl " in r and any(k in low for k in
        ("seckey", "ccecc", "ccrsa", "cchmac", "ccsha", "memcmp", "ccdigest"))) or \
       ((": str" in r or ": stp" in r) and "[" in r and not "[sp" in r):
        L.append("    " + r)

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\sitec_callee.asm")
out1.write_text("\n".join(sitec), encoding="utf-8", errors="replace")
out2 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\ingest_fn.asm")
out2.write_text("\n".join(ing), encoding="utf-8", errors="replace")
L.append(f"[C] wrote {len(sitec)} rows -> {out1.name}, {len(ing)} rows -> {out2.name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate80-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:400])
