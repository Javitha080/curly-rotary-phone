"""mobileActivationd ActivationState/BrickState writers — v3: per-site
window disasm (v2's whole-text linear disasm stopped early -> empty index).

For every data_ark_set(0x1002e1788) / data_ark_remove(0x1002e1d78) site:
disasm site-0x90..site+12, track adrp/add/ldr -> resolve pool slots to
cfstrings, capture x2 (key). Tally keys; dump annotated windows for
state-key writers (ActivationState / BrickState / Factory / Unactivated).
"""
from __future__ import annotations
import pathlib, struct, sys, collections
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

SET = 0x1002E1788
REMOVE = 0x1002E1D78

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr_of(struct_va):
    try:
        ptr = dec(qword(struct_va + 16))
        ln = qword(struct_va + 24)
        if 0 < ln < 400:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s):
                return s
    except Exception:
        pass
    return None

def resolve_ptr(pv):
    s = cfstr_of(pv)
    if s:
        return s
    try:
        s2 = read_cstr(pv, 120)
        if s2 and all(32 <= ord(c) < 127 for c in s2) and 3 <= len(s2) <= 120:
            return s2
    except Exception:
        pass
    return None

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def find_calls(target):
    sites = []
    for off in range(0, min(len(data) - 4, 0x3D0000), 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFC000000) != 0x94000000:
            continue
        imm26 = w & 0x3FFFFFF
        if imm26 & (1 << 25):
            imm26 -= 1 << 26
        if TEXT + off + imm26 * 4 == target:
            sites.append(TEXT + off)
    return sites

def analyze_site(site):
    """returns (key_or_None, annotated_lines, fn_start_va)"""
    before = 0x90
    wva = site - before
    o = m.vm_to_off(wva)
    regs = {}
    key = None
    fn_start = None
    lines = []
    for ins in md.disasm(data[o:o + before + 16], wva):
        ann = ""
        p = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "pacibsp":
            fn_start = ins.address
        if ins.mnemonic == "adrp":
            try:
                regs[p[0]] = int(ins.op_str.split(", ")[1].lstrip("#"), 16)
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and ins.op_str.split(", ")[2].startswith("#"):
            base = regs.get(p[1])
            if isinstance(base, int):
                try:
                    imm_s = ins.op_str.split(", ")[2][1:]
                    v = base + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v
                    s = resolve_ptr(dec(v)) or cfstr_of(v)
                    if s:
                        ann = f"  ; addr-> {s!r}"
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic == "ldr":
            try:
                rest = ins.op_str[ins.op_str.index(",") + 1:].strip()
                if rest.startswith("[") and rest.endswith("]"):
                    inner = rest[1:-1]
                    if ", #" in inner:
                        b, is_ = inner.split(", #")
                        imm = int(is_, 16) if is_.startswith("0x") else int(is_)
                    else:
                        b, imm = inner.strip(), 0
                    bv = regs.get(b)
                    if isinstance(bv, int):
                        pv = dec(qword(bv + imm))
                        s = resolve_ptr(pv)
                        regs[p[0]] = s if s else None
                        if s:
                            ann = f"  ; = {s!r}"
                            if p[0] == "x2":
                                key = s
                    else:
                        regs[p[0]] = None
            except Exception:
                regs[p[0]] = None
        elif ins.mnemonic == "mov" and len(p) == 2:
            if p[1].startswith("#"):
                try:
                    v = int(p[1][1:], 0)
                    regs[p[0]] = v
                    if p[0] == "x2":
                        key = f"<const {v:#x}>"
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = regs.get(p[1])
                if p[0] == "x2" and isinstance(regs.get(p[1]), str):
                    key = regs[p[1]]
        elif ins.mnemonic == "bl" and ins.op_str.startswith("#"):
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        mark = " <<<CALL" if ins.address == site else ""
        lines.append(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}{mark}")
    return key, lines, fn_start

for label, target in (("data_ark_set", SET), ("data_ark_remove", REMOVE)):
    sites = find_calls(target)
    print(f"\n=== {len(sites)} {label} sites ===")
    tally = collections.Counter()
    writers = []
    for site in sites:
        key, lines, fn = analyze_site(site)
        tally[key or "<unresolved>"] += 1
        if key and any(t in key for t in ("ActivationState", "BrickState", "Factory", "Unactivated", "Acknowledged")):
            writers.append((site, key, fn, lines))
    for k, c in tally.most_common():
        print(f"  {c:>3}  {k}")
    print(f"  -- state-key writers ({len(writers)}) --")
    for site, key, fn, lines in writers:
        print(f"\n  SITE {site:#x} key={key!r} fn_start={fn and hex(fn)}")
        for ln in lines:
            print(ln)
