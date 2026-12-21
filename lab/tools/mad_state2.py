"""ActivationState writers in mobileactivationd — FIXED VA mapping.

v1 bug: struct VAs were computed as TEXT+fileoff (wrong when __DATA vmaddr
has a gap) so code refs never matched. v2:
  1. parse LC_SEGMENT_64 -> proper off<->va maps
  2. locate target cstrings + their cfstring structs (ptr field match)
  3. scan __TEXT code for adrp+add AND adrp+ldr(pool) refs whose computed
     target lands on a struct
  4. dump context (16 before / 8 after) with stub+cfstring annotations
"""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

# ---------- segment map ----------
segs = []
off = 32  # mach_header_64
ncmds = struct.unpack_from("<I", data, 16)[0]
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, off)
    if cmd == 0x19:  # LC_SEGMENT_64
        name = data[off + 8:off + 24].split(b"\x00")[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segs.append((name, vmaddr, vmsize, fileoff, filesize))
    off += cmdsize

print("=== segments ===")
for s in segs:
    print(f"  {s[0]:<20} vm={s[1]:#012x}+{s[2]:#x}  file={s[3]:#010x}+{s[4]:#x}")

def off2va(o):
    for name, vm, vs, fo, fs in segs:
        if fo <= o < fo + fs:
            return vm + (o - fo)
    return None

def va2off(v):
    try:
        return m.vm_to_off(v)
    except Exception:
        return None

def dec(v):
    return (v & 0xFFFFFFFF) | 0x100000000

def read_cstr_at(o, limit=200):
    try:
        e = data.index(b"\x00", o)
        return data[o:e][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

# ---------- 1) cstrings ----------
TARGETS = [b"ActivationState", b"FactoryActivated", b"BrickState", b"Unactivated",
           b"WildcardActivated", b"FactorySetup", b"Activated"]
cstrs = {}  # (va) -> display
for t in TARGETS:
    pos = 0
    while True:
        i = data.find(t, pos)
        if i == -1:
            break
        if i == 0 or data[i - 1] < 32 or data[i - 1] > 126:
            e = data.find(b"\x00", i)
            s = data[i:e]
            if s.startswith(t) and len(s) < 90:
                va = off2va(i)
                if va:
                    cstrs[va] = s.decode()
        pos = i + 1

print("\n=== cstrings ===")
for va, s in sorted(cstrs.items()):
    print(f"  {va:#x}  {s!r}")

# ---------- 2) cfstring structs pointing at them ----------
struct_offs = {}  # fileoff of struct -> cstr va
for o in range(0, len(data) - 24, 8):
    pv = dec(struct.unpack_from("<Q", data, o + 16)[0])
    if pv in cstrs:
        struct_offs[o] = pv
struct_vas = {off2va(o): cstrs[pv] for o, pv in struct_offs.items() if off2va(o) is not None}

print("\n=== cfstring structs ===")
for va, s in sorted(struct_vas.items()):
    print(f"  {va:#x}  -> {s!r}")

# ---------- 3) code refs (adrp+add, adrp+ldr pool) ----------
refs = []  # (code_off, struct_off, kind)
scan_end = min(len(data) - 4, 0x400000)
for o in range(0, scan_end, 4):
    w = struct.unpack_from("<I", data, o)[0]
    # adrp Rd
    if (w & 0x9F000000) != 0x90000000:
        continue
    rd = w & 0x1F
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    im = (immhi << 2) | immlo
    if im & (1 << 20):
        im -= 1 << 21
    pcva = off2va(o)
    if pcva is None:
        continue
    page = (pcva & ~0xFFF) + (im << 12)
    # look ahead 8 insns for add/ldr using rd
    for b in range(1, 9):
        ob = o + 4 * b
        if ob + 4 > len(data):
            break
        wb = struct.unpack_from("<I", data, ob)[0]
        # ADD imm (64-bit, not shifted): 1001000100 sh=0
        if (wb & 0xFFC00000) == 0x91000000 and ((wb >> 5) & 0x1F) == rd:
            imm12 = (wb >> 10) & 0xFFF
            tgt = page + imm12
            to = va2off(tgt)
            if to is not None and to in struct_offs:
                refs.append((o, to, "add"))
            break
        # LDR unsigned imm 64: 1111100101
        if (wb & 0xFFC00000) == 0xF9400000 and ((wb >> 5) & 0x1F) == rd:
            imm12 = (wb >> 10) & 0xFFF
            tgt = page + imm12 * 8
            to = va2off(tgt)
            if to is not None and to + 8 <= len(data):
                pv = dec(struct.unpack_from("<Q", data, to)[0])
                so = None
                for so0, pv0 in struct_offs.items():
                    if pv0 == pv and off2va(so0) == pv:
                        so = so0
                        break
                # pool slot holding address of struct
                for so0 in struct_offs:
                    if off2va(so0) == pv:
                        refs.append((o, so0, "ldr-pool"))
                        break
            break

print(f"\n=== {len(refs)} code refs ===")
for code_off, so, kind in sorted(set(refs)):
    cva = off2va(code_off)
    sva = off2va(so)
    sname = cstrs.get(struct_offs.get(so, 0), "?")
    print(f"\n--- {kind} ref @{cva:#x} -> struct {sva:#x} ({sname!r}) ---")
    start_va = off2va(max(0, code_off - 64))
    if start_va is None:
        start_va = cva - 64
    o0 = max(0, code_off - 64)
    regs = {}
    printed = 0
    for insn in md.disasm(data[o0:o0 + 64 + 40], start_va):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try:
                regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception:
                pass
        elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            base = regs.get(p[1])
            if base is not None:
                try:
                    imm = p[2][1:]
                    v = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                    regs[p[0]] = v
                except Exception:
                    pass
        elif insn.mnemonic == "bl":
            nm = stub(int(insn.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        elif insn.mnemonic in ("ldr", "ldur") and regs:
            pass
        mark = ""
        if abs(insn.address - cva) < 4:
            mark = " <<<REF"
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")
        if insn.address > cva + 28:
            break
