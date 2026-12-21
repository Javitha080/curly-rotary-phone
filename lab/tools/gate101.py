"""gate101 -- (a) ingest continuation 0x1001efcc4..0x1001efe74 (STR targets),
(b) -42928 producer window, (c) -42901 producer window,
(d) str-to-#0x58 census in FSM + ingest-twin regions, (e) decomp listing.

(a) full dump: which session/struct fields the handshake ingest writes
(b) window 0x10027ffe0..0x100280090 around movn -42928 @0x100280048
(c) window 0x10026c9a0..0x10026ca40 around movn -42901 @0x10026c9e4
(d) all `str/stp ..., [#0x58]` (imm8==0x58) in 0x1001ef8b8..0x1001f0600,
    0x100341000..0x100342200, 0x10034a1d0..0x10034a900 -> writer sites
(e) list lab/decomp/*.c matching 10034a1d0|1002edfc0|1002ee660|100280048

Evidence: lab/disasm/gate101.asm + lab/logs/gate101-out.txt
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


asm: list[str] = []
asm += ["# ingest continuation 0x1001efcc4"] + win(0x1001EFCC4, 110)
asm += ["", "# -42928 producer 0x100280048 ctx"] + win(0x100280000, 40)
asm += ["", "# -42901 producer 0x10026c9e4 ctx"] + win(0x10026C9A0, 28)

# (d) str/stp with imm8 == 0x58
L.append("[d] stores to #0x58:")
REGIONS = ((0x1001EF8B8, 0x1001F0600, "fsm+ingest"),
           (0x100341000, 0x100342200, "ingest-twin"),
           (0x10034A1D0, 0x10034A900, "verify-upper"),
           (0x100346000, 0x10034B000, "crypto-all"))
for lo, hi, tag in REGIONS:
    va = lo
    hits = 0
    while va < hi:
        o = m.vm_to_off(va)
        if o is None:
            va += 4
            continue
        w = struct.unpack_from("<I", data, o)[0]
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins and ins.mnemonic in ("str", "stp", "stur", "sturh", "strb", "strh") \
                and "#0x58]" in ins.op_str.replace(" ", ""):
            L.append(f"  {tag} {hex(va)}: {ins.mnemonic} {ins.op_str}")
            hits += 1
        va += 4
    L.append(f"  {tag}: {hits} stores to #0x58")

# (e) decomp listing
L.append("[e] decomp files:")
d = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\decomp")
if d.is_dir():
    for f in sorted(d.glob("*.c")):
        if any(t in f.name for t in
               ("10034a1d0", "1002edfc0", "1002ee660", "100280048",
                "10026c9", "1002eda4c", "1002ed908", "100346d5c",
                "1003469c4", "100342e34", "10034710c")):
            L.append(f"  {f.name}")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\gate101.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate101-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines /", len(asm), "asm rows")
for ln in L:
    print(ln[:300])
