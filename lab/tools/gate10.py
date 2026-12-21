"""Gate decode round 10 — the two live walls, located by error-string xref.

W1  "Invalid IMEI/MEID."            -> raise site + the compare feeding it
                                        (token dict vs top-level record? which
                                        gestalt keys? AND/OR? NULL semantics)
W2  "Failed to verify account token signature."
                                     -> raise site + where the VERIFY KEY comes
                                        from (no-certs still fails => key is
                                        NOT from the record; trace x0 of
                                        lockcrypto_verify @0x100324a10)
W3  raw window around 0x100324a10    -> key provenance for lockcrypto_verify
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

def read_desc(va):
    s = read_cstr(va, 110)
    if s and len(s) > 3 and all(32 <= ord(c) < 127 for c in s):
        return s
    for off_in_struct in (16, 8, 0):
        p = dec(qword(va + off_in_struct))
        if p:
            s2 = read_cstr(p, 110)
            if s2 and len(s2) > 3 and all(32 <= ord(c) < 127 for c in s2):
                return f"[struct+{off_in_struct}] {s2}"
    return f"<unreadable: {s!r}>"

def read_cstr(va, limit=120):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def find_cstr(s: bytes):
    hits = []
    needle = s  # substring; these strings end with '.', no null anchor
    i = data.find(needle)
    while i != -1:
        va = off_to_vm(i)
        hits.append((i, va))
        i = data.find(needle, i + 1)
    return hits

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

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def window(start, end, title, step=4):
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
                    if 0x1003D1000 <= v < 0x1003D3000:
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
                    if 0x1003D1000 <= tgt < 0x1003D3000:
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
            nm = stub(int(ins.op_str.lstrip("#"), 16))
            if nm:
                ann = f"  ; {nm}"
        print(f"  {ins.address:#x}  {ins.mnemonic}\t{ins.op_str}{ann}")

def xrefs(target_va):
    """adrp+add / adr pairs in the whole image computing target_va."""
    hits = []
    # iterate all executable bytes via each segment with exec perms — simpler: scan whole file
    # decode linearly per 4-byte aligned offset (slow but bounded: only check adrp/adr)
    text_off = m.vm_to_off(0x100000000) if True else 0
    # scan every 4-byte offset in file, decode single insn
    n = len(data)
    for off in range(0, n - 4, 4):
        w = struct.unpack_from("<I", data, off)[0]
        # ADRP Xd: 1xx10000 immlo(2) 10000 immhi(19) Rd(5)  -> op 10000 => (w>>23)&0x1FF == 0b1000000? use mask
        if (w & 0x9F000000) == 0x90000000:  # ADRP
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= (1 << 21)
            va = off_to_vm(off)
            if va is None:
                continue
            page = va & ~0xFFF
            tgt = page + (imm << 12)
            # look ahead 1..4 insns for ADD (imm) Rd,Rn,#imm12 computing target
            for k in range(1, 6):
                o2 = off + 4 * k
                if o2 + 4 > n:
                    break
                w2 = struct.unpack_from("<I", data, o2)[0]
                if (w2 & 0xFFC00000) == 0x91000000:  # ADD Xd,Xn,#imm12
                    imm12 = (w2 >> 10) & 0xFFF
                    rn = (w2 >> 5) & 31
                    rd = w2 & 31
                    adrp_rd = w & 31
                    if rn == adrp_rd:
                        if tgt + imm12 == target_va:
                            va2 = off_to_vm(o2)
                            if va2:
                                hits.append(va2)
                    break  # only first ADD after adrp
        elif (w & 0x9F000000) == 0x10000000:  # ADR
            immlo = (w >> 29) & 3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= (1 << 21)
            va = off_to_vm(off)
            if va is None:
                continue
            if va + imm == target_va:
                hits.append(va)
    return sorted(set(hits))

TARGETS = [
    b"Invalid IMEI/MEID",
    b"Failed to verify account token signature",
    b"Failed to verify activation record certificate",
]

def structs_pointing_to(va):
    """qwords in data equal to va -> likely CFString const structs; return their VAs."""
    out = []
    needle = struct.pack("<Q", va)
    i = data.find(needle)
    while i != -1:
        sva = off_to_vm(i)
        if sva is not None:
            # CFString struct: pointer usually at +16 (or +8/+0 variants)
            out.extend([sva - 16, sva - 8, sva])
        i = data.find(needle, i + 1)
    return sorted(set(out))

for t in TARGETS:
    hits = find_cstr(t)
    print(f"\n## string {t!r}: " + ", ".join(
        f"off={h[0]:#x} va={h[1]:#x}" if h[1] else f"off={h[0]:#x} va=?" for h in hits))
    for off, va in hits:
        if va is None:
            continue
        cands = [va] + structs_pointing_to(va)
        seen = set()
        for cv in cands:
            for r in xrefs(cv):
                if r in seen:
                    continue
                seen.add(r)
                print(f"   xref {cv:#x} -> {r:#x}")
                window(max(r - 0x70, 0x100000000), r + 0x30,
                       f"raise-site for {t.decode()[:32]!r} (ref {cv:#x})")
        if not seen:
            print(f"   NO xrefs found for {va:#x} (+structs)")

window(0x1003248C0, 0x100324A60, "W3 lockcrypto_verify call region (x0 key source)")
window(0x1003247C4, 0x100324948, "W6 cert-x24 load before SecCertificateCopyKey")
window(0x100324A60, 0x100324BE0, "W7 between verify and UDC check")
window(0x1003245C0, 0x1003247C4, "W4b mainline before cold blocks (cert load?)")
window(0x100324BE0, 0x100324C70, "W5 NULL-key path 0x100324be8 + fail path 0x100324c48")

print("\n## error desc pointers seen in windows:")
for dva in (0x1003EC8E8, 0x1003F33E8, 0x1003F3428, 0x1003EC668,
            0x1003F3528, 0x1003ECB28, 0x1003F3548, 0x1003EC2A8,
            0x1003F2A8, 0x1003EC548, 0x1003F3608, 0x1003EC608):
    print(f"  {dva:#x}: {read_desc(dva)}")
