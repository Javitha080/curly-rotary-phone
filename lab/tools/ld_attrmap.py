"""Reliable pass.

1) Full data_ark_set_attr registration map: forward-emulate a window ending at
   each `bl 0x10000eb30`, then resolve x1/x2/w3 as they stand AT the call.
2) Every deny site: locate the 'SetProhibited' C string, find the cfstring
   struct whose ptr field resolves to it, then find every code ref to that
   struct VA.
3) Disassemble fn_0x10002a924 already done (MAEGetActivationStateWithError)."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dword(va):
    return struct.unpack_from("<I", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def _valid(s):
    return bool(s) and all(32 <= ord(c) < 127 for c in s)

def read_cstr(va, limit=300):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr(cva):
    try:
        ptr = dec(qword(cva + 16)); ln = qword(cva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if _valid(s): return s
    except Exception: pass
    try:
        sva = dec(qword(cva)); ptr = dec(qword(sva + 16)); ln = qword(sva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if _valid(s): return s
    except Exception: pass
    return ""

def bl_callers(target):
    out = []
    for off in range(0, min(0xC0000, len(data) - 3), 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000: imm -= 0x4000000
            pc = TEXT + off
            if pc + (imm << 2) == target:
                out.append(pc)
    return out

def emulate(window):
    """window: list of (va, word) in order. Returns regs dict (ints) + str cache."""
    regs = {}
    for va, w in window:
        # ADRP Xd
        if (w & 0x9F000000) == 0x90000000:
            rd = w & 0x1F
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20): imm -= 1 << 21
            regs[rd] = (va & ~0xFFF) + (imm << 12)
        # ADD Xd, Xn, #imm12
        elif (w & 0xFFC00000) == 0x91000000:
            rd, rn = w & 0x1F, (w >> 5) & 0x1F
            imm12 = (w >> 10) & 0xFFF
            sh = (w >> 22) & 1
            if regs.get(rn) is not None:
                regs[rd] = regs[rn] + (imm12 << (12 if sh else 0))
        # ADD Wd, Wn, #imm12 (32-bit)
        elif (w & 0xFFC00000) == 0x11000000:
            rd, rn = w & 0x1F, (w >> 5) & 0x1F
            imm12 = (w >> 10) & 0xFFF
            if regs.get(rn) is not None:
                regs[rd] = (regs[rn] + imm12) & 0xFFFFFFFF
        # MOVZ Wd / Xd
        elif (w & 0xFF800000) in (0x52800000, 0xD2800000):
            rd = w & 0x1F
            imm = (w >> 5) & 0xFFFF
            hw = (w >> 21) & 3
            if hw == 0:
                regs[rd] = imm
        # MOVK Wd / Xd
        elif (w & 0xFF800000) in (0x72800000, 0xF2800000):
            rd = w & 0x1F
            imm = (w >> 5) & 0xFFFF
            hw = (w >> 21) & 3
            if rd in regs and regs[rd] is not None:
                shift = 16 * hw
                mask = 0xFFFF << shift
                regs[rd] = (regs[rd] & ~mask) | (imm << shift)
        # LDR Xt, [Xn, #imm]
        elif (w & 0xFFC00000) == 0xF9400000:
            rd, rn = w & 0x1F, (w >> 5) & 0x1F
            imm12 = ((w >> 10) & 0xFFF) << 3
            base = regs.get(rn)
            if base is not None:
                try:
                    regs[rd] = dec(qword(base + imm12))
                except Exception:
                    regs[rd] = None
        # LDR Wt, [Xn, #imm]
        elif (w & 0xFFC00000) == 0xB9400000:
            rd, rn = w & 0x1F, (w >> 5) & 0x1F
            imm12 = ((w >> 10) & 0xFFF) << 2
            base = regs.get(rn)
            if base is not None:
                try:
                    regs[rd] = struct.unpack_from("<I", data, m.vm_to_off(base + imm12))[0]
                except Exception:
                    regs[rd] = None
        # ORR Xd, XZR, Xm  (MOV Xd, Xm)
        elif (w & 0xFFE0FFE0) == 0xAA0003E0:
            rd, rm = w & 0x1F, (w >> 16) & 0x1F
            regs[rd] = regs.get(rm)
        # ORR Wd, WZR, Wm (MOV Wd, Wm)
        elif (w & 0xFFE0FFE0) == 0x2A0003E0:
            rd, rm = w & 0x1F, (w >> 16) & 0x1F
            v = regs.get(rm)
            regs[rd] = None if v is None else (v & 0xFFFFFFFF)
    return regs

def args_at(pc, span=40):
    window = []
    va = pc - 4
    for _ in range(span):
        if va < TEXT: break
        try: off = m.vm_to_off(va)
        except Exception: break
        if off < 0 or off + 4 > len(data): break
        window.append((va, struct.unpack_from("<I", data, off)[0]))
        va -= 4
    window.reverse()
    regs = emulate(window)
    dom = cfstr(regs[1]) if regs.get(1) else None
    key = cfstr(regs[2]) if regs.get(2) else None
    if dom is None and regs.get(1): dom = read_cstr(regs[1]) or None
    if key is None and regs.get(2): key = read_cstr(regs[2]) or None
    ty = regs.get(3)
    return dom, key, ty

print("=== FULL data_ark_set_attr REGISTRATION MAP (args as of the call) ===")
for c in bl_callers(0x10000EB30):
    dom, key, ty = args_at(c)
    print(f"  {c:#x}  type={ty}  domain={dom!r}  key={key!r}")

# ---------- deny sites ----------
print("\n=== SetProhibited deny sites ===")
s = b"SetProhibited\x00"
i = data.find(s)
str_vas = []
while i != -1:
    str_vas.append(TEXT + i)
    i = data.find(s, i + 1)
print(f"  C string VAs: {[hex(v) for v in str_vas]}")
struct_vas = []
for sva in str_vas:
    for off in range(0, len(data) - 8, 8):
        try:
            if dec(struct.unpack_from("<Q", data, off)[0]) == sva:
                struct_vas.append(TEXT + off - 16)
        except Exception:
            pass
print(f"  cfstring struct VAs: {[hex(v) for v in struct_vas]}")
# code refs: adrp page + add imm producing struct VA
for sva in struct_vas:
    page = sva & ~0xFFF
    imm12 = sva & 0xFFF
    for off in range(0, min(0xC0000, len(data) - 3), 4):
        w = struct.unpack_from("<I", data, off)[0]
        if (w & 0xFFC00000) == 0x91000000 and ((w >> 10) & 0xFFF) == imm12:
            rn = (w >> 5) & 0x1F
            for b in range(1, 8):
                ob = off - 4 * b
                if ob < 0: break
                wb = struct.unpack_from("<I", data, ob)[0]
                if (wb & 0x9F000000) == 0x90000000 and (wb & 0x1F) == rn:
                    immlo = (wb >> 29) & 3
                    immhi = (wb >> 5) & 0x7FFFF
                    imm = (immhi << 2) | immlo
                    if imm & (1 << 20): imm -= 1 << 21
                    if ((TEXT + ob) & ~0xFFF) + (imm << 12) == page:
                        print(f"  ref @ {TEXT + off:#x} (struct {sva:#x})")
                    break
