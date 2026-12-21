"""gate15 — (a) what value gets injected as UseFactoryCertificates on retry,
(b) who creates the 'with factory certificates' wrapper.

(a) find all STR to globals 0x1003fb190 / 0x1003fb198 (NSNumber @YES/@NO
    singletons are stored once) -> decode the store site.
(b) find the C-string 'with factory certificates' -> its CFString struct ->
    adrp/add refs -> enclosing function (our path's wrapper creator).
"""
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def off_to_vm(off):
    for s in m.segments:
        fo, fs, va = s.get("fileoff"), s.get("filesize"), s.get("vmaddr")
        if fo is None or fs is None or va is None:
            continue
        if fo <= off < fo + fs:
            return va + (off - fo)
    return None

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

text = None
for s in m.segments:
    if (s.get("vmaddr") or 0) >= 0x100000000 and s.get("filesize"):
        text = s
        break
t_va, t_fo, t_sz = text["vmaddr"], text["fileoff"], text["filesize"]
blob = data[t_fo:t_fo + t_sz]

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
                    else:
                        s = read_cstr(v, 80)
                        if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; str {s!r}"
                except Exception:
                    regs[p[0]] = None
            else:
                regs[p[0]] = None
        elif ins.mnemonic in ("ldr", "ldur") and "[" in ins.op_str:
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
                    if 0x1003D1000 <= tgt < 0x1003D4000:
                        nm = resolve_slot(tgt)
                        if nm:
                            ann = f"  ; slot '{nm}'"
                    pv = dec(qword(tgt))
                    if pv:
                        s = read_cstr(pv, 80)
                        if s and len(s) > 2 and all(32 <= ord(c) < 127 for c in s):
                            ann = f"  ; = {s!r}"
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

# (a) stores to 0x1003fb190 / 0x1003fb198
print("## (a) STR/STP to globals 0x1003fb190 / 0x1003fb198")
hits = []
for off in range(0, len(blob) - 4, 4):
    w = struct.unpack_from("<I", blob, off)[0]
    # STR (imm) 64-bit: 11 111 0 00 00 imm12 Rn Rt  -> mask 0xFFC00000 == 0xF9000000
    if (w & 0xFFC00000) == 0xF9000000:
        imm12 = ((w >> 10) & 0xFFF) << 3
        rn, rt = (w >> 5) & 31, w & 31
        # resolve adrp page for rn within prior 8 insns
        page = None
        for k in range(1, 9):
            o2 = off - 4 * k
            if o2 < 0:
                break
            w2 = struct.unpack_from("<I", blob, o2)[0]
            if (w2 & 0x9F000000) == 0x90000000 and (w2 & 31) == rn:
                immlo = (w2 >> 29) & 3
                immhi = (w2 >> 5) & 0x7FFFF
                imm = (immhi << 2) | immlo
                if imm & (1 << 20):
                    imm -= (1 << 21)
                page = ((t_va + o2) & ~0xFFF) + (imm << 12)
                break
        if page is None:
            continue
        tgt = page + imm12
        if tgt in (0x1003FB190, 0x1003FB198):
            hits.append((t_va + off, tgt, rt))
for h, tgt, rt in hits:
    print(f"  store {h:#x} -> {tgt:#x} (rt=w{rt})")
    window(max(h - 0x50, t_va), h + 0x20, f"store site for {tgt:#x}")

# (b) 'with factory certificates'
print("\n## (b) 'with factory certificates' string + refs")
needle = b"with factory certificates"
i = data.find(needle)
while i != -1:
    va = off_to_vm(i)
    print(f"  str off={i:#x} va={va}")
    if va:
        pk = struct.pack("<Q", va)
        j = data.find(pk)
        while j != -1:
            pv = off_to_vm(j)
            print(f"    ptr at off={j:#x} va={pv}")
            # CFString struct base candidates
            for base in (pv - 16, pv - 8, pv):
                pk2 = struct.pack("<Q", base)
                k = data.find(pk2)
                while k != -1:
                    kv = off_to_vm(k)
                    if kv and 0x1003EC000 <= kv < 0x1003F4000:
                        print(f"      cfstr struct va={kv:#x} (ptr off={k:#x})")
                        # adrp/add refs to kv
                        page, imm12 = kv & ~0xFFF, kv & 0xFFF
                        for off in range(0, len(blob) - 4, 4):
                            w = struct.unpack_from("<I", blob, off)[0]
                            if (w & 0x9F000000) == 0x90000000:
                                immlo = (w >> 29) & 3
                                immhi = (w >> 5) & 0x7FFFF
                                imm = (immhi << 2) | immlo
                                if imm & (1 << 20):
                                    imm -= (1 << 21)
                                ppage = (t_va + off) & ~0xFFF
                                if ppage + (imm << 12) == page:
                                    for k2 in range(1, 5):
                                        o2 = off + 4 * k2
                                        if o2 + 4 > len(blob):
                                            break
                                        w2 = struct.unpack_from("<I", blob, o2)[0]
                                        if (w2 & 0xFFC00000) == 0x91000000:
                                            i12 = (w2 >> 10) & 0xFFF
                                            rn, rd = (w2 >> 5) & 31, w2 & 31
                                            if rn == (w & 31) and i12 == imm12:
                                                print(f"        ref {t_va + off:#x}/{t_va + o2:#x}")
                                                window(max(t_va + off - 0x60, t_va),
                                                       t_va + o2 + 0x40,
                                                       f"factory-wrapper site ({kv:#x})")
                                                break
                                        break
                    k = data.find(pk2, k + 1)
            j = data.find(pk, j + 1)
    i = data.find(needle, i + 1)
