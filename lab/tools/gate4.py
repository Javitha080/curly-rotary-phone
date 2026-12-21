"""Gate decode round 4 — RAW windows (no print filtering) + caller scans.

raw windows:
  A 0x100324988..0x100324a18  lockcrypto_verify args (unfiltered)
  B 0x1003244a0..0x100324570  retail ATC path -> SecCertificateCopyKey branch
  C 0x1003242e0..0x1003243c8  UDC / UseFactory / SkipUCRT decision
  D 0x100324660..0x100324700  lead-in to 0x1003246e8 / 0x1003246f4
  E 0x1002f1f60..0x1002f201c  _overrideEnforceValidActivationRecordValue body
  F 0x1002f1f40..0x1002f1f60  (function start of enforcement reader 1)
bl-caller scan (raw) for targets: handle_activate 0x1002fce30,
  enforcement readers 0x1002f1e84 / 0x1002f201c, override fn 0x1002f1f60
"""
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

def read_cstr(va, limit=110):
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

def raw_window(start, end, title):
    print(f"\n=== RAW {title} {start:#x}-{end:#x} ===")
    o_ = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o_:o_ + (end - start)], start):
        p_ = [x.strip() for x in ins.op_str.split(",")]
        ann = ""
        if ins.mnemonic == "adrp":
            try:
                regs[p_[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p_[0]] = None
        elif ins.mnemonic == "add" and len(p_) >= 3 and p_[0] == p_[1] and ins.op_str.split(", ")[2].startswith("#"):
            b_ = regs.get(p_[1])
            if isinstance(b_, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p_[0]] = v_
                    if 0x1003D1000 <= v_ < 0x1003D3000:
                        nm = resolve_slot(v_)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    else:
                        s = read_cstr(v_, 80)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
                except Exception:
                    regs[p_[0]] = None
            else:
                regs[p_[0]] = None
        elif ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str:
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                inner = rest[1:-1] if rest.startswith("[") else ""
                if ", #" in inner:
                    b, is_ = inner.split(", #")
                    immv = int(is_, 16) if is_.startswith("0x") else int(is_)
                else:
                    b, immv = inner.strip().rstrip("]"), 0
                bv = regs.get(b.strip())
                if isinstance(bv, int):
                    tgt = bv + immv
                    if 0x1003D1000 <= tgt < 0x1003D3000:
                        nm = resolve_slot(tgt)
                        if nm:
                            ann = f"  ; slot '{nm}'"
            except Exception:
                pass
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

raw_window(0x100324988, 0x100324A18, "lockcrypto_verify args")
raw_window(0x1003244A0, 0x100324570, "retail ATC path")
raw_window(0x1003242E0, 0x1003243C8, "UDC/UseFactory/SkipUCRT decision")
raw_window(0x100324660, 0x100324700, "lead-in to 0x1003246e8/0x1003246f4")
raw_window(0x1002F1F60, 0x1002F201C, "_overrideEnforceValidActivationRecordValue")

# bl caller scan
TARGETS = {0x1002FCE30: "handle_activate", 0x1002F1E84: "enforce_reader_1",
           0x1002F201C: "enforce_reader_2", 0x1002F1F60: "override_enforce_value"}
text_file = m.vm_to_off(0x100000000)
chunk = data[text_file:text_file + 0x400000]
print("\n=== BL caller scan ===")
for i in range(0, len(chunk) - 4, 4):
    w = struct.unpack_from("<I", chunk, i)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm26 = w & 0x3FFFFFF
        if imm26 & 0x2000000:
            imm26 -= 0x4000000
        pc = 0x100000000 + i
        t = pc + (imm26 << 2)
        if t in TARGETS:
            print(f"  {pc:#x}  bl {t:#x}  ({TARGETS[t]})")
