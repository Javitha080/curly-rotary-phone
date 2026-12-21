"""Raw-word xref scan: find all adrp->0x1003d1000 page refs followed by
add #0x460 (SkipCertificateValidation) or ldr [reg,#0x460].
Sanity: also scan add #0x6a0 (UseFactoryCertificates) and add #0x6b8 (SkipActivationRandomnessCheck).
Plus window 0x1002fd3e0..0x1002fd420 (call B compare)."""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data

# raw scan of __TEXT (file offset of 0x100000000 .. +0x400000)
text_file = m.vm_to_off(0x100000000)
chunk = data[text_file:text_file + 0x400000]

TARGETS = {0x460: "SkipCertificateValidation", 0x6a0: "UseFactoryCertificates", 0x6b8: "SkipActivationRandomnessCheck", 0x6a8: "UseEnhancedValidation"}
PAGE = 0x1003d1000

# collect adrp instructions: word layout: op(1)=1 immlo(2) 10000 immhi(19) Rd(5)
adrps = []  # (file_off, reg, page)
for i in range(0, len(chunk) - 4, 4):
    w = struct.unpack_from("<I", chunk, i)[0]
    if (w & 0x9F000000) == 0x90000000:  # adrp
        rd = w & 0x1F
        immhi = (w >> 5) & 0x7FFFF
        immlo = (w >> 29) & 0x3
        imm = (immhi << 2) | immlo
        if imm & 0x100000:
            imm -= 0x200000
        pc = 0x100000000 + i
        page = (pc & ~0xFFF) + (imm << 12)
        if page == PAGE:
            adrps.append((i, rd))

print(f"adrp->0x1003d1000 count: {len(adrps)}")

# for each, look at following 6 instructions for add same-reg #imm or ldr [reg,#imm]
def is_add_imm(w, rn, rd):
    # add xD, xN, #imm12 (64-bit, shift 0): 1001000100 imm12 Rn Rd
    if (w & 0xFFC00000) != 0x91000000:
        return None
    if (w & 0x1F) != rd:
        return None
    rn_f = (w >> 5) & 0x1F
    if rn_f != rn:
        return None
    return (w >> 10) & 0xFFF

def is_ldr_imm(w, rt):
    # ldr xT, [xN, #imm] unsigned offset 64-bit: 1111100101 imm12 Rn Rt
    if (w & 0xFFC00000) != 0xF9400000:
        return None
    if (w & 0x1F) != rt:
        return None
    rn = (w >> 5) & 0x1F
    imm = ((w >> 10) & 0xFFF) * 8
    return rn, imm

hits = {k: [] for k in TARGETS}
for off, rd in adrps:
    for j in range(1, 7):
        o2 = off + j * 4
        if o2 + 4 > len(chunk):
            break
        w = struct.unpack_from("<I", chunk, o2)[0]
        a = is_add_imm(w, rd, rd)
        if a is not None and a in TARGETS:
            pc = 0x100000000 + o2
            hits[a].append(pc)
        l = is_ldr_imm(w, None) if False else None
        # ldr form: ldr xT, [rd, #imm]
        if (w & 0xFFC00000) == 0xF9400000 and ((w >> 5) & 0x1F) == rd:
            imm = ((w >> 10) & 0xFFF) * 8
            if imm in TARGETS:
                hits[imm].append(0x100000000 + o2)

for k, name in TARGETS.items():
    print(f"\n{name} (slot off {k:#x}): {len(hits[k])} refs")
    for pc in hits[k][:40]:
        print(f"  {pc:#x}")

# window: call B compare
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None
print("\n=== window 0x1002fd3e0..0x1002fd420 (call B compare) ===")
o = m.vm_to_off(0x1002fd3e0)
for ins in md.disasm(data[o:o + 0x40], 0x1002fd3e0):
    ann = ""
    if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"
    print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

# and call A ==2 branch window 0x1002fd45c..0x1002fd4a8
print("\n=== window 0x1002fd45c..0x1002fd4a8 (call A ==2 / w27=1) ===")
o = m.vm_to_off(0x1002fd45c)
for ins in md.disasm(data[o:o + 0x4c], 0x1002fd45c):
    ann = ""
    if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"
    print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")
