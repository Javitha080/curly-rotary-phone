"""gate92 -- (a) full-table reverse lookup for the verify-chain fns:
which slot+diversity targets each chain fn (=> which dispatcher enters it).
(b) dump heads/bl-census of site-C's 9 div-0x94f targets.

CHAIN: 0x100344e6c (digest caller, PAC entry), 0x10034a1d0, 0x1003469c4,
0x100346d5c, 0x100348644, 0x1003446dc, 0x10034841c (wrapper),
site-C targets: 0x1001a7f88, 0x1001a805c, 0x1001a8140, 0x1001ef894,
0x1002aa74c, 0x1002d3fb0, 0x1002aa9b4, 0x1001ef584, 0x1002d3f88

Evidence: lab/disasm/sitec_targets92.asm + lab/logs/gate92-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys
from collections import Counter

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
CHAIN = {
    0x100344E6C: "digest-caller(PAC)", 0x10034A1D0: "verify-upper",
    0x1003469C4: "verify-mid", 0x100346D5C: "verify-mid2",
    0x100348644: "hash-picker", 0x1003446DC: "digest+DER",
    0x10034841C: "wrapper", 0x1001A7E88: "siteC-entry",
    0x1001EF8B8: "verifyFSM-head",
}

# (a) reverse lookup: whole table -> chain/siteC targets
L.append("[a] table reverse lookup:")
for idx in range(0, 0x1000):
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
    if tgt in CHAIN:
        div = (q >> 32) & 0xFFFF
        L.append(f"      idx={hex(idx)} div={hex(div)} -> {hex(tgt)} "
                 f"{CHAIN[tgt]}")

# (b) dump site-C's div-0x94f targets
TARGETS = [0x1001A7F88, 0x1001A805C, 0x1001A8140, 0x1001EF894,
           0x1002AA74C, 0x1002D3FB0, 0x1002AA9B4, 0x1001EF584,
           0x1002D3F88]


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


def cstr(va: int, n: int = 140) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        s = data[o:e][:n].decode("utf-8", "replace")
        return s if all(32 <= ord(c) < 127 for c in s) else ""
    except Exception:  # noqa: BLE001
        return ""


asm: list[str] = ["# site-C div-0x94f targets"]
for t in TARGETS:
    rows = [f"## target {hex(t)}"]
    adrp: dict[str, int] = {}
    va = t
    bls: list[str] = []
    pac: list[str] = []
    for _ in range(120):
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
            nm = stub_got(tt)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(tt)}"
            bls.append(nm or hex(tt))
        elif ins.mnemonic in ("braa", "blraa", "braaz", "blraaz", "br", "blr"):
            pac.append(f"{hex(va)} {ins.mnemonic} {ins.op_str}")
            note = "  ; *** PAC ***"
        elif ins.mnemonic in ("b", "b.eq", "b.ne", "b.gt", "b.lt", "b.hs", "b.lo",
                              "b.le", "b.ge", "cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}")
        va += 4
    asm += rows
    L.append(f"[b] {hex(t)}: bls={dict(Counter(bls))} pac={pac}")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\sitec_targets92.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")
L.append(f"[c] wrote {len(asm)} rows -> {out1.name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate92-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:400])
