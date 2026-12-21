"""Find readers of FactoryActivated pool slot 0x1003d1350 (adrp->0x1003d1000 +
ldr/add #0x350) -> annotate enclosing functions. Also verify the cfstring content."""
import pathlib, struct, sys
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
    if (v >> 62) & 1:
        return None
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

# 1. verify cfstring struct at 0x1003f3888 content
CF = 0x1003F3888
qs = [qword(CF + i * 8) for i in range(4)]
print(f'cfstring struct @ {CF:#x}: {[hex(q) for q in qs]}')
for q in qs:
    p = dec(q)
    if p:
        s = read_cstr(p, 120)
        if s:
            print(f'  -> cstring {p:#x}: {s!r}')

# 2. slot content
SLOT = 0x1003d1350
sv = qword(SLOT)
print(f'slot {SLOT:#x} = {sv:#x} -> {dec(sv):#x}' if dec(sv) else f'slot {SLOT:#x} = {sv:#x} (bind)')

# 3. scan for readers: adrp page(0x1003d1000) then ldr/add with imm0x350
HITS = []
o0 = m.vm_to_off(TEXT)
for off4 in range(0, 0x3D0000 - 4, 4):
    w = struct.unpack_from("<I", data, o0 + off4)[0]
    if (w & 0x9F000000) != 0x90000000:
        continue
    rd = w & 0x1F
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    page = ((TEXT + off4) & ~0xFFF) + (imm << 12)
    if page != 0x1003D1000:
        continue
    va = TEXT + off4
    for k in range(1, 6):
        a = va + 4 * k
        if a >= TEXT + 0x3D0000:
            break
        w2 = struct.unpack_from("<I", data, m.vm_to_off(a))[0]
        # add imm
        if (w2 & 0xFFC00000) == 0x91000000 and (w2 & 0x1F) == rd:
            imm12 = (w2 >> 10) & 0xFFF
            if (w2 >> 22) & 1:
                imm12 <<= 12
            if page + imm12 == SLOT:
                HITS.append(('add', va, a, rd))
            break
        # ldr unsigned offset
        if (w2 & 0xFFC00000) == 0xF9400000 and (w2 & 0x1F) == rd:
            off12 = ((w2 >> 10) & 0xFFF) << 3
            if page + off12 == SLOT:
                HITS.append(('ldr', va, a, rd))
            break
        # ldrb/ldrb? unlikely for pointer; also adrp used via movk? stop at branch
        if (w2 & 0xFC000000) in (0x94000000, 0x14000000):
            break

print(f'\nreaders: {len(HITS)}')
for kind, ad, use, rd in HITS:
    print(f'  {kind} @ {use:#x} (adrp {ad:#x}, x{rd})')

def find_start(anchor, maxback=0x9000):
    for back in range(0, maxback, 4):
        va = anchor - back
        if data[m.vm_to_off(va):m.vm_to_off(va) + 4] == b"\x7f\x23\x03\xd5":
            return va
    return None

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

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
                    v_ = b_ + (int(imm_s, 16) if imm_s[:2] == "0x" else int(imm_s))
                    regs[p[0]] = v_
                    s = read_cstr(v_, 90)
                    if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; str {s!r}"
                    else:
                        pv = dec(qword(v_))
                        if pv:
                            s2 = read_cstr(pv, 90)
                            if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                ann = f"  ; cfstr {s2!r}"
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur", "ldrb"):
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
                            if ins.mnemonic == "ldrb":
                                regs[p[0]] = data[m.vm_to_off(tgt)]
                                ann = f"  ; byte={regs[p[0]]}"
                            else:
                                pv = dec(qword(tgt))
                                if pv:
                                    s2 = read_cstr(pv, 90)
                                    if s2 and len(s2) > 2 and all(32 <= ord(c) < 127 for c in s2):
                                        ann = f"  ; = {s2!r}"
                                        regs[p[0]] = pv
                                    else:
                                        regs[p[0]] = None
                                else:
                                    # maybe raw value (int static)
                                    raw = qword(tgt)
                                    regs[p[0]] = None
                                    ann = f"  ; static {tgt:#x} = {raw:#x}"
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

seen = set()
for kind, ad, use, rd in HITS:
    fs = find_start(use)
    if fs in seen:
        continue
    seen.add(fs)
    start_ = max(fs, use - 0x80) if fs else use - 0x80
    end_ = min(max(use + 0x180, start_ + 0x100), start_ + 0x800)
    annotate(start_, end_,
             f"FactoryActivated slot reader (func {fs and hex(fs)})", mark_addrs=(use,))
