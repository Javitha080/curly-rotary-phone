"""b1_step9 -- consumer net: who reads deviceIRKData/edPKData, and how.

[A] selref cells for deviceirkdata/edpkdata needles (both bins)
[B] objc stubs loading those cells (raw ADRP/ADD/LDR scan over __text)
[C] BL callers of those stubs (raw BL scan) + owning fn (pacibsp prev)
[D] per caller (24B156): const scan #0x10/#0x20/#0xf + bl-target decode
    -> only window fns with hits (the size-assuming consumers)
[E] window memcmp site 0x10002c5dc context (user-flagged oracle)

Usage: python lab/tools/b1_step9.py
Evidence: lab/logs/b1-step9.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import b1_step8 as S  # noqa: E402  (Bin, pac markers, decode, scans)

LAB = S.LAB
L: list[str] = []
NEEDLES = ("deviceirkdata", "edpkdata")


def find_cells(b):
    addr, size = b.sections["__objc_selrefs"]
    out = []
    for i in range(0, size, 8):
        q = struct.unpack_from("<Q", b.read(addr + i, 8))[0]
        if not q:
            continue
        name = b.cstr((q & 0xFFFFFFFF) + S.BASE)
        if name and any(n in name.lower() for n in NEEDLES):
            out.append((name, addr + i))
    return out


def find_stubs(b, cell):
    """raw scan __text: adrp(+add)+ldr hitting cell -> stub start VAs."""
    t0, t1 = b.sections["__text"]
    blob = b.read(t0, t1 - t0)
    page: dict = {}
    stubs = set()
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        va = t0 + off
        if (w & 0x9F000000) == 0x90000000:          # ADRP
            rd = w & 0x1F
            imm = ((w >> 5) & 0x7FFFF) << 2 | ((w >> 29) & 3)
            if imm & 0x100000:
                imm -= 0x200000
            page[rd] = ((va & ~0xFFF) + (imm << 12), va)
        elif (w & 0xFFC00000) == 0x91000000:        # ADD imm
            rd, rn = w & 0x1F, (w >> 5) & 0x1F
            if rn in page:
                page[rd] = (page[rn][0] + ((w >> 10) & 0xFFF), page[rn][1])
        elif (w & 0xFFC00000) == 0xF9400000:        # LDR X imm
            rn = (w >> 5) & 0x1F
            if rn in page:
                c = page[rn][0] + (((w >> 10) & 0xFFF) << 3)
                if c == cell:
                    stubs.add(page[rn][1])
    return sorted(stubs)


def find_callers(b, target):
    t0, t1 = b.sections["__text"]
    blob = b.read(t0, t1 - t0)
    out = []
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000:
                imm -= 0x4000000
            if t0 + off + (imm << 2) == target:
                out.append(t0 + off)
    return out


def bl_targets(b, va0, va1):
    blob = b.read(va0, va1 - va0)
    seen = []
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x3FFFFFF
            if imm & 0x2000000:
                imm -= 0x4000000
            t = va0 + off + (imm << 2)
            if t not in seen:
                seen.append(t)
    return seen


def method_map(b):
    """imp -> 'ClassName sel' for every class."""
    m = {}
    addr, size = b.sections["__objc_classlist"]
    for i in range(0, size, 8):
        q = struct.unpack_from("<Q", b.read(addr + i, 8))[0]
        cls = (q & 0xFFFFFFFF) + S.BASE
        ro = (struct.unpack_from("<Q", b.read(cls + 0x20, 8) or b"\0" * 8)[0]
              & 0xFFFFFFFF) + S.BASE
        nq = struct.unpack_from("<Q", b.read(ro + 0x18, 8) or b"\0" * 8)[0]
        nm = b.cstr((nq & 0xFFFFFFFF) + S.BASE) or "?"
        mlq = struct.unpack_from("<Q", b.read(ro + 0x20, 8) or b"\0" * 8)[0]
        if not mlq:
            continue
        ml = (mlq & 0xFFFFFFFF) + S.BASE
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
                no, _t, io = struct.unpack("<iii", e)
                loc = ent + j * 12 + no
                qq = struct.unpack_from("<Q", b.read(loc, 8) or b"\0" * 8)[0]
                sel = b.cstr((qq & 0xFFFFFFFF) + S.BASE) or "?"
                imp = ent + j * 12 + 8 + io
            else:
                e = b.read(ent + j * 24, 24)
                if len(e) < 24:
                    break
                sp, _tp, ip = struct.unpack("<QQQ", e)
                sel = b.cstr((sp & 0xFFFFFFFF) + S.BASE) or "?"
                imp = (ip & 0xFFFFFFFF) + S.BASE
            m.setdefault(imp, "%s %s" % (nm, sel))
    return m


def main() -> int:
    bins = {"24": S.Bin(S.BINS["24"]), "27": S.Bin(S.BINS["27"])}
    L.append("=== b1_step9 ===")
    for tag, b in bins.items():
        mm = method_map(b)
        L.append("")
        L.append("### bin %s ###" % tag)
        cells = find_cells(b)
        L.append("[A] selref cells:")
        for name, cell in cells:
            L.append("    %s  cell=%s" % (name, hex(cell)))
        for name, cell in cells:
            stubs = find_stubs(b, cell)
            L.append("[B] %s stubs: %s" % (
                name, ", ".join(hex(s) for s in stubs) or "(none)"))
            for st in stubs:
                callers = find_callers(b, st)
                L.append("    [C] %s: %d BL callers" % (hex(st), len(callers)))
                for c in callers:
                    fn = S.pac_prev(b, c) if hasattr(S, "pac_prev") else \
                        fn_prev(b, c)
                    nm = mm.get(fn, "(anon)")
                    L.append("        caller %s  fn %s  %s" % (
                        hex(c), hex(fn), nm))
                    if tag == "24":
                        hits = S.const_scan(b, fn, fn_next(b, fn), "")
                        body = [x for x in hits if x.startswith("    0x")]
                        tgt = bl_targets(b, fn, fn_next(b, fn))
                        names = []
                        for t in tgt:
                            n = S.decode_stub(b, t)
                            if n not in names:
                                names.append(n)
                        if body:
                            L.append("          CONST HITS: %s" % body)
                            L.extend(S.window2(
                                b, max(fn, c - 0x80), c + 0x100,
                                "          win @%s:" % hex(c)))
                        L.append("          bl: %s" % ", ".join(names[:24]))

    # [E] flagged memcmp site
    b24 = bins["24"]
    L.append("")
    L.append("[E] memcmp-flagged site 0x10002c5dc context:")
    L.extend(S.window2(b24, 0x10002C560, 0x10002C640, "[E] window:"))

    outp = LAB / "logs" / "b1-step9.txt"
    outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
    print("\n".join(L[:80]))
    print("... (%d lines) SAVED -> %s" % (len(L), outp))
    return 0


def fn_prev(b, va, span=0x8000):
    for a in range(va, va - span, -4):
        if b.read(a, 4) == S.PACIBSP:
            return a
    return va - span


def fn_next(b, va, span=0x8000):
    for a in range(va + 4, va + span, 4):
        if b.read(a, 4) == S.PACIBSP:
            return a
    return va + span


if __name__ == "__main__":
    raise SystemExit(main())
