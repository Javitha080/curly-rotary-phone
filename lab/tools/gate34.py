"""gate34 — the V2-session crypto gate + message shape
   (1) _mbdz5ztWyQD @0x100340d54 — the function validateActivationDataSignature
       dispatch_syncs to (session, dataPtr, dataLen, sigPtr, sigLen) -> int.
       What does it verify against? (SecKeyVerifySignature / HMAC / ASN.1 parse?)
   (2) _getSessionActivationRecordFromData @0x1003213fc (plist shape required)
   (3) handle_activate UseFactoryCertificates read 0x1002fd150-0x1002fd1a0
       + not-NSNumber path 0x1002fd340-0x1002fd380 (confirm production branch)
   (4) dispatcher after legacy route 0x1002e5e64-0x1002e5f80 (V2 call site?)
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone
import fixups

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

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
                    elif 0x1003E0000 <= v < 0x100400000:
                        s2 = fixups.cfstring_at(v)
                        if s2:
                            ann = f"  ; cfstr {s2!r}"
                        else:
                            s2 = read_cstr(v, 60)
                            if s2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; str {s2!r}"
                    else:
                        s2 = read_cstr(v, 80)
                        if s2 and len(s2) > 3 and all(32 <= ord(c) < 127 for c in s2):
                            ann = f"  ; str {s2!r}"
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
                    elif 0x1003E0000 <= tgt < 0x100400000:
                        s2 = fixups.cfstring_at(tgt)
                        if s2:
                            ann = f"  ; cfstr {s2!r}"
                    pv = dec(qword(tgt))
                    if pv:
                        s2 = read_cstr(pv, 80)
                        if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                            ann = f"  ; = {s2!r}"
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

window(0x100340D54, 0x100340F54, "(1) _mbdz5ztWyQD (validateActivationDataSignature worker)")
window(0x1002FD150, 0x1002FD1A0, "(3a) handle_activate UseFactoryCertificates read")
window(0x1002FD340, 0x1002FD380, "(3b) not-NSNumber path")
window(0x1002E5E64, 0x1002E5F20, "(4) dispatcher after V2 route (next cmd check)")

# (5) stub 0x1003508c0 — what selector does the V2 dispatcher call?
def stub_probe(stub_va, label):
    print(f"\n=== (5) stub {stub_va:#x} {label} ===")
    o = m.vm_to_off(stub_va)
    regs = {}
    cands = []
    for ins in md.disasm(data[o:o + 0x40], stub_va):
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}")
        try:
            if ins.mnemonic == "adrp":
                regs[ins.op_str.split(",")[0].strip()] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            elif ins.mnemonic in ("add", "ldr") and "[" not in ins.op_str:
                p = [x.strip() for x in ins.op_str.split(",")]
                if len(p) >= 3 and isinstance(regs.get(p[1]), int):
                    imm = p[2].lstrip("#")
                    v = regs[p[1]] + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                    regs[p[0]] = v
                    cands.append(v)
            elif ins.mnemonic in ("ldr",) and "[" in ins.op_str:
                p = [x.strip() for x in ins.op_str.split(",")]
                base = p[1].split("[")[0].strip() if len(p) > 1 else ""
                if isinstance(regs.get(base), int):
                    inner = p[1][p[1].index("[") + 1:].rstrip("]")
                    if ", #" in inner:
                        off_s = inner.split(", #")[1]
                        v = regs[base] + (int(off_s, 16) if off_s[:2] == "0x" else int(off_s))
                    else:
                        v = regs[base]
                    cands.append(("mem", v))
            elif ins.mnemonic in ("ret",) or ins.mnemonic.startswith("b"):
                break
        except Exception:
            pass
    for c in cands:
        if isinstance(c, tuple):
            pv = dec(qword(c[1]))
            print(f"  mem {c[1]:#x} -> qword {pv and hex(pv)}")
            if pv:
                print(f"     cstr: {read_cstr(pv, 80)!r}  cfstr: {fixups.cfstring_at(pv)}")
        else:
            print(f"  addr {c:#x} cstr: {read_cstr(c, 80)!r}  cfstr: {fixups.cfstring_at(c)}")
            pv = dec(qword(c))
            if pv:
                print(f"     -> ptr {pv:#x} cstr: {read_cstr(pv, 80)!r}  cfstr: {fixups.cfstring_at(pv)}")

stub_probe(0x1003508C0, "called by V2 dispatcher path at 0x1002e5e38")

# (6) all bl call sites for the two handlers + validators
segs = [s for s in m.segments if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize")]
print("\n=== (6) bl call sites by stub name ===")
for text in segs:
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    for ins in md.disasm(data[t_fo:t_fo + t_sz], t_va):
        if ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            try:
                n = m.stub_name(int(ins.op_str.lstrip("#"), 16))
            except Exception:
                continue
            if isinstance(n, str) and any(k in n for k in (
                    "handleActivationInfo", "validateActivationDataSignature",
                    "getSessionActivationRecord", "getActivationRecordFromData",
                    "handle_activation")):
                print(f"  {ins.address:#x}  {n}")

# (7) block invoke built on the V2 dispatcher path
window(0x1002E68D8, 0x1002E69C0, "(7) V2-path completion block invoke")

# (8) dump key slot 0x1003d1648 raw
print("\n=== (8) message-key slot dump ===")
for va in (0x1003D1640, 0x1003D1648, 0x1003D1650, 0x1003D1658):
    raw = qword(va)
    pv = dec(raw)
    print(f"slot {va:#x}: raw={raw:#x} pv={pv and hex(pv)}")
    if pv:
        print(f"   cstr(pv)={read_cstr(pv, 60)!r} cfstr(pv)={fixups.cfstring_at(pv)}")
        for i in (0, 8, 16, 24):
            q2 = dec(qword(pv + i))
            if q2:
                s = read_cstr(q2, 60)
                cf = fixups.cfstring_at(q2)
                if s or cf:
                    print(f"   [pv+{i}]={q2:#x} cstr={s!r} cfstr={cf}")
