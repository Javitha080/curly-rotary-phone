"""b1_step5 -- rapportd fixups resolver: name the helpers + keys + selectors.

  [A] self-contained chained-fixups resolver for rapportd (validated
      logic copied from fixups.py, parameterized)
  [B] decode stubs: raw head + classify:
        selref load (adrp xN; ldr xM,[xN,#imm]) -> cell -> methname
        auth slot  (adrp x17; add; ldr; braa)    -> slot -> bind import
  [C] key objects 0x100260b80 / 0x100260ba0: qword dump + CFString decode
  [D] cells 0x10027f2c8 (write-stub sel) / 0x10027fcb0 (type-getter sel)
  [E] window fn 0x1000e00a8 head (x23 dict provenance)

Usage: python lab/tools/b1_step5.py
Evidence: lab/logs/b1-step5.txt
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
BIN = (LAB / "pulled" / "24B156-remote" / "24B156__iPhone13,2_3"
       / "usr" / "libexec" / "rapportd")

md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []

RAW = BIN.read_bytes()
LC_SEGMENT_64 = 0x19
LC_DYLD_CHAINED_FIXUPS = 0x80000034
NCMDS = struct.unpack_from("<I", RAW, 16)[0]
SEGS: list[tuple[str, int, int, int, int]] = []
CHAIN = None
off = 32
for _ in range(NCMDS):
    cmd, sz = struct.unpack_from("<II", RAW, off)
    if cmd == LC_SEGMENT_64:
        nm = RAW[off + 8:off + 24].split(b"\x00")[0].decode()
        vm, vs, fo, fs = struct.unpack_from("<QQQQ", RAW, off + 24)
        SEGS.append((nm, vm, vs, fo, fs))
    elif cmd == LC_DYLD_CHAINED_FIXUPS:
        _c, _s, dataoff, datasize = struct.unpack_from("<IIII", RAW, off)
        CHAIN = (dataoff, datasize)
    off += sz


def va2off(va: int) -> int | None:
    for _n, vm, vs, fo, fs in SEGS:
        if vm <= va < vm + vs and va - vm < fs:
            return fo + (va - vm)
    return None


dataoff, datasize = CHAIN
(ver, starts_off, imports_off, symbols_off,
 imports_count, imports_format, symbols_format) = struct.unpack_from(
    "<IIIIIII", RAW, dataoff)
BASE = dataoff


def _symbol(noff: int) -> str:
    p = BASE + symbols_off + noff
    e = RAW.find(b"\x00", p)
    return RAW[p:e].decode("utf-8", "replace")


IMPORTS: dict[int, str] = {}
for i in range(imports_count):
    if imports_format == 1:
        lo = struct.unpack_from("<I", RAW, BASE + imports_off + i * 4)[0]
        noff = lo >> 9
    elif imports_format == 2:
        lo = struct.unpack_from("<I", RAW, BASE + imports_off + i * 8)[0]
        noff = lo >> 9
    else:
        lo = struct.unpack_from("<Q", RAW, BASE + imports_off + i * 16)[0]
        noff = lo >> 32
    IMPORTS[i] = _symbol(noff)

seg_count = struct.unpack_from("<I", RAW, BASE + starts_off)[0]
SEG_INFO: dict[int, dict] = {}
for i in range(seg_count):
    so = struct.unpack_from("<I", RAW, BASE + starts_off + 4 + i * 4)[0]
    if so == 0:
        continue
    p = BASE + starts_off + so
    size, page_size, pointer_format = struct.unpack_from("<IHH", RAW, p)
    segment_offset, max_valid = struct.unpack_from("<QI", RAW, p + 8)
    page_count = struct.unpack_from("<H", RAW, p + 20)[0]
    pages = list(struct.unpack_from("<%dH" % page_count, RAW, p + 22))
    SEG_INFO[i] = dict(segment_offset=segment_offset, page_size=page_size,
                       fmt=pointer_format, pages=pages)


def _decode_ptr(q: int, fmt: int):
    if fmt in (1, 6, 7, 8, 9, 10, 11, 12):
        auth = (q >> 63) & 1
        bind = (q >> 62) & 1
        nxt = (q >> 51) & 0x7FF
        if bind:
            return ("bind", q & 0xFFFF, nxt)
        target = q & 0x7FFFFFFFFFF
        high8 = (q >> 43) & 0xFF
        target |= high8 << 56
        if auth:
            target = q & 0xFFFFFFFF
            if target < 0x100000000:
                target += 0x100000000
            return ("auth", target, nxt)
        if target < 0x100000000:
            target += 0x100000000
        return ("rebase", target, nxt)
    if fmt in (2, 3):
        bind = (q >> 63) & 1
        nxt = (q >> 51) & 0xFFF
        if bind:
            return ("bind", q & 0xFFFFFF, nxt)
        target = q & 0xFFFFFFFFF
        high8 = (q >> 36) & 0xFF
        target |= high8 << 56
        if target < 0x100000000:
            target += 0x100000000
        return ("rebase", target, nxt)
    return ("raw", q, 0)


def fmt_for(va: int) -> int | None:
    for info in SEG_INFO.values():
        seg_start = 0x100000000 + info["segment_offset"]
        if seg_start <= va < seg_start + 0x7FFFFFFFF:
            return info["fmt"]
    return None


def slot_info(va: int):
    fo = va2off(va)
    if fo is None:
        return None
    q = struct.unpack_from("<Q", RAW, fo)[0]
    fmt = fmt_for(va)
    if fmt is None:
        return ("raw", q)
    kind, payload, _n = _decode_ptr(q, fmt)
    if kind == "bind":
        return ("bind", IMPORTS.get(payload, "import#%d" % payload))
    return (kind, payload)


def read_va(va: int, n: int) -> bytes:
    fo = va2off(va)
    if fo is None:
        return b""
    return RAW[fo:fo + n]


def cstr(va: int, n: int = 300) -> str:
    b = read_va(va, n)
    return b.split(b"\0")[0].decode("utf-8", "replace")


def methname_at(ptr: int) -> str:
    """ptr (decoded) -> selector cstring if it lands in methname range."""
    if 0x100000000 <= ptr < 0x101000000:
        s = cstr(ptr)
        if s and all(32 <= ord(c) < 127 for c in s):
            return s
    return ""


STUBS = [0x1001AD1FC, 0x1001C08A0, 0x1001C3040, 0x1001B73C0, 0x1001B4FE0,
         0x1001B8C80, 0x1001B7320, 0x1001AE7DC, 0x1001C1320, 0x1001AD6EC,
         0x1001B8200, 0x1001B87A0, 0x1001B5B40, 0x1001B5B20, 0x1001BB2C0,
         0x1001B9940, 0x1001B2100]


def decode_stub(stub: int) -> dict:
    out = {"stub": stub, "sel": "", "imp": "", "raw": []}
    blob = read_va(stub, 0x40)
    adrp: dict = {}
    for ins in md.disasm(blob, stub):
        out["raw"].append("%s: %s %s" % (hex(ins.address), ins.mnemonic,
                                         ins.op_str))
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
                o2 = int(parts[1].lstrip("#"), 0) if len(parts) >= 2 and \
                    parts[1].startswith("#") else 0
                cell = adrp[parts[0]] + o2
                si = slot_info(cell)
                if si and si[0] == "bind":
                    out["imp"] = si[1]
                elif si and si[0] in ("auth", "rebase"):
                    nm = methname_at(si[1])
                    if nm:
                        out["sel"] = nm
                    else:
                        # maybe cell itself IS the methname ptr holder
                        v = struct.unpack("<Q", read_va(cell, 8) or b"\0" * 8)[0]
                        tgt = 0x100000000 + (v & 0x7FFFFFFFFFF)
                        nm2 = methname_at(tgt)
                        out["sel"] = nm2 or ("ptr=%s" % hex(si[1]))
                elif si and si[0] == "raw":
                    v = si[1]
                    tgt = 0x100000000 + (v & 0x7FFFFFFFFFF)
                    nm2 = methname_at(tgt)
                    if nm2:
                        out["sel"] = nm2
        elif ins.mnemonic == "braa" and not out["imp"]:
            # last resort: slot already tracked via adrp x17/add
            pass
    # auth-slot pass (adrp x17/add/ldr x16,[x17])
    adrp2: dict = {}
    for ins in md.disasm(blob, stub):
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp2[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp2 and ops[1] in adrp2:
            adrp2[ops[0]] = adrp2[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "ldr" and "[x17]" in ins.op_str.replace(" ", ""):
            base = ops[1].split("[")[0].strip() if len(ops) > 1 else ""
            # op_str like "x16, [x17]"
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            if parts[0] in adrp2:
                o2 = int(parts[1].lstrip("#"), 0) if len(parts) >= 2 and \
                    parts[1].startswith("#") else 0
                slot = adrp2[parts[0]] + o2
                si = slot_info(slot)
                if si and si[0] == "bind":
                    out["imp"] = out["imp"] or si[1]
                out.setdefault("slots", []).append(
                    (hex(slot), si[0] if si else "?",
                     si[1] if si and si[0] == "bind" else
                     (hex(si[1]) if si else "")))
    return out


def window(m, va0: int, va1: int, title: str, marks: tuple = ()) -> None:
    L.append("")
    L.append(title)
    oo = m.vm_to_off(va0)
    blob = m.data[oo:oo + (va1 - va0)]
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
            note = "  ; -> %s" % hex(t)
        elif ins.mnemonic == "bl":
            try:
                note = "  ; -> %s" % hex(int(ins.op_str.lstrip("#"), 16))
            except ValueError:
                pass
        mark = " <== MARK" if ins.address in marks else ""
        L.append("    %s: %s %s%s%s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, note, mark))


def main() -> int:
    m = M.MachO(str(BIN))
    L.append("=== b1_step5 rapportd 24B156 (imports=%d) ===" % len(IMPORTS))

    # [B] stubs
    L.append("")
    L.append("[B] stub decode:")
    for st in STUBS:
        d = decode_stub(st)
        L.append("    stub 0x%x imp=%r sel=%r" % (st, d["imp"], d["sel"]))
        if not d["imp"] and not d["sel"]:
            for r in d["raw"][:6]:
                L.append("        %s" % r)

    # [C] key objects
    L.append("")
    L.append("[C] key objects:")
    for va in (0x100260B80, 0x100260BA0):
        qs = struct.unpack_from("<4Q", read_va(va, 32) + b"\0" * 32)
        L.append("    %s qwords=%s" % (hex(va), [hex(q) for q in qs]))
        # CFString: [isa, flags, ptr, length] or [isa, flags|..., ptr, len]
        for idx in (1, 2):
            p = qs[idx]
            if 0x100000000 <= p < 0x101000000:
                s = cstr(p, 200)
                if s and all(32 <= ord(c) < 127 for c in s):
                    L.append("        q[%d] -> %r" % (idx, s))

    # [D] baked selector cells
    L.append("")
    L.append("[D] baked selector cells:")
    for va in (0x10027F2C8, 0x10027FCB0, 0x10027F2D0, 0x10027F2D8):
        si = slot_info(va)
        L.append("    %s -> %s" % (hex(va), si))
        if si and si[0] in ("auth", "rebase"):
            L.append("        methname=%r" % methname_at(si[1]))
        v = struct.unpack("<Q", read_va(va, 8) or b"\0" * 8)[0]
        tgt = 0x100000000 + (v & 0x7FFFFFFFFFF)
        nm = methname_at(tgt)
        if nm:
            L.append("        raw->%r" % nm)

    # [E] fn 0x1000e00a8 head
    window(m, 0x1000E00A8, 0x1000E0160,
           "[E] fn 0x1000e00a8 head:", marks=(0x1000E00A8,))

    outp = LAB / "logs" / "b1-step5.txt"
    outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
    print("\n".join(L))
    print("\nSAVED %d lines -> %s" % (len(L), outp))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
