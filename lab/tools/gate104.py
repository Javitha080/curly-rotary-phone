"""gate104 -- (a) FULL table reverse lookup idx 0..0x8000 grouped by region,
(b) pacibsp/paciasp map 0x1001f0000..0x1002b0000 (blob structure),
(c) bl census 0x1001f0000..0x1002b0000 (any bl exit),
(d) bl callers of 0x1002e8e7c / 0x1002e8f18 (SecKeyVerifySignature site).

(a) for each non-zero slot: decode target via fixups.slot; bucket by
    region: dispatcher-known / mega-blob 1f-2b / ucrt+sec 2e-30 /
    crypto 34-35 / other -> print "other" + ucrt/sec + crypto fully
(c) print distinct bl targets with stub names (skip stack_chk)

Evidence: lab/logs/gate104-out.txt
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
TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]

DISP = lambda t: (  # noqa: E731
    0x1001A7E88 <= t < 0x1001A9000 or 0x1001EF500 <= t < 0x1001F0B00
    or 0x1002868AC <= t < 0x100289000 or 0x1002D3F00 <= t < 0x1002D4500
    or 0x1002AA700 <= t < 0x1002AAB00)


def bucket(t: int) -> str:
    if DISP(t):
        return "disp-known"
    if 0x1001F0000 <= t < 0x1002B0000:
        return "blob-1f-2b"
    if 0x1002B0000 <= t < 0x100300000:
        return "mid-2b-30"
    if 0x100300000 <= t < 0x100340000:
        return "svc-30-34"
    if 0x100340000 <= t < 0x100350000:
        return "crypto-34"
    if 0x1001A0000 <= t < 0x1001F0000:
        return "pre-1a-1f"
    if 0x100000000 <= t < 0x1001A0000:
        return "low-00-1a"
    return "other"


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


def slot_target(sv: int) -> int | None:
    o = m.vm_to_off(sv)
    if o is None:
        return None
    q = struct.unpack_from("<Q", data, o)[0]
    if q == 0:
        return None
    r = fixups.slot(sv)
    if isinstance(r, tuple) and len(r) >= 2 and isinstance(r[1], int):
        return r[1]
    if isinstance(r, int):
        return r
    return None


# (a) full table reverse
L.append("[a] table reverse idx 0..0x8000 by bucket:")
buckets: dict[str, list[tuple[int, int, int]]] = {}
for idx in range(0, 0x8000):
    sv = TABLE + idx * 8
    t = slot_target(sv)
    if t is None:
        continue
    o = m.vm_to_off(sv)
    q = struct.unpack_from("<Q", data, o)[0]
    div = (q >> 32) & 0xFFFF
    buckets.setdefault(bucket(t), []).append((idx, div, t))
for b in sorted(buckets):
    items = buckets[b]
    L.append(f"  {b}: {len(items)} slots")
    if b in ("crypto-34", "mid-2b-30", "svc-30-34", "other"):
        for idx, div, t in items:
            L.append(f"      idx={hex(idx)} div={hex(div)} -> {hex(t)} "
                     f"{stub_got(t) or ''}")
    elif b == "blob-1f-2b":
        # unique targets only
        seen: dict[int, int] = {}
        for idx, div, t in items:
            seen.setdefault(t, div)
        for t in sorted(seen):
            L.append(f"      {hex(t)} div={hex(seen[t])} "
                     f"({sum(1 for x in items if x[2]==t)} slots)")
    elif b == "pre-1a-1f":
        seen2: dict[int, int] = {}
        for idx, div, t in items:
            seen2.setdefault(t, div)
        L.append(f"      unique targets: {len(seen2)}")
        for t in sorted(seen2)[:40]:
            L.append(f"      {hex(t)} div={hex(seen2[t])}")

# (b) entries 0x1001f0000..0x1002b0000
L.append("[b] pacibsp/paciasp entries 0x1001f0000..0x1002b0000:")
va = 0x1001F0000
entries = []
while va < 0x1002B0000:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    if w in (0xD503233F, 0xD503237F):
        entries.append(va)
    va += 4
L.append(f"  {len(entries)} entries:")
prev = 0x1001F0000
for e in entries:
    L.append(f"    {hex(e)} (span from prev: {hex(e-prev)})")
    prev = e

# (c) bl census in blob range
L.append("[c] bl census 0x1001f0000..0x1002b0000:")
va = 0x1001F0000
bls: dict[int, list[int]] = {}
nbl = 0
while va < 0x1002B0000:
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
        bls.setdefault(t, []).append(va)
        nbl += 1
    va += 4
L.append(f"  {nbl} bls, {len(bls)} distinct targets")
for t in sorted(bls):
    nm = stub_got(t)
    L.append(f"    -> {hex(t)} {nm or ''} ({len(bls[t])} sites, "
             f"first {hex(bls[t][0])})")

# (d) callers of SecKeyVerifySignature site
L.append("[d] bl callers of 0x1002e8e7c / 0x1002e8f18:")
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
        if t in (0x1002E8E7C, 0x1002E8F18):
            L.append(f"    {hex(t)} <- {hex(va)}")
    va += 4

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate104-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:240])
