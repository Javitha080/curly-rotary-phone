"""gate12 — who calls _verify_activation_record_certificates@0x100324014,
and who else reads the UseFactoryCertificates slot (0x1003d16a0)?

Live contradiction: record_craft2 case 1 sent
  UseFactoryCertificates=False, UseQACertificates=False, no AccountTokenCertificate
and expected line 0xde ("Failed to retrieve account token certificate"),
but got the root-path sig-fail => the Options dict the function received
was NOT (only) ours, OR another reader forces factory mode.

Q1 every BL whose target == 0x100324014, with -0x60..+0x40 context
Q2 every adrp/add pair computing the slot VAs of
     UseFactoryCertificates 0x1003d16a0
     UseQACertificates      0x1003d1698
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

TARGET = 0x100324014
SLOTS = {"UseFactoryCertificates": 0x1003D16A0, "UseQACertificates": 0x1003D1698}

def off_to_vm(off):
    for s in m.segments:
        fo, fs, va = s.get("fileoff"), s.get("filesize"), s.get("vmaddr")
        if fo is None or fs is None or va is None:
            continue
        if fo <= off < fo + fs:
            return va + (off - fo)
    return None

def read_cstr(va, limit=120):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def qword(va):
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:
        return 0

def dec(v):
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | 0x100000000

def resolve_slot(va):
    pv = dec(qword(va))
    if not pv:
        return None
    best = None
    for i in range(4):
        s = read_cstr(dec(qword(pv + i * 8)) or 0, 90)
        if s and len(s) >= 2 and (best is None or len(s) > len(best)):
            best = s
    return best

# executable segment range
text = None
for s in m.segments:
    if s.get("vmaddr") == 0x100000000 or (s.get("vmaddr") or 0) >= 0x100000000:
        if s.get("filesize"):
            text = s
            break
t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
blob = data[t_fo:t_fo + t_sz]

print("## Q1 BL callers of _verify_activation_record_certificates")
callers = []
for off in range(0, len(blob) - 4, 4):
    w = struct.unpack_from("<I", blob, off)[0]
    if (w & 0xFC000000) == 0x94000000:  # BL
        imm26 = w & 0x3FFFFFF
        if imm26 & (1 << 25):
            imm26 -= (1 << 26)
        tgt = t_va + off + (imm26 << 2)
        if tgt == TARGET:
            callers.append(t_va + off)
for c in callers:
    print(f"  caller {c:#x}")

def window(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + (end - start)], start):
        p = [x.strip() for x in ins.op_str.split(",")]
        ann = ""
        if ins.mnemonic == "adrp":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "adr":
            try:
                regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            b = regs.get(p[1])
            if isinstance(b, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = b + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    if 0x1003D1000 <= v < 0x1003D4000:
                        nm = resolve_slot(v)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    else:
                        s = read_cstr(v, 80)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str:
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                inner = rest[1:-1] if rest.startswith("[") else ""
                if ", #" in inner:
                    b, i2 = inner.split(", #")
                    imm = int(i2, 16) if i2.startswith("0x") else int(i2)
                else:
                    b, imm = inner.strip().rstrip("]"), 0
                bv = regs.get(b.strip())
                if isinstance(bv, int):
                    tgt = bv + imm
                    if 0x1003D1000 <= tgt < 0x1003D4000:
                        nm = resolve_slot(tgt)
                        if nm:
                            ann = f"  ; slot '{nm}'"
            except Exception:
                pass
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            try:
                n = m.stub_name(int(ins.op_str.lstrip("#"), 16))
                if isinstance(n, str):
                    ann = f"  ; {n}"
            except Exception:
                pass
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

for c in callers:
    window(max(c - 0x70, t_va), c + 0x30, f"call-site context for {c:#x}")

print("\n## Q2 slot readers (UseFactoryCertificates 0x1003d16a0 / UseQACertificates 0x1003d1698)")
for name, sv in SLOTS.items():
    page, imm12 = sv & ~0xFFF, sv & 0xFFF
    print(f"  -- {name} ({sv:#x})")
    for off in range(0, len(blob) - 4, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        if (w & 0x9F000000) == 0x90000000:  # ADRP
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= (1 << 21)
            ppage = (t_va + off) & ~0xFFF
            tgt_page = ppage + (imm << 12)
            if tgt_page == page:
                # look for add rd, rd, #imm12 within next 4 insns
                for k in range(1, 5):
                    o2 = off + 4 * k
                    if o2 + 4 > len(blob):
                        break
                    w2 = struct.unpack_from("<I", blob, o2)[0]
                    if (w2 & 0xFFC00000) == 0x91000000:
                        i12 = (w2 >> 10) & 0xFFF
                        rn, rd = (w2 >> 5) & 31, w2 & 31
                        adrp_rd = w & 31
                        if rn == adrp_rd and i12 == imm12:
                            print(f"    ref {t_va + off:#x} (adrp) + {t_va + o2:#x} (add)")
                            break
                    break
