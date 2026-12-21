"""b1_step8 -- B1 sink verdict: correct fn bounds + SUBS/CMP scan + stub decode.

[0] pacibsp byte assert + raw dump of ambiguous stubs (24B156)
[1] pacibsp maps 24/27 in the AdHoc region (FIXED bytes 7F 23 03 D5)
[2] RPIdentityDaemon full method dump (both bins) -> name region fns
[3] 24B156 body 0x1000a137c..next-pacibsp: MOVZ/CMP/SUBS #0x10/#0x20/#0xf
[4] window2 full 24B156 body with proper stub decode (objc sel + auth imp)
[5] 27.3 _addOrUpdate fn bounds + same const scan (expect 2 cmps only)
[6] fn containing 0x1000a4c14 (24B156) + window 0x1000a4be0..0x1000a4d20
[7] 24B156 RPPeopleDaemon addOrUpdateAdHocPairedIdentity:error: 0x1000d8224
    + type-0xf gate 0x1000d7c90 region: const scan (layer 2)

Usage: python lab/tools/b1_step8.py
Evidence: lab/logs/b1-step8.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402

LAB = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab")
BINS = {
    "24": LAB / "pulled" / "24B156-remote" / "24B156__iPhone13,2_3"
         / "usr" / "libexec" / "rapportd",
    "27": LAB / "pulled" / "27.3-remote" / "24C69__iPhone13,2_3"
         / "usr" / "libexec" / "rapportd",
}
BASE = 0x100000000
PACIBSP = b"\x7f\x23\x03\xd5"   # LE bytes of 0xD503237F
WANT = {0x10, 0x20, 0xF}

md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []


class Bin:
    def __init__(self, path):
        self.path = path
        raw = self.raw = path.read_bytes()
        ncmds = struct.unpack_from("<I", raw, 16)[0]
        self.segs, self.sections = [], {}
        chain = None
        off = 32
        for _ in range(ncmds):
            cmd, sz = struct.unpack_from("<II", raw, off)
            if cmd == 0x19:
                nm = raw[off + 8:off + 24].split(b"\0")[0].decode()
                vm, vs, fo, fs = struct.unpack_from("<QQQQ", raw, off + 24)
                self.segs.append((nm, vm, vs, fo, fs))
                nsect = struct.unpack_from("<I", raw, off + 64)[0]
                so = off + 72
                for _s in range(nsect):
                    sn = raw[so:so + 16].split(b"\0")[0].decode()
                    addr, size = struct.unpack_from("<QQ", raw, so + 32)
                    self.sections[sn] = (addr, size)
                    so += 80
            elif cmd == 0x80000034:
                chain = struct.unpack_from("<I", raw, off + 8)[0]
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
        if (q >> 62) & 1:
            return ("bind", self.imports.get(q & 0xFFFF, "?"))
        if (q >> 63) & 1:
            return ("auth", (q & 0xFFFFFFFF) + BASE)
        tgt = q & 0x7FFFFFFFFFF
        if tgt < BASE:
            tgt += BASE
        return ("rebase", tgt)


def pac_map(b, va0, va1):
    return [va for va in range(va0, va1, 4) if b.read(va, 4) == PACIBSP]


def fn_next(b, va, span=0x8000):
    for a in range(va + 4, va + span, 4):
        if b.read(a, 4) == PACIBSP:
            return a
    return va + span


def fn_prev(b, va, span=0x8000):
    for a in range(va, va - span, -4):
        if b.read(a, 4) == PACIBSP:
            return a
    return va - span


def decode_stub(b, t):
    """objc stub -> selector name; auth stub -> import name."""
    blob = b.read(t, 0x30)
    page: dict = {}
    sel = imp = ""
    for ins in md.disasm(blob, t):
        ops = [x.strip() for x in ins.op_str.split(",")]
        m = ins.mnemonic
        if m == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            page[ops[0]] = (int(ops[1][1:], 16), ins.address)
        elif m == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[1] in page:
            page[ops[0]] = (page[ops[1]][0] + int(ops[2][1:], 16),
                            page[ops[1]][1])
        elif m == "ldr" and "[" in ins.op_str:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            if parts[0] in page:
                off = int(parts[1].lstrip("#"), 0) if len(parts) >= 2 and \
                    parts[1].startswith("#") else 0
                cell = page[parts[0]][0] + off
                si = b.slot_info(cell)
                if si and si[0] == "bind" and not imp:
                    imp = si[1]
                elif si and si[0] in ("auth", "rebase") and not sel:
                    s = b.cstr(si[1])
                    if s and len(s) >= 2 and all(32 <= ord(c) < 127
                                                 for c in s):
                        sel = s
        elif m in ("b", "ret", "braa", "br"):
            break
    return sel or imp or "?"


def window2(b, va0, va1, title, marks=()):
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
        elif ins.mnemonic in ("bl", "b"):
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                note = "  ; -> %s %s" % (hex(t), decode_stub(b, t))
            except ValueError:
                pass
        mark = " <== MARK" if ins.address in marks else ""
        out.append("    %s: %s %s%s%s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, note, mark))
    return out


def const_scan(b, va0, va1, title):
    out = ["", title]
    blob = b.read(va0, va1 - va0)
    hits = 0
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        va = va0 + off
        if (w & 0xFF800000) in (0x52800000, 0xD2800000) and \
                ((w >> 21) & 3) == 0 and ((w >> 5) & 0xFFFF) in WANT:
            out.append("    %s: MOVZ w%d,#0x%x" % (
                hex(va), w & 0x1F, (w >> 5) & 0xFFFF))
            hits += 1
        for mask, base_, lbl in ((0x71000000, 0x71000000, "W"),
                                 (0xF1000000, 0xF1000000, "X"),
                                 (0x51000000, 0x51000000, "SUBW"),
                                 (0xD1000000, 0xD1000000, "SUBX")):
            if (w & 0xFFC00000) == base_ and ((w >> 22) & 3) == 0:
                imm = (w >> 10) & 0xFFF
                if imm in WANT:
                    rd = w & 0x1F
                    kind = "CMP" if (lbl in ("W", "X") and rd == 31) else \
                        ("SUBS" if lbl in ("W", "X") else "SUB")
                    out.append("    %s: %s%s %d,#0x%x" % (
                        hex(va), kind, lbl if kind != "CMP" else "",
                        (w >> 5) & 0x1F, imm))
                    hits += 1
                break
    if not hits:
        out.append("    (no hits)")
    return out


def dump_methods(b, clsname_want):
    """all methods of a class: [(selector, imp)] via classlist."""
    addr, size = b.sections["__objc_classlist"]
    res = []
    for i in range(0, size, 8):
        q = struct.unpack_from("<Q", b.read(addr + i, 8))[0]
        cls = (q & 0xFFFFFFFF) + BASE
        ro = (struct.unpack_from("<Q", b.read(cls + 0x20, 8) or b"\0" * 8)[0]
              & 0xFFFFFFFF) + BASE
        nq = struct.unpack_from("<Q", b.read(ro + 0x18, 8) or b"\0" * 8)[0]
        nm = b.cstr((nq & 0xFFFFFFFF) + BASE)
        if nm != clsname_want:
            continue
        mlq = struct.unpack_from("<Q", b.read(ro + 0x20, 8) or b"\0" * 8)[0]
        if not mlq:
            continue
        ml = (mlq & 0xFFFFFFFF) + BASE
        hdr = b.read(ml, 8)
        if len(hdr) < 8:
            continue
        flags, cnt = struct.unpack("<II", hdr)
        ent = ml + 8
        for j in range(cnt):
            if flags & 0x80000000:
                e = b.read(ent + j * 12, 12)
                if len(e) < 12:
                    break
                no, _to, io = struct.unpack("<iii", e)
                loc = ent + j * 12 + no
                qq = struct.unpack_from("<Q", b.read(loc, 8) or b"\0" * 8)[0]
                sel = b.cstr((qq & 0xFFFFFFFF) + BASE) or "?"
                imp = ent + j * 12 + 8 + io
            else:
                e = b.read(ent + j * 24, 24)
                if len(e) < 24:
                    break
                sp, _tp, ip = struct.unpack("<QQQ", e)
                sel = b.cstr((sp & 0xFFFFFFFF) + BASE) or "?"
                imp = (ip & 0xFFFFFFFF) + BASE
            res.append((sel, imp))
    return res


def raw_dump(b, va, n, tag):
    L.append("")
    L.append("[0] raw %s @%s:" % (tag, hex(va)))
    blob = b.read(va, n)
    L.append("    bytes: %s" % blob[:n].hex())
    for ins in md.disasm(blob, va):
        L.append("      %s: %s %s" % (hex(ins.address), ins.mnemonic,
                                      ins.op_str))


def main() -> int:
    b24 = Bin(BINS["24"])
    b27 = Bin(BINS["27"])

    # [0] settle the stub-decode pattern
    L.append("=== b1_step8 ===")
    L.append("[0] pacibsp bytes at 0x1000a137c: %s (want %s) OK=%s" % (
        b24.read(0x1000A137C, 4).hex(), PACIBSP.hex(),
        b24.read(0x1000A137C, 4) == PACIBSP))
    for va in (0x1001B9900, 0x1001B8200, 0x1001B87A0):
        raw_dump(b24, va, 24, "24 stub")
    for va in (0x1001C0B60, 0x1001C38E0, 0x1001C22A0):
        raw_dump(b27, va, 24, "27 stub")

    # [1] pacibsp maps
    L.append("")
    L.append("[1a] 24B156 pacibsp 0x1000a1000..0x1000a5400:")
    m24 = pac_map(b24, 0x1000A1000, 0x1000A5400)
    L.append("    " + " ".join(hex(x) for x in m24))
    L.append("[1b] 27.3 pacibsp 0x1000a1b00..0x1000a2f00:")
    m27 = pac_map(b27, 0x1000A1B00, 0x1000A2F00)
    L.append("    " + " ".join(hex(x) for x in m27))

    # [2] method dumps
    for tag, b in (("24", b24), ("27", b27)):
        L.append("")
        L.append("[2] %s RPIdentityDaemon methods in 0x1000a0000..0x1000a6000:"
                 % tag)
        for sel, imp in dump_methods(b, "RPIdentityDaemon"):
            if 0x1000A0000 <= imp < 0x1000A6000:
                L.append("    %s  -[RPIdentityDaemon %s]" % (hex(imp), sel))
        L.append("    -- RPPeopleDaemon adhoc methods:")
        for sel, imp in dump_methods(b, "RPPeopleDaemon"):
            if "dhoc" in sel or "dentity" in sel:
                L.append("    %s  -[RPPeopleDaemon %s]" % (hex(imp), sel))

    # [3] 24 body bounds + const scan
    body = 0x1000A137C
    bend = fn_next(b24, body)
    L.append("")
    L.append("[3] 24B156 body fn: %s..%s (size 0x%x)" % (
        hex(body), hex(bend), bend - body))
    L.extend(const_scan(b24, body, bend,
                        "[3] 24B156 body const scan #0x10/#0x20/#0xf:"))

    # [4] full body window
    L.extend(window2(b24, body, bend,
                     "[4] 24B156 UNVALIDATED body full window:",
                     marks=(body,)))

    # [5] 27.3 validated fn
    v27 = 0x1000A1C7C
    v27end = fn_next(b27, v27)
    L.append("")
    L.append("[5] 27.3 _addOrUpdate fn: %s..%s (size 0x%x)" % (
        hex(v27), hex(v27end), v27end - v27))
    L.extend(const_scan(b27, v27, v27end,
                        "[5] 27.3 fn const scan (expect the 2 head cmps):"))

    # [6] the mystery CMP cluster fn
    cl = 0x1000A4C14
    cfn = fn_prev(b24, cl)
    L.append("")
    L.append("[6] CMP cluster @%s lives in fn starting %s" % (
        hex(cl), hex(cfn)))
    L.extend(window2(b24, 0x1000A4BE0, 0x1000A4D20,
                     "[6] window around CMP cluster:"))

    # [7] layer-2 regions
    p24 = 0x1000D8224
    pend = fn_next(b24, p24)
    L.append("")
    L.append("[7a] 24B156 RPPeopleDaemon addOrUpdate...error: %s..%s" % (
        hex(p24), hex(pend)))
    L.extend(const_scan(b24, p24, pend, "[7a] const scan:"))
    L.extend(window2(b24, p24, p24 + 0x160,
                     "[7a] head:", marks=(p24,)))
    L.extend(const_scan(b24, 0x1000D7C90, 0x1000D8224,
                        "[7b] type-0xf gate 0x1000d7c90..0x1000d8224 scan:"))

    outp = LAB / "logs" / "b1-step8.txt"
    outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
    print("\n".join(L[:120]))
    print("... (%d lines total) SAVED -> %s" % (len(L), outp))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
