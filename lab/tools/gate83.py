"""gate83 -- xref the crypto imports to call sites. Question: does the
ingest/session path call SecKeyCreateWithData(serverKP) (=> verify key is
DERIVED FROM THE INGESTED serverKP => swapKP = THE attack), and where is
SecKeyVerifySignature / ccec_verify[_composite] called from?

Method: resolve import stub VAs via fixups.imports(), scan __TEXT for bl
to those stubs, report enclosing fns.

Evidence: lab/logs/gate83-out.txt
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

WANT = [
    "_SecKeyCreateWithData", "_SecKeyVerifySignature", "_SecKeyCreateSignature",
    "_SecKeyCopyExternalRepresentation", "_SecKeyCopyPublicKey",
    "_SecKeyCopySystemKey", "_SecKeyCreateRandomKey", "_SecKeyRawSign",
    "_ccec_verify", "_ccec_verify_composite", "_ccec_import_pub",
    "_ccec_compressed_x962_import_pub", "_ccrsa_verify_pkcs1v15_allowshortsigs",
    "_ccdigest", "_ccdigest_update", "_memcmp",
]

imports = fixups.got_binds()  # GOT-slot VA -> name
fixups_got = dict(imports)

# invert: for each wanted name, the GOT slot VA(s)
want_got: dict[int, str] = {}
for va, nm in fixups_got.items():
    if nm in WANT:
        want_got[va] = nm

L.append(f"[0] got slots for wanted imports: {len(want_got)}/{len(WANT)}")
for va, nm in sorted(want_got.items()):
    L.append(f"      {hex(va)} {nm}")
missing = [w for w in WANT if w not in want_got.values()]
if missing:
    L.append(f"      MISSING: {missing}")

TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]


def enclosing_fn(va: int) -> int:
    for a in range(va, max(TSTART, va - 0x8000), -4):
        o = m.vm_to_off(a)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if w in (0xD503233F, 0xD503237F):
            return a
    return va


# scan __TEXT for bl; resolve each target through the dyld stub pattern
# (adrp x17/add x17/ldr x16,[x17,#got]/braa x16,x17) -> GOT VA -> name
def stub_got(tva: int) -> int | None:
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
                    if "#0x" in ins.op_str:
                        imm = int(ins.op_str.split("#")[1].split("]")[0], 16)
                        return regs[base] + imm
                    return regs[base]  # ldr x16, [x17] -- add already settled addr
        return None
    except Exception:  # noqa: BLE001
        return None


hits: dict[str, list[int]] = {n: [] for n in WANT}
va = TSTART
end = TEND
while va < end:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    # BL  100101 imm26
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        tgt = va + imm * 4
        got = stub_got(tgt)
        nm = want_got.get(got) if got is not None else None
        if nm:
            hits[nm].append(va)
    va += 4

for nm, sites in hits.items():
    L.append(f"[1] {nm}: {len(sites)} bl sites")
    for s in sites[:40]:
        L.append(f"      {hex(s)}  encfn={hex(enclosing_fn(s))}")
    if len(sites) > 40:
        L.append(f"      ... +{len(sites) - 40} more")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate83-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:300])
