"""Decode _verify_activation_record (0x100325068): find return-value construction
(mov/cset w0 before ret) and the factory-vs-normal decision (return 2).
Report: function extent, all cset/w0 writes, slot refs, calls."""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:
        return 0

def dec(v):
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=120):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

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

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

START = 0x100325068
# scan a fixed range; report all rets (main return is typically the last)
o = m.vm_to_off(START)
end = START + 0x4000
rets = []
for off in range(0, 0x4000, 4):
    w = struct.unpack_from("<I", data, o + off)[0]
    if w == 0xD65F03C5:
        rets.append(START + off)
    if w == 0xD503245F or w == 0xD503241F:  # paciasp/pacibsp
        if off > 0:
            end = START + off
            break
print(f"verify_activation_record: {START:#x}..{end:#x} (ret@ {[hex(r) for r in rets[:8]]}{'...' if len(rets)>8 else ''})")

# collect: writes to w0/x0 (return values), cset, comparisons, slot refs, calls
regs = {}
insns = list(md.disasm(data[o:o + (end - START)], START))
for i, ins in enumerate(insns):
    p = [x.strip() for x in ins.op_str.split(",")]
    ann = ""
    if ins.mnemonic == "adrp":
        try:
            regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
        except Exception:
            regs[p[0]] = None
    elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
        b_ = regs.get(p[1])
        if isinstance(b_, int):
            try:
                imm_s = ins.op_str.split(", ")[2][1:]
                v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                regs[p[0]] = v_
                if 0x1003D1000 <= v_ < 0x1003D2000:
                    nm = resolve_slot(v_)
                    if nm:
                        ann = f"  ; slot '{nm}'"
            except Exception:
                regs[p[0]] = None
        else:
            regs[p[0]] = None

    report = False
    if ins.mnemonic in ("cset", "csinc", "csel") and p and p[0] in ("w0", "x0"):
        report = True
    if ins.mnemonic in ("mov", "movz") and p and p[0] in ("w0", "x0") and len(p) == 2 and p[1].startswith("#"):
        report = True
    if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
        nm = stub(int(ins.op_str.lstrip("#"), 16))
        if nm:
            ann = f"  ; {nm}"
            if not nm.startswith("_objc_retain") and not nm.startswith("_objc_release") and "retainAutoreleased" not in nm:
                report = True
    if ins.mnemonic in ("cmp", "cbz", "cbnz", "tbz", "tbnz") and ("w0" in p or "x0" in p or "w2" in p or "w1" in p):
        report = True
    if ann and "slot" in ann:
        report = True
    if ins.mnemonic == "ret":
        report = True

    if report:
        # include 2-insn context for cset: print previous cmp
        if ins.mnemonic == "cset" and i > 0:
            prev = insns[i - 1]
            print(f"  {prev.address:#x}  {prev.mnemonic}\t{prev.op_str}   ; (prev)")
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")
