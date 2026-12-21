"""Decode the 3 remaining '_use_hactivation || _is_virtual_machine -> skip'
validation-bypass sites in mobileactivationd.

For each owner func F in {0x1003000fc, 0x100300f30, 0x100302c28}:
  1. function start (pacibsp scan back)
  2. head dump (signature / self usage)
  3. the hactivation check + Activated-compare + branch to skip target
  4. skip-target dump (what validation is bypassed)
  5. string refs inside F..F+0x1800 (purpose)
  6. BL callers of F -> context (which command path reaches it)
  7. method-list selector match (imp == F)
"""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

OWNERS = [0x1003000FC, 0x100300F30, 0x100302C28]
TARGETS = {0x1003000FC: 0x1003003CC, 0x100300F30: 0x1003010BC, 0x100302C28: 0x100303190}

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

def find_start(anchor, maxback=0x4000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

def bl_callers(target):
    hits = []
    o0 = m.vm_to_off(TEXT)
    for off4 in range(0, 0x3D0000 - 4, 4):
        w = struct.unpack_from("<I", data, o0 + off4)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            if TEXT + off4 + imm26 * 4 == target:
                hits.append(TEXT + off4)
    return hits

def string_refs(lo, hi):
    out = []
    for va in range(lo, hi, 4):
        try:
            w = struct.unpack_from("<I", data, m.vm_to_off(va))[0]
        except Exception:
            continue
        if (w & 0x9F000000) == 0x90000000:
            rd = w & 0x1F
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = ((immhi << 2) | immlo)
            if imm & (1 << 20):
                imm -= (1 << 21)
            page = va & ~0xFFF
            tgt_page = page + (imm << 12)
            for k in range(1, 7):
                try:
                    w2 = struct.unpack_from("<I", data, m.vm_to_off(va) + 4 * k)[0]
                except Exception:
                    break
                if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
                    imm12 = (w2 >> 10) & 0xFFF
                    v = tgt_page + imm12
                    s = read_cstr(v, 90)
                    if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                        out.append((va, v, s))
                    break
                if (w2 & 0xFFC00000) == 0xF9400000 and ((w2 >> 5) & 0x1F) == rd:
                    imm12 = ((w2 >> 10) & 0xFFF) * 8
                    v = tgt_page + imm12
                    try:
                        pv = dec(qword(v))
                        s = read_cstr(pv, 90)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            out.append((va, v, f"pool->{pv:#x} {s}"))
                    except Exception:
                        pass
                    break
    return out

def method_selector(target):
    tgt_low = target & 0xFFFFFFFF
    hits = []
    for seg in m.segments:
        fo, fs, va = seg["fileoff"], seg["filesize"], seg["vmaddr"]
        chunk = data[fo:fo + fs]
        for off in range(0, len(chunk) - 12, 4):
            try:
                imp_off = struct.unpack_from("<i", chunk, off + 8)[0]
                entry_va = va + off
                cand = entry_va + imp_off
                if cand == target:
                    name_off = struct.unpack_from("<i", chunk, off)[0]
                    nm = read_cstr(entry_va + name_off, 80)
                    if nm and all(32 <= ord(c) < 127 for c in nm) and len(nm) > 2:
                        hits.append((entry_va, nm))
            except Exception:
                pass
    seen, out = set(), []
    for ev, nm in hits:
        if nm not in seen:
            seen.add(nm)
            out.append((ev, nm))
    return out

for F in OWNERS:
    T = TARGETS[F]
    cs = find_start(F)
    print(f"\n{'='*70}\nOWNER {F:#x}  func_start={cs and hex(cs)}  skip_target={T:#x}")
    if cs:
        sel = method_selector(F)
        if sel:
            print(f"  method-list selectors: {sel}")
        callers = bl_callers(cs)
        print(f"  BL callers of func: {[hex(x) for x in callers]}")
        for c in callers[:6]:
            ccs = find_start(c)
            print(f"    caller {c:#x} in func {ccs and hex(ccs)}")
    annotate(F, F + 0x90, f"head of owner {F:#x}")
    # find the hactivation check: scan F..F+0x500 for bl _use_hactivation (0x1002ec654)
    o0 = m.vm_to_off(TEXT)
    check_at = None
    for va in range(F, F + 0x600, 4):
        w = struct.unpack_from("<I", data, m.vm_to_off(va))[0]
        if (w & 0xFC000000) == 0x94000000:
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= (1 << 26)
            if va + imm26 * 4 == 0x1002EC654:
                check_at = va
                break
    if check_at:
        annotate(check_at - 0x10, min(check_at + 0x110, T + 0x40),
                 f"hactivation check region {F:#x}", mark_addrs=(check_at, T))
    annotate(T, T + 0x120, f"skip target {T:#x} (validation bypassed)")
    refs = string_refs(F, F + 0x1800)
    print(f"  string refs in owner: {len(refs)}")
    for va, v, s in refs[:30]:
        print(f"    {va:#x} -> {v:#x} {s!r}")
