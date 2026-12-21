"""Debug: why string xrefs come back empty on 27.3 logd."""
import sys

sys.path.insert(0, "lab/tools")
from macho_tool import MachO  # noqa: E402
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM  # noqa: E402
from capstone.arm64 import ARM64_OP_REG, ARM64_OP_IMM  # noqa: E402

path = sys.argv[1]
lo = int(sys.argv[2], 0)
hi = int(sys.argv[3], 0)

m = MachO(path)
print("segments:")
for s in m.segments:
    print(f"  {s['name']:<16} vmaddr={s['vmaddr']:#x} vmsize={s['vmsize']:#x} fileoff={s['fileoff']:#x} filesize={s['filesize']:#x}")
print("sections in code segs:")
for s in m.sections:
    if s["seg"] in ("__TEXT", "__TEXT_EXEC"):
        print(f"  {s['seg']:<12},{s['name']:<20} addr={s['addr']:#x} size={s['size']:#x} off={s['offset']:#x}")

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.detail = True
md.skipdata = True

adrp_total = 0
pair_total = 0
in_range = []
page_hits = set()
for s in m.sections:
    if s["seg"] not in ("__TEXT", "__TEXT_EXEC") or not s["size"]:
        continue
    code = m.data[s["offset"]:s["offset"] + s["size"]]
    try:
        insns = list(md.disasm(code, s["addr"]))
    except Exception as exc:  # noqa: BLE001
        print(f"  disasm fail {s['seg']},{s['name']}: {exc}")
        continue
    pages = {}
    for insn in insns:
        if insn.id == 0:
            continue
        ops = insn.operands
        if insn.mnemonic == "adrp" and len(ops) == 2 and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_IMM:
            adrp_total += 1
            pages[insn.reg_name(ops[0].reg)] = ops[1].imm
            if lo <= ops[1].imm < hi:
                page_hits.add((ops[1].imm, insn.address))
        elif insn.mnemonic == "add" and len(ops) == 3 and ops[0].type == ARM64_OP_REG and ops[1].type == ARM64_OP_REG and ops[2].type == ARM64_OP_IMM:
            base = insn.reg_name(ops[1].reg)
            if base in pages:
                pair_total += 1
                tgt = pages[base] + ops[2].imm
                if lo <= tgt < hi:
                    in_range.append((insn.address, tgt, s["seg"] + "," + s["name"]))
        elif insn.mnemonic in ("adr",) and len(ops) == 2 and ops[1].type == ARM64_OP_IMM:
            if lo <= ops[1].imm < hi:
                in_range.append((insn.address, ops[1].imm, s["seg"] + "," + s["name"]))

print(f"adrp instructions: {adrp_total}, adrp+add pairs: {pair_total}")
print(f"adrp pages inside [{lo:#x},{hi:#x}): {len(page_hits)}")
for p, a in sorted(page_hits)[:20]:
    print(f"   page {p:#x} from {a:#x}")
print(f"add/adr targets inside range: {len(in_range)}")
for a, t, sec in in_range[:40]:
    print(f"   {a:#x} -> {t:#x} ({sec})")
