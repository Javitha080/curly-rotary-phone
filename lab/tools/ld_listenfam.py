"""Determine lockdownd's LISTEN socket family + the accept-loop family switch.

1) find every BL to bind/listen/accept/getpeername/getsockname/getsockopt
   stubs; dump +-20 insns around each with string + mov-imm annotations
   (AF_UNIX=1, AF_INET=2, AF_INET6=0x1e; sockaddr construction).
2) full annotated dump of the accept loop 0x100025270..0x100025640
   (the w21/type decision: family -> type mapping, getsockopt path).
3) locate 'Unknown connection type.' string xref (the default/family switch).
"""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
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

def cfstr(cva):
    try:
        ptr = dec(qword(cva + 16)); ln = qword(cva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s): return s
    except Exception: pass
    return ""

def stub_name(va):
    try:
        r = m.stub_name(va)
        return r if isinstance(r, str) else None
    except Exception:
        return None

FUNCS = {"bind", "listen", "accept", "getpeername", "getsockname",
         "getsockopt", "setsockopt", "socket", "connect", "getpid"}

# ---- 1) collect BL targets of interest in __text (first 0x30000) ----
hits: dict[str, list[int]] = {}
for off in range(0, min(0x30000, len(data) - 3), 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000: imm -= 0x4000000
        tgt = TEXT + off + (imm << 2)
        nm = stub_name(tgt)
        if nm in FUNCS:
            hits.setdefault(nm, []).append(TEXT + off)

print("=== socket-Api call sites (first 0x30000 of text) ===")
for nm, addrs in sorted(hits.items()):
    print(f"  {nm}: {[hex(a) for a in addrs]}")

def dump(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    off0 = m.vm_to_off(start)
    for insn in md.disasm(data[off0:off0 + (end - start)], start):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try: regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception: pass
        elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            try:
                base = regs.get(p[1])
                if base is not None:
                    imm = p[2][1:]
                    v = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                    regs[p[0]] = v
                    s = cfstr(v) or read_cstr(v)
                    if s and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; {s!r}"
            except Exception: pass
        elif insn.mnemonic == "mov" and len(p) >= 2 and p[1].startswith("#"):
            try:
                val = int(p[1][1:], 0)
                if val in (1, 2, 0x1e) and p[0].startswith("w"):
                    ann = f"  ; maybe family {val} (AF_UNIX/AF_INET/AF_INET6)"
                elif 1024 <= val <= 65535 and p[0].startswith("w"):
                    ann = f"  ; port? {val} (be {val>>8}.{val&0xff})"
            except Exception: pass
        elif insn.mnemonic == "bl":
            nm = stub_name(int(insn.op_str.lstrip("#"), 16))
            if nm: ann = f"  ; {nm}"
        mark = " <<<<" if insn.mnemonic in ("b", "b.eq", "b.ne", "cbz", "cbnz", "tbz", "tbnz", "ret", "retab") else ""
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")

# ---- 2) accept loop ----
dump(0x100025270, 0x100025640, "accept loop / family->type")

# ---- 3) context around each bind/listen site ----
for nm in ("bind", "listen", "getpeername"):
    for a in hits.get(nm, [])[:4]:
        dump(a - 40, a + 24, f"around {nm} call {a:#x}")

# ---- 4) 'Unknown connection type.' xref ----
needle = b"Unknown connection type."
i = data.find(needle)
if i != -1:
    sva = TEXT + i
    print(f"\n'Unknown connection type.' cstring at {sva:#x}")
    # find cfstring struct pointing at it, then adrp+add refs
    for off in range(0, len(data) - 24, 8):
        try:
            if dec(struct.unpack_from("<Q", data, off + 16)[0]) == sva:
                st = TEXT + off
                print(f"  cfstring struct at {st:#x}")
                # scan code refs
                for o2 in range(0, min(0x30000, len(data) - 3), 4):
                    w = struct.unpack_from("<I", data, o2)[0]
                    if (w & 0xFFC00000) == 0x91000000:
                        rn = (w >> 5) & 0x1F
                        imm12 = (w >> 10) & 0xFFF
                        if (w >> 22) & 1: continue
                        for b in range(1, 9):
                            ob = o2 - 4 * b
                            if ob < 0: break
                            wb = struct.unpack_from("<I", data, ob)[0]
                            if (wb & 0x9F000000) == 0x90000000 and (wb & 0x1F) == rn:
                                immlo = (wb >> 29) & 3
                                immhi = (wb >> 5) & 0x7FFFF
                                im = (immhi << 2) | immlo
                                if im & (1 << 20): im -= 1 << 21
                                if ((TEXT + ob) & ~0xFFF) + (im << 12) + imm12 == st:
                                    print(f"    code ref at {TEXT + o2:#x}")
                                break
        except Exception:
            pass
