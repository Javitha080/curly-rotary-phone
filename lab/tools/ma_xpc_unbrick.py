"""A. selector wiring for unbrickDeviceWithCompletionBlock: /
   isDeviceBrickedWithCompletionBlock:  (cstring -> selref -> msgSend site)
B. protocol/XPC strings in mobileactivationd (grep cstrings for
   'Protocol', 'XPC', 'Unbrick', 'Bricked')
C. context of _dealwith_activation caller 0x1002f2d44 (performMigration)
D. owning func + BL callers
"""
from __future__ import annotations
import pathlib, struct, sys, re
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=300):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

bind_by_addr = m.bind_slots if isinstance(m.bind_slots, dict) else {}

def annotate(start, end, title, mark_addrs=()):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    o = m.vm_to_off(start)
    regs = {}
    for ins in md.disasm(data[o:o + (end - start)], start):
        ann = ""
        p = [x.strip() for x in ins.op_str.split(",")]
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
                    v = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    s = read_cstr(v, 90)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        try:
                            pv = dec(qword(v))
                            s2 = read_cstr(pv, 90)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; cfstr {s2!r}"
                            else:
                                bn = bind_by_addr.get(v)
                                if bn:
                                    ann = f"  ; bind {bn}"
                        except Exception:
                            pass
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur"):
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                if rest.startswith("[") and rest.endswith("]"):
                    inner = rest[1:-1]
                    if ", #" in inner:
                        b, is_ = inner.split(", #")
                        immv = int(is_, 16) if is_.startswith("0x") else int(is_)
                    else:
                        b, immv = inner.strip(), 0
                    bv = regs.get(b)
                    if isinstance(bv, int):
                        tgt = bv + immv
                        try:
                            pv = dec(qword(tgt))
                            s = read_cstr(pv, 90)
                            if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                                ann = f"  ; = {s!r}"
                                regs[p[0]] = ("s", s)
                            else:
                                bn = bind_by_addr.get(tgt)
                                if bn:
                                    ann = f"  ; bind {bn}"
                                regs[p[0]] = None
                        except Exception:
                            regs[p[0]] = None
                    else:
                        regs[p[0]] = None
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "mov" and len(p) == 2:
            if p[1].startswith("#"):
                try:
                    regs[p[0]] = int(p[1][1:], 0)
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = regs.get(p[1])
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        mark = " <<<" if ins.address in mark_addrs else ""
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")

def find_start(anchor, maxback=0x8000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

def bl_callers(target, lo=TEXT, hi=TEXT + 0x3D0000):
    hits = []
    o0 = m.vm_to_off(TEXT)
    for off4 in range(0, 0x3D0000 - 4, 4):
        va = TEXT + off4
        if not (lo <= va < hi):
            continue
        w = struct.unpack_from("<I", data, o0 + off4)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            if va + imm26 * 4 == target:
                hits.append(va)
    return hits

def find_cstr(needle: bytes):
    out, p = [], 0
    while True:
        j = data.find(needle, p)
        if j == -1:
            break
        # walk back to string start
        s = j
        while s > 0 and 32 <= data[s - 1] < 127:
            s -= 1
        out.append(TEXT + s)
        p = j + 1
    return out

def selrefs_to(cva):
    """locations in data whose qword low32 == cva low32 (objc_selref slots)"""
    want = cva & 0xFFFFFFFF
    hits = []
    for seg in m.segments:
        fo, fs, va = seg["fileoff"], seg["filesize"], seg["vmaddr"]
        chunk = data[fo:fo + fs]
        pp = 0
        pat = struct.pack("<I", want)
        while True:
            jj = chunk.find(pat, pp)
            if jj == -1:
                break
            if jj % 8 == 0 and (struct.unpack_from("<Q", chunk, jj)[0] & 0xFFFFFFFF) == want:
                hits.append(va + jj)
            pp = jj + 1
    return hits

def adrp_refs(target, lo=TEXT, hi=TEXT + 0x3D0000):
    """adrp/add pairs landing on target"""
    refs = []
    o0 = m.vm_to_off(TEXT)
    for off4 in range(0, 0x3D0000 - 8, 4):
        va = TEXT + off4
        if not (lo <= va < hi):
            continue
        w = struct.unpack_from("<I", data, o0 + off4)[0]
        if (w & 0x9F000000) == 0x90000000:
            rd = w & 0x1F
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = ((immhi << 2) | immlo)
            if imm & (1 << 20):
                imm -= (1 << 21)
            page = va & ~0xFFF
            tgt_page = page + (imm << 12)
            for k in range(1, 6):
                w2 = struct.unpack_from("<I", data, o0 + off4 + 4 * k)[0]
                if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
                    imm12 = (w2 >> 10) & 0xFFF
                    if tgt_page + imm12 == target:
                        refs.append(va)
                    break
    return refs

# ---- A. selectors ----
for sel in (b"unbrickDeviceWithCompletionBlock:", b"isDeviceBrickedWithCompletionBlock:",
            b"unbrickDevice:", b"isDeviceBricked:"):
    addrs = find_cstr(sel)
    print(f"\n== selector cstring {sel.decode()!r}: {[hex(a) for a in addrs]}")
    for cva in addrs:
        srs = selrefs_to(cva)
        print(f"   selrefs: {[hex(x) for x in srs]}")
        for sr in srs:
            refs = adrp_refs(sr)
            print(f"     selref {sr:#x} referenced from: {[hex(r) for r in refs]}")
            for r in refs:
                cs = find_start(r)
                print(f"       ref {r:#x} in func {cs and hex(cs)}")
                annotate(r - 0x60, r + 0x60, f"selref-use {r:#x}", mark_addrs=(r,))
        # also direct code refs to the cstring itself (rare for selectors)
        for r in adrp_refs(cva):
            cs = find_start(r)
            print(f"     direct cstring ref {r:#x} in func {cs and hex(cs)}")

# ---- B. protocol / XPC strings ----
print("\n== cstrings matching Protocol/XPC/Unbrick/Bricked ==")
seen = set()
for mm in re.finditer(rb"[\x20-\x7e]{6,120}", data):
    s = mm.group()
    if re.search(rb"(Protocol|XPC|Unbrick|Bricked|unbrick)", s):
        txt = s.decode()
        if txt not in seen:
            seen.add(txt)
            print(f"  {TEXT + mm.start():#x} {txt!r}")

# ---- C. performMigration caller region ----
annotate(0x1002F2C80, 0x1002F2E00, "_dealwith_activation caller 0x1002f2d44 context")
cs = find_start(0x1002F2D44)
print(f"\nowning func of 0x1002f2d44: {cs and hex(cs)}")
if cs:
    annotate(cs, cs + 0x80, f"head of {cs:#x}")
    callers = bl_callers(cs)
    print(f"BL callers: {[hex(x) for x in callers]}")
    for c in callers[:8]:
        ccs = find_start(c)
        print(f"  caller {c:#x} in func {ccs and hex(ccs)}")
