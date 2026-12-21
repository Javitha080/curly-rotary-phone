"""gate60 — window the single caller of _mbdz5ztWyQD (0x10032a1e4) and related

[1] window enclosing fn of 0x10032a1e4 (the ARS verify call site) — wide
[2] window enclosing fn of lockcrypto_verify caller 0x100324a10
[3] window enclosing fn of fn2 caller 0x100328d84
[4] find qword data refs to wrapper addrs (jump table entries)
"""
import pathlib, struct, sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M, capstone, fixups

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN)); data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN); md.skipdata = True
L = []

def u32(va):
    try: return struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    except Exception: return 0
def qword(va):
    try: return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception: return 0
def dec(v): return None if (v >> 62) & 1 else (v & 0xFFFFFFFF) | 0x100000000
def cstr(va, n=140):
    try:
        o = m.vm_to_off(va); e = data.index(b"\x00", o); return data[o:e][:n].decode("utf-8", "replace")
    except Exception: return ""
def adrp_page(w, pc):
    if (w & 0x9F000000) != 0x90000000: return None
    rd = w & 0x1F
    immhi = (w >> 5) & 0x7FFFF
    immlo = (w >> 29) & 0x3
    imm = (immhi << 2) | immlo
    if imm & 0x100000: imm -= 0x200000
    return rd, (pc & ~0xFFF) + (imm << 12)
def enclosing_fn(site, back=0x8000):
    va = site
    while va > site - back:
        w = u32(va)
        if w in (0xD503233F, 0xD503237F):
            return va
        va -= 4
    return None
def dstr_cfs(v):
    try:
        s = fixups.cfstring_at(v)
        if s: return s
    except Exception: pass
    s = cstr(v, 70)
    if s and all(32 <= ord(c) < 127 for c in s[:40]) and len(s) > 2: return s
    return None
GB = dict(fixups.got_binds())

def win(label, a, b):
    L.append(f"\n--- {label} {hex(a)}-{hex(b)}")
    off = m.vm_to_off(a); va = a; regs = {}
    while va < b:
        try:
            ins = next(iter(md.disasm(data[off:off+4], va)), None)
            if not ins: va += 4; off += 4; continue
            s = f"{ins.mnemonic} {ins.op_str}"; ops = [o.strip() for o in ins.op_str.split(",")]
            mn = ins.mnemonic
            if mn in ("adrp", "adr") and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            if mn == "add" and len(ops) > 2 and ops[2].startswith("#0x") and ops[0] in regs:
                v = regs[ops[0]] + int(ops[2][1:], 16); s += f"  ; {hex(v)}"
                t = dstr_cfs(v)
                if t: s += f" '{t}'"
            if mn in ("cmp", "subs") and len(ops) > 1 and ops[1].startswith("#"):
                try:
                    imm = int(ops[1][1:], 16)
                    if imm in (0x21, 0x41, 0x55, 33, 65, 85, 0x38, 56, 0x40, 64, 0x100, 256, 0x120, 288, 0x200, 512, 0xfc00, 64512, 0x400, 1024, 0x1000, 4096, 0x12d, 301, 0x97, 151, 0x1f, 31):
                        s += f"  ; LEN? {imm}"
                except Exception: pass
            if mn == "ldr" and "#0x" in ins.op_str and len(ops) > 1:
                try:
                    base = ops[1].split("[")[1].split(",")[0].strip()
                    imm = int(ops[1].split("#")[1].split("]")[0], 16)
                    if base in regs:
                        slot = regs[base] + imm; s += f"  ; [{hex(slot)}]"
                        nm = GB.get(slot)
                        if nm: s += f" import:{nm}"
                        else:
                            d = dec(qword(slot))
                            if d:
                                t = dstr_cfs(d)
                                if t: s += f" -> '{t}'"
                                # also check if it points to a wrapper
                                if d in (0x100341e34, 0x100342038, 0x100342314, 0x1002e8e7c, 0x100340d54, 0x100340ea8, 0x1003413b8, 0x100342604, 0x10034279c, 0x10033eee0):
                                    s += f"  <== WRAPPER"
                except Exception: pass
            if mn == "ldr" and not ins.op_str.startswith("x") is False and "#0x" not in ins.op_str and "[" in ins.op_str:
                pass
            if mn.startswith("b") and "#" in ins.op_str and mn != "bl":
                s += f"  -> {ins.op_str.split('#')[-1]}"
            if mn == "bl":
                s += f"  ; {ins.op_str}"
            L.append(f"  {hex(va)}: {s}")
        except Exception as ex:
            L.append(f"  {hex(va)}: <{ex}>")
        va += 4; off += 4

# [1] caller of _mbdz5ztWyQD
site = 0x10032a1e4
fn = enclosing_fn(site)
L.append(f"[1] _mbdz5ztWyQD caller site {hex(site)} enclosing_fn={hex(fn) if fn else '?'}")
if fn:
    win("[1] verify call-site fn", fn, min(fn + 0x600, site + 0x100))

# [2] lockcrypto_verify caller
site2 = 0x100324a10
fn2 = enclosing_fn(site2)
L.append(f"\n[2] lockcrypto_verify caller {hex(site2)} fn={hex(fn2) if fn2 else '?'}")
if fn2:
    win("[2] lockcrypto_verify call-site", max(fn2, site2 - 0x140), site2 + 0x80)

# [3] fn2 caller
site3 = 0x100328d84
fn3 = enclosing_fn(site3)
L.append(f"\n[3] fn2 caller {hex(site3)} fn={hex(fn3) if fn3 else '?'}")
if fn3:
    win("[3] fn2 call-site", max(fn3, site3 - 0x80), site3 + 0x60)

# [4] data refs to wrappers (qword scan in data segments)
L.append("\n[4] qword refs to wrappers:")
for waddr in (0x100341e34, 0x100342038, 0x100342314, 0x1002e8e7c, 0x100340d54, 0x100340ea8, 0x1003413b8, 0x10033eee0, 0x100342604, 0x10034279c):
    hits = []
    for seg in m.segments:
        if seg["filesize"] > 0x2000000: continue
        start = seg["vmaddr"]; end = start + seg["filesize"]
        va = start
        while va < end:
            try:
                if qword(va) == waddr:
                    hits.append(va)
            except Exception:
                pass
            va += 8
    L.append(f"    {hex(waddr)}: {[hex(h) for h in hits][:12]}")

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate60-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    if ln.startswith("["):
        print(ln[:400])
