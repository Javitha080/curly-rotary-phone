"""gate42 — find session setter: command slots, 'Session' cfstrings, session selrefs + callers"""
import pathlib, struct, sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M, capstone, fixups

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN)); data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN); md.skipdata = True
L = []

def cstr(va, n=140):
    try:
        o = m.vm_to_off(va); e = data.index(b"\x00", o); return data[o:e][:n].decode("utf-8", "replace")
    except Exception: return ""
def qword(va):
    try: return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception: return 0
def u32(va):
    try: return struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    except Exception: return 0
def dec(v): return None if (v >> 62) & 1 else (v & 0xFFFFFFFF) | 0x100000000
def dstr(va, d=0):
    if d > 3 or not va: return None
    try:
        s = fixups.cfstring_at(va)
    except Exception:
        s = None
    if not s:
        s = cstr(va, 100)
    if s and len(s) >= 2 and all(32 <= ord(c) < 127 for c in s[:40]): return s
    return dstr(dec(qword(va)), d + 1)

# (1) command slot zone
L.append("[1] slot zone 0x1003d1540-0x1003d15e0:")
for va in range(0x1003d1540, 0x1003d15e0, 8):
    t = dstr(dec(qword(va)))
    if t: L.append(f"    {hex(va)}: '{t}'")
# (2) Session cfstrings
L.append("[2] cfstrings containing 'Session':")
for va, s in fixups.find_cfstrings("Session"):
    L.append(f"    {hex(va)}: '{s}'")
# (3) session getter stub0x100351a20 selector
def stub_sel(stub):
    # adrp x1, page; ldr x1,[x1,#imm] -> selref -> target -> cstr
    try:
        ins = next(iter(md.disasm(data[m.vm_to_off(stub):m.vm_to_off(stub)+4], stub)), None)
        if not ins or ins.mnemonic != "adrp": return None
        page = int(ins.op_str.split(",")[1].strip()[1:], 16)
        ins2 = next(iter(md.disasm(data[m.vm_to_off(stub+4):m.vm_to_off(stub+4)+4], stub+4)), None)
        if not ins2 or ins2.mnemonic != "ldr": return None
        imm = int(ins2.op_str.split("#")[1].split("]")[0], 16)
        sr = page + imm
        tgt = dec(qword(sr))
        return (hex(sr), cstr(tgt) if tgt else None)
    except Exception as e:
        return f"err {e}"
for st in (0x100351a20, 0x1003501c0, 0x1003511c0, 0x10034fae0, 0x10034faa0):
    L.append(f"[3] stub {hex(st)} selref/selector = {stub_sel(st)}")
# (4) find selrefs whose target cstring contains 'ession' -> candidates for session getters/setters
L.append("[4] selrefs -> selectors containing 'ession':")
for va in range(0x1003f8000, 0x100400000, 8):
    t = dec(qword(va))
    if not t: continue
    s = cstr(t, 80)
    if s and "ession" in s:
        L.append(f"    selref {hex(va)} -> '{s}'")
out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate42-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L: print(ln[:300])
