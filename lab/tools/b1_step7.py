"""b1_step7 -- THE SINK: 24B156 unvalidated body vs 27.3 validated body.

  [A] window 24B156 block invoke 0x1000a137c (real body of
      addOrUpdateAdHocPairedIdentity:) head 0x280
  [B] scan that body for cmp/movz #0x10/#0x20 -- validation present?
  [C] stub-decode every bl target in the body -> import/selector names
  [D] 27.3 error paths 0x1000a1f78 / 0x1000a1fc8 + rest of validated body
      0x1000a1d40..0x1000a1f78
  [E] __objc_catlist scan (category methods were NOT covered by b1_step6)
      for adhocpaired/irk/edpk selectors, both bins

Usage: python lab/tools/b1_step7.py
Evidence: lab/logs/b1-step7.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import macho_tool as M  # noqa: E402

LAB = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab")
BINS = {
    "24": LAB / "pulled" / "24B156-remote" / "24B156__iPhone13,2_3"
         / "usr" / "libexec" / "rapportd",
    "27": LAB / "pulled" / "27.3-remote" / "24C69__iPhone13,2_3"
         / "usr" / "libexec" / "rapportd",
}
BASE = 0x100000000
NEEDLES = ("adhocpaired", "deviceirkdata", "edpkdata", "edskdata")

md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []


# ---------- generic per-binary fixups resolver ----------
class Bin:
    def __init__(self, path):
        self.path = path
        self.raw = path.read_bytes()
        raw = self.raw
        ncmds = struct.unpack_from("<I", raw, 16)[0]
        self.segs = []
        chain = None
        off = 32
        for _ in range(ncmds):
            cmd, sz = struct.unpack_from("<II", raw, off)
            if cmd == 0x19:
                nm = raw[off + 8:off + 24].split(b"\0")[0].decode()
                vm, vs, fo, fs = struct.unpack_from("<QQQQ", raw, off + 24)
                self.segs.append((nm, vm, vs, fo, fs))
            elif cmd == 0x80000034:
                _c, _s, dataoff, datasize = struct.unpack_from("<IIII", raw, off)
                chain = dataoff
            off += sz
        self.chain = chain
        (ver, starts_off, imports_off, symbols_off,
         imports_count, imports_format, symbols_format) = struct.unpack_from(
            "<IIIIIII", raw, chain)
        base = chain

        def sym(noff):
            p = base + symbols_off + noff
            e = raw.find(b"\0", p)
            return raw[p:e].decode("utf-8", "replace")

        self.imports = {}
        for i in range(imports_count):
            if imports_format == 1:
                lo = struct.unpack_from("<I", raw, base + imports_off + i * 4)[0]
                noff = lo >> 9
            elif imports_format == 2:
                lo = struct.unpack_from("<I", raw, base + imports_off + i * 8)[0]
                noff = lo >> 9
            else:
                lo = struct.unpack_from("<Q", raw, base + imports_off + i * 16)[0]
                noff = lo >> 32
            self.imports[i] = sym(noff)
        seg_count = struct.unpack_from("<I", raw, base + starts_off)[0]
        self.seg_info = {}
        for i in range(seg_count):
            so = struct.unpack_from("<I", raw, base + starts_off + 4 + i * 4)[0]
            if so == 0:
                continue
            p = base + starts_off + so
            size, page_size, pf = struct.unpack_from("<IHH", raw, p)
            seg_off = struct.unpack_from("<Q", raw, p + 8)[0]
            pc = struct.unpack_from("<H", raw, p + 20)[0]
            self.seg_info[i] = dict(seg_off=seg_off, fmt=pf, pages=pc)
        self._m = M.MachO(str(path))

    def va2off(self, va):
        for _n, vm, vs, fo, fs in self.segs:
            if vm <= va < vm + vs and va - vm < fs:
                return fo + (va - vm)
        return None

    def read(self, va, n):
        o = self.va2off(va)
        if o is None:
            return b""
        return self.raw[o:o + n]

    def cstr(self, va, n=300):
        b = self.read(va, n)
        return b.split(b"\0")[0].decode("utf-8", "replace")

    def slot_info(self, va):
        o = self.va2off(va)
        if o is None:
            return None
        q = struct.unpack_from("<Q", self.raw, o)[0]
        auth = (q >> 63) & 1
        bind = (q >> 62) & 1
        if bind:
            return ("bind", self.imports.get(q & 0xFFFF, "?"))
        if auth:
            tgt = (q & 0xFFFFFFFF) + BASE
            return ("auth", tgt)
        tgt = q & 0x7FFFFFFFFFF
        if tgt < BASE:
            tgt += BASE
        return ("rebase", tgt)


def fn_bounds(b: Bin, va: int, span: int = 0x4000) -> tuple[int, int]:
    """find pacibsp start (walk back) and next pacibsp (walk fwd)."""
    start = va
    for a in range(va, va - span, -4):
        w = b.read(a, 4)
        if w == b"\x7f\xd5\x03\xd5":  # pacibsp
            start = a
            break
    end = va + span
    for a in range(va + 4, va + span, 4):
        w = b.read(a, 4)
        if w == b"\x7f\xd5\x03\xd5":
            end = a
            break
    return start, end


def window(b: Bin, va0: int, va1: int, title: str, marks: tuple = ()) -> list[str]:
    out = ["", title]
    blob = b.read(va0, va1 - va0)
    adrp: dict = {}
    for ins in md.disasm(blob, va0):
        if ins.address >= va1:
            break
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            t = adrp[ops[1]] + int(ops[2][1:], 16)
            adrp[ops[0]] = t
            s = b.cstr(t)
            if s and all(32 <= ord(c) < 127 for c in s):
                note = "  ; -> %s %r" % (hex(t), s[:60])
            else:
                note = "  ; -> %s" % hex(t)
        elif ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                note = "  ; -> %s %s" % (hex(t), stub_name(b, t))
            except ValueError:
                pass
        mark = " <== MARK" if ins.address in marks else ""
        out.append("    %s: %s %s%s%s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, note, mark))
    return out


def stub_name(b: Bin, t: int) -> str:
    """decode an auth-stub / objc-stub at t -> import or selector name."""
    blob = b.read(t, 0x30)
    adrp: dict = {}
    imp = ""
    sel = ""
    for ins in md.disasm(blob, t):
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "ldr" and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            if parts[0] in adrp:
                off = int(parts[1].lstrip("#"), 0) if len(parts) >= 2 and \
                    parts[1].startswith("#") else 0
                cell = adrp[parts[0]] + off
                si = b.slot_info(cell)
                if si and si[0] == "bind":
                    imp = si[1]
                elif si and si[0] in ("auth", "rebase"):
                    s = b.cstr(si[1])
                    if s and all(32 <= ord(c) < 127 for c in s):
                        sel = s
    if imp:
        return imp
    if sel:
        return "sel:%s" % sel
    # direct bl into __text?
    if 0x100000000 <= t < 0x100300000:
        w = b.read(t, 4)
        if w == b"\x7f\xd5\x03\xd5":
            return "fn@%s" % hex(t)
        return "text@%s" % hex(t)
    return "?"


def scan_consts(b: Bin, va0: int, va1: int, want: set) -> list[str]:
    out = []
    blob = b.read(va0, va1 - va0)
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        # MOVZ Rd,#imm16 (32/64) hw=0
        if (w & 0xFF800000) in (0x52800000, 0xD2800000) and ((w >> 21) & 3) == 0:
            imm = (w >> 5) & 0xFFFF
            if imm in want:
                out.append("%s: MOVZ w%d,#0x%x" % (hex(va0 + off), w & 0x1F, imm))
        # CMP Wd,#imm12 (unsigned) 0x7100001f family: cmp wN,#imm
        if (w & 0xFF00001F) == 0x7100001F:
            imm = (w >> 10) & 0xFFF
            sh = (w >> 22) & 3
            if sh == 0 and imm in want:
                out.append("%s: CMP w%d,#0x%x" % (hex(va0 + off), (w >> 5) & 0x1F, imm))
        # CMP Xd,#imm12 0xF100001F
        if (w & 0xFF00001F) == 0xF100001F:
            imm = (w >> 10) & 0xFFF
            sh = (w >> 22) & 3
            if sh == 0 and imm in want:
                out.append("%s: CMP x%d,#0x%x" % (hex(va0 + off), (w >> 5) & 0x1F, imm))
    return out


def main() -> int:
    b24 = Bin(BINS["24"])
    b27 = Bin(BINS["27"])

    # [A] 24B156 real body (block invoke)
    body = 0x1000A137C
    s, e = fn_bounds(b24, body)
    L.append("=== b1_step7 ===")
    L.append("[A] 24B156 body fn bounds: 0x%x..0x%x (size 0x%x)" % (s, e, e - s))
    L.extend(window(b24, body, body + 0x280,
                    "[A] 24B156 UNVALIDATED body @0x%x head 0x280:" % body,
                    marks=(body,)))

    # [B] validation-constant scan over whole body fn
    L.append("")
    L.append("[B] CMP/MOVZ #0x10/#0x20/#0xf in body fn 0x%x..0x%x:" % (s, e))
    hits = scan_consts(b24, s, e, {0x10, 0x20, 0xF})
    L.append("    %d hits" % len(hits))
    for h in hits:
        L.append("      %s" % h)

    # [C] bl stub decode in body head
    L.append("")
    L.append("[C] bl targets in body head (0x%x..0x%x):" % (body, body + 0x280))
    blob = b24.read(body, 0x280)
    seen = []
    for ins in md.disasm(blob, body):
        if ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
            except ValueError:
                continue
            if t not in seen:
                seen.append(t)
                L.append("    %s: bl %s -> %s" % (hex(ins.address), hex(t),
                                                  stub_name(b24, t)))

    # [D] 27.3 error paths + rest of validated body
    L.extend(window(b27, 0x1000A1D40, 0x1000A1E40,
                    "[D1] 27.3 validated body mid 0x1000a1d40..0x1000a1e40:"))
    L.extend(window(b27, 0x1000A1F78, 0x1000A1FE8,
                    "[D2] 27.3 error path 0x1000a1f78 (len!=0x10):"))
    L.extend(window(b27, 0x1000A1FC8, 0x1000A2030,
                    "[D3] 27.3 error path 0x1000a1fc8 (len!=0x20):"))

    # [E] category scan
    for tag, b in (("24", b24), ("27", b27)):
        m = b._m
        cat = next((s2 for s2 in m.sections if s2["name"] == "__objc_catlist"),
                   None)
        L.append("")
        L.append("[E] %s catlist scan:" % tag)
        if not cat:
            L.append("    no catlist")
            continue
        raw = b.read(cat["addr"], cat["size"])
        for i in range(0, len(raw) - 7, 8):
            q = struct.unpack_from("<Q", raw, i)[0]
            cva = (q & 0xFFFFFFFF) + BASE
            nm = b.cstr(struct.unpack("<Q", b.read(cva, 8))[0] + BASE) \
                if b.read(cva, 8) else "?"
            clsq = struct.unpack("<Q", b.read(cva + 8, 8) or b"\0" * 8)[0]
            cls = (clsq & 0xFFFFFFFF) + BASE
            clsname = "?"
            if b.read(cls + 0x20, 8):
                ro = (struct.unpack("<Q", b.read(cls + 0x20, 8))[0]
                      & 0xFFFFFFFF) + BASE
                nq = struct.unpack("<Q", b.read(ro + 0x18, 8) or b"\0" * 8)[0]
                clsname = b.cstr((nq & 0xFFFFFFFF) + BASE)
            L.append("    cat %r on %s @0x%x" % (nm, clsname, cva))
            for fld, lbl in ((0x10, "inst"), (0x18, "class")):
                mlq = struct.unpack("<Q", b.read(cva + fld, 8) or b"\0" * 8)[0]
                if mlq == 0:
                    continue
                ml = (mlq & 0xFFFFFFFF) + BASE
                hdr = b.read(ml, 8)
                if len(hdr) < 8:
                    continue
                flags, cnt = struct.unpack("<II", hdr)
                ent = ml + 8
                for j in range(min(cnt, 500)):
                    if flags & 0x80000000:
                        e = b.read(ent + j * 12, 12)
                        if len(e) < 12:
                            break
                        no, to, io = struct.unpack("<iii", e)
                        loc = ent + j * 12 + no
                        qq = struct.unpack("<Q", b.read(loc, 8) or b"\0" * 8)[0]
                        sel = b.cstr((qq & 0xFFFFFFFF) + BASE) or \
                            b.cstr(loc)
                        imp = ent + j * 12 + 8 + io
                    else:
                        e = b.read(ent + j * 24, 24)
                        if len(e) < 24:
                            break
                        sp, tp, ip = struct.unpack("<QQQ", e)
                        sel = b.cstr((sp & 0xFFFFFFFF) + BASE)
                        imp = (ip & 0xFFFFFFFF) + BASE
                    if any(nd in sel.lower() for nd in NEEDLES):
                        L.append("      %s -[%s %s] imp=0x%x"
                                 % (lbl, clsname, sel, imp))
                        if tag == "24" and "adhocpaired" in sel.lower():
                            L.extend(window(b, imp, imp + 0x120,
                                            "      [E-win] 24B156 cat imp "
                                            "0x%x:" % imp, marks=(imp,)))

    outp = LAB / "logs" / "b1-step7.txt"
    outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
    print("\n".join(L))
    print("\nSAVED %d lines -> %s" % (len(L), outp))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
