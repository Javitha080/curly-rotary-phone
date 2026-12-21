"""gate82 -- resolve _xtiKg (ingest/latch) dispatch slot, dump its target.

xtiKg S-box: g(b) = (b ^ t2[t1[b] ^ 0xcc]) & 0xff
  t1 = 0x1003a3a80, t2 = 0x1003a3b80, base = 0x78d
constancy over all 256 low-byte inputs -> slot = 0x1003e3fb0 + (0x78d+c)*8
fixups.slot() -> target VA.  Dump target head + str-to-session census.

Evidence: lab/disasm/ingest_target.asm + lab/logs/gate82-out.txt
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


def rd(va: int, n: int) -> bytes:
    o = m.vm_to_off(va)
    return data[o:o + n]


def constancy(t1: int, t2: int, eor: int) -> set[int]:
    a = rd(t1, 256)
    b = rd(t2, 256)
    return {(x ^ b[a[x] ^ eor]) & 0xFF for x in range(256)}


def slot_for(base: int, c: int) -> int:
    return TABLE + (base + c) * 8


# xtiKg
cs = constancy(0x1003A3A80, 0x1003A3B80, 0xCC)
L.append(f"[1] xtiKg constancy set = {sorted(cs)}")
for c in sorted(cs):
    sv = slot_for(0x78D, c)
    tgt = fixups.slot(sv)
    L.append(f"      c={c} slot={hex(sv)} -> {tgt}")

# trampoline sanity (known: {164} -> 0x1001ef8b8)
cs2 = constancy(0x1003A3880, 0x1003A3980, 0x11)
L.append(f"[2] trampoline constancy set = {sorted(cs2)}")
for c in sorted(cs2):
    sv = slot_for(0x70B, c)
    tgt = fixups.slot(sv)
    L.append(f"      c={c} slot={hex(sv)} -> {tgt}")

# dump each unique xtiKg target
TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART = TEXT["vmaddr"]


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


asm: list[str] = ["# xtiKg dispatch targets"]
targets: list[int] = []
for c in sorted(cs):
    t = fixups.slot(slot_for(0x78D, c))
    if isinstance(t, tuple):
        t = t[1] if len(t) > 1 else None
    if isinstance(t, int) and t not in targets:
        targets.append(t)
L.append(f"[3] unique xtiKg targets: {[hex(t) for t in targets]}")

for t in targets:
    w = disasm_window(t, 400, f"xtiKg target {hex(t)}")
    asm += w
    # session-field writes: str/stp to [xN, #imm] where xN not sp
    writes = [r for r in w if (": str" in r or ": stp" in r)
              and "[" in r and "[sp" not in r]
    bls = [r.split("; ->")[-1].strip() for r in w if ": bl " in r]
    L.append(f"[4] target {hex(t)}: {len(w)} rows, non-sp stores={len(writes)}")
    for r in writes[:40]:
        L.append("    W " + r)
    from collections import Counter
    L.append(f"    bls: {dict(Counter(bls))}")

out1 = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\ingest_target.asm")
out1.write_text("\n".join(asm), encoding="utf-8", errors="replace")
L.append(f"[5] wrote {len(asm)} rows -> {out1.name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate82-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:400])
