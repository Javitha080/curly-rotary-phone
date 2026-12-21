"""Debug: find every adrp in __text targeting the pages of
'Invalid Randomness' (0x1003bd000) and 'Invalid activation nonce'
(0x1003c0000), plus the account-token-signature error string page.
Also: locate 'Failed to verify account token signature.' first.
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def off_to_vm(o):
    for s in m.segments:
        if s["fileoff"] <= o < s["fileoff"] + s["filesize"]:
            return s["vmaddr"] + (o - s["fileoff"])
    return None

# 1. locate the signature-error string
nd = b"Failed to verify account token signature"
i = data.find(nd)
va = off_to_vm(i) if i >= 0 else None
print(f"sig-error string file@{i and hex(i)} vm={va and hex(va)}")
pages = set()
if va:
    pages.add(va & ~0xFFF)
    # full cstring
    end = data.find(b"\x00", i)
    print(f"  text={data[i:end]!r}")

# other two
for nd2 in (b"Invalid Randomness (actual", b"Invalid activation nonce"):
    j = data.find(nd2)
    v2 = off_to_vm(j)
    print(f"{nd2!r} vm={v2 and hex(v2)}")
    if v2:
        pages.add(v2 & ~0xFFF)

print("target pages:", [hex(p) for p in sorted(pages)])

# 2. scan __text for adrp to those pages (parse adrp imm BOTH hex and decimal)
text = [s for s in m.sections if s["name"] == "__text"][0]
o = m.vm_to_off(text["addr"])
insns = list(md.disasm(data[o:o + text["size"]], text["addr"]))
print(f"__text: {len(insns)} insns")

def adrp_target(ins):
    # capstone may print '#0x...' or decimal
    op = ins.op_str.split(", ")[1].strip()
    if op.startswith("#"):
        op = op[1:]
    try:
        return int(op, 16) if op.startswith("0x") else int(op)
    except Exception:
        return None

hits = []
for idx, ins in enumerate(insns):
    if ins.mnemonic == "adrp":
        t = adrp_target(ins)
        if t in pages:
            hits.append((idx, ins.address, t))
print(f"adrp hits: {len(hits)}")
for idx, addr, t in hits:
    print(f"  {addr:#x} adrp -> {t:#x}")
    for k in range(idx, min(idx + 4, len(insns))):
        print(f"    {insns[k].address:#x}  {insns[k].mnemonic}\t{insns[k].op_str}")

# 3. sanity: how does capstone print adrp? sample
for ins in insns[:400]:
    if ins.mnemonic == "adrp":
        print("sample adrp op_str:", repr(ins.op_str))
        break
