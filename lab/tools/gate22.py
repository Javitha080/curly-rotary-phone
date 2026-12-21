"""gate22 — (1) syslog timeline: attribute each SecKeyVerifySignature to a phase
   (2) factory branch 0x1003243c4-0x1003244b0 key selection
   (3) all UseCommittedUIK (w23) test sites in 0x100324014-0x100325068
   (4) error lines at 0x100324834 (ATC missing), 0x100324be8, 0x100324c48
   (5) strings containing 'UIK' / 'Committed'
"""
import json, pathlib, re, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BASE = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch")
SYSLOG = BASE / "lab" / "logs" / "ma-record-craft2.jsonl"

# ---------- (1) timeline ----------
print("## (1) syslog timeline (verify / request / handshake events)")
pat = re.compile(r"SecKeyVerifySignature|HandleActivationInfoRequest|drmHandshake|account token|AccountToken", re.I)
events = []
with SYSLOG.open("r", encoding="utf-8", errors="replace") as f:
    for line in f:
        if not pat.search(line):
            continue
        try:
            o = json.loads(line)
        except Exception:
            continue
        ts = o.get("timestamp") or o.get("eventTime") or ""
        proc = o.get("processID") or o.get("processName") or ""
        msg = (o.get("eventMessage") or "")[:200]
        # extract pid name like mad[20358]
        m = re.match(r"^([a-zA-Z_.]+)\[(\d+)\]", msg)
        src = m.group(1) if m else proc
        kind = ("VERIFY" if "SecKeyVerifySignature" in msg else
                "REQ" if "HandleActivationInfo" in msg else
                "HANDSHAKE" if "drmHandshake" in msg else "OTHER")
        events.append((ts, src, kind, msg[:160]))
print(f"  {len(events)} events")
for e in events[:80]:
    print(f"  {e[0]}  {e[1]:<10} {e[2]:<10} {e[3]}")

# ---------- binary ----------
BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def read_cstr(va, limit=140):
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
                    elif 0x1003FB000 <= v < 0x1003FC000:
                        nm = resolve_slot(v)
                        ann = f"  ; global {v:#x}" + (f" ({nm})" if nm else "")
                    else:
                        s = read_cstr(v, 80)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur", "str", "stur") and "[" in ins.op_str:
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
                    if 0x1003FB000 <= tgt < 0x1003FC000:
                        nm = resolve_slot(tgt)
                        ann = f"  ; global {tgt:#x}" + (f" ({nm})" if nm else "")
                    elif 0x1003D1000 <= tgt < 0x1003D4000:
                        nm = resolve_slot(tgt)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    pv = dec(qword(tgt))
                    if pv:
                        s = read_cstr(pv, 80)
                        if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; = {s!r}"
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

# (2) factory branch
window(0x1003243C4, 0x1003244B0, "(2) factory/QA branch key selection")

# (3) w23 test sites
print("\n## (3) UseCommittedUIK (w23) sites in verify_activation_record_certificates")
o = m.vm_to_off(0x100324014)
insns = list(md.disasm(data[o:o + (0x100325068 - 0x100324014)], 0x100324014))
for i, ins in enumerate(insns):
    if ins.mnemonic in ("tbz", "tbnz", "cbz", "cbnz") and "w23" in ins.op_str:
        # show context: what set w23 recently
        ctx = ""
        for j in range(max(0, i - 6), i):
            a = insns[j]
            if "w23" in a.op_str and a.mnemonic in ("ldr", "mov", "and", "tst"):
                ctx = f"{a.address:#x} {a.mnemonic} {a.op_str}"
        print(f"  {ins.address:#x} {ins.mnemonic} {ins.op_str}   [prev: {ctx}]")

# (4) error lines
def err_line(start, end, label):
    print(f"\n## (4) {label} {start:#x}-{end:#x}")
    o = m.vm_to_off(start)
    for ins in md.disasm(data[o:o + (end - start)], start):
        ann = ""
        if ins.mnemonic == "mov" and ins.op_str.startswith("w1, #"):
            ann = f"  ; line={ins.op_str.split('#')[1]}"
        if ins.mnemonic == "bl" and "#0x100321bf8" in ins.op_str:
            ann += "  ; _createMobileActivationError"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

err_line(0x100324834, 0x1003248A0, "ATC-missing path")
err_line(0x100324BE8, 0x100324C50, "key-null / verify-fail join")

# (5) UIK strings
print("\n## (5) strings containing UIK / Committed")
text_segs = [s for s in m.segments if s.get("filesize")]
for s in text_segs:
    fo, sz = s["fileoff"], s["filesize"]
    blob = data[fo:fo + sz]
    for mm in re.finditer(rb"[\x20-\x7e]{4,80}", blob):
        t = mm.group(0).decode()
        if "UIK" in t or "Committed" in t:
            print(f"  {s['vmaddr'] + mm.start():#x}  {t!r}")
