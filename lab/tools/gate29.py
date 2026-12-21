"""gate29 — locate handle_activate true entry + its callers + full-fn branch
   scan + HandleActivationInfoRequest dispatch slot
   (1) disasm 0x1002fce00-0x1002fce48 -> real entry (pacibsp)
   (2) scan for BL / ADR to real entry; scan data qwords == entry (fn-ptr table)
   (3) branches into wrapper block 0x1002fd254-0x1002fd298 across 0x1002fce00-0x1002fe500
   (4) dump 0x1002fe2c4..0x1002fe380 (retry-failure handler)
   (5) data slots holding cfstring 0x1003f4088 (HandleActivationInfoRequest),
       then code refs to those slots within dispatcher 0x1002e55c0-0x1002e9000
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

# (1) real entry
window(0x1002FCDF0, 0x1002FCE50, "(1) bytes before 0x1002fce48 (find pacibsp entry)")

ENTRY_CANDIDATES = [0x1002FCE48, 0x1002FCE30, 0x1002FCE34, 0x1002FCE38, 0x1002FCE3C, 0x1002FCE40, 0x1002FCE44]

# (2) scan all code for BL/ADR to candidates
segs = [s for s in m.segments if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize")]
print("\n## (2) BL/ADR refs to handle_activate candidates")
for text in segs:
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    for ins in md.disasm(data[t_fo:t_fo + t_sz], t_va):
        if ins.mnemonic in ("bl", "adr") and ins.op_str.startswith("#"):
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                if t in ENTRY_CANDIDATES:
                    print(f"  {ins.address:#x}  {ins.mnemonic} -> {t:#x}")
            except Exception:
                pass
        elif ins.mnemonic == "adr":
            try:
                t = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
                if t in ENTRY_CANDIDATES:
                    print(f"  {ins.address:#x}  adr -> {t:#x}")
            except Exception:
                pass

# data qwords == candidates (function pointer tables)
print("\n## (2b) data qwords == handle_activate entry candidates")
found_slots = []
for seg in m.segments:
    va, fo, sz = seg.get("vmaddr") or 0, seg.get("fileoff") or 0, seg.get("filesize") or 0
    if sz == 0 or va >= 0x100000000 and va < 0x100400000 and fo and sz:
        pass
    if sz == 0:
        continue
    for off in range(fo, fo + sz - 7, 8):
        raw = struct.unpack_from("<Q", data, off)[0]
        dv = dec(raw)
        if dv in ENTRY_CANDIDATES:
            slot_va = None
            # compute va of this offset
            for seg2 in m.segments:
                f2, s2_ = seg2.get("fileoff") or 0, seg2.get("filesize") or 0
                if f2 <= off < f2 + s2_:
                    slot_va = (seg2.get("vmaddr") or 0) + (off - f2)
                    break
            found_slots.append((slot_va, dv))
print("  ", [(hex(a), hex(b)) for a, b in found_slots][:20])

# (3) full-function branch scan into wrapper block
print("\n## (3) branches into 0x1002fd254-0x1002fd298 within 0x1002fce00-0x1002fe500")
o = m.vm_to_off(0x1002FCE00)
for ins in md.disasm(data[o:o + (0x1002FE500 - 0x1002FCE00)], 0x1002FCE00):
    if ins.mnemonic.startswith("b") or ins.mnemonic in ("cbz", "cbnz", "tbz", "tbnz"):
        try:
            tgt = int(ins.op_str.split("#")[-1].split(",")[0], 16)
        except Exception:
            continue
        if 0x1002FD254 <= tgt <= 0x1002FD298:
            print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}  -> {tgt:#x}")

# (4) retry-failure handler
window(0x1002FE2A0, 0x1002FE380, "(4) retry-failure handler @0x1002fe2c4")

# (5) data slots holding cfstring 0x1003f4088
CF = 0x1003F4088
print("\n## (5) data slots -> cfstring 0x1003f4088")
slots = []
for seg in m.segments:
    va, fo, sz = seg.get("vmaddr") or 0, seg.get("fileoff") or 0, seg.get("filesize") or 0
    if sz == 0:
        continue
    for off in range(fo, fo + sz - 7, 8):
        raw = struct.unpack_from("<Q", data, off)[0]
        if dec(raw) == CF:
            slot_va = None
            for seg2 in m.segments:
                f2, s2_ = seg2.get("fileoff") or 0, seg2.get("filesize") or 0
                if f2 <= off < f2 + s2_:
                    slot_va = (seg2.get("vmaddr") or 0) + (off - f2)
                    break
            slots.append(slot_va)
print("  slots:", [hex(s) for s in slots])
# code refs to those slots (adrp/add) anywhere
for text in segs:
    t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
    regs = {}
    for ins in md.disasm(data[t_fo:t_fo + t_sz], t_va):
        if ins.mnemonic == "adrp":
            try:
                regs[ins.op_str.split(",")[0].strip()] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                pass
        elif ins.mnemonic == "add":
            p = [x.strip() for x in ins.op_str.split(",")]
            if len(p) >= 3 and p[1] in regs and p[2].startswith("#"):
                try:
                    v = regs[p[1]] + int(p[2][1:], 16)
                except Exception:
                    continue
                if v in slots:
                    print(f"  ref {ins.address:#x} -> slot {v:#x}")
