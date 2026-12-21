"""b1_step6 -- locate addOrUpdateAdHocPairedIdentity IMPs (24B156 vs 27.3).

  [A] iterate __objc_classlist of BOTH binaries; for every class, decode
      baseMethods (+0x20 relative/absolute methodlist) and collect entries
      whose selector contains 'AdHocPaired' or 'identitiesOfType' or
      'deviceIRKData' or 'edPKData' or 'edSKData'
  [B] symtab search: block_invoke / RPIdentity / RPPairing names
  [C] window the 24B156 IMP of addOrUpdateAdHocPairedIdentity:error:
      (head 0x120) -- look for length compares/memcpy/CCCrypt
  [D] window the 27.3 IMPs (old renamed _addOrUpdate... + any new
      addOrUpdateAdHocPairedIdentity wrapper) -- the validation delta

Usage: python lab/tools/b1_step6.py
Evidence: lab/logs/b1-step6.txt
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
NEEDLES = ("adhocpaired", "identitiesoftype",
           "deviceirkdata", "edpkdata", "edskdata")
BASE = 0x100000000

md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []


def data_slice(m, va0: int, va1: int) -> bytes:
    oo0 = m.vm_to_off(va0)
    if oo0 is None:
        return b""
    return m.data[oo0:oo0 + (va1 - va0)]


def cstr(m, va: int, n: int = 300) -> str:
    b = m.read(va, n) or b""
    return b.split(b"\0")[0].decode("utf-8", "replace")


def fixp(p: int) -> int:
    return (p & 0xFFFFFFFF) + BASE


def window(m, va0: int, va1: int, title: str, marks: tuple = ()) -> None:
    L.append("")
    L.append(title)
    blob = data_slice(m, va0, va1)
    for ins in md.disasm(blob, va0):
        if ins.address >= va1:
            break
        ops = [x.strip() for x in ins.op_str.split(",")]
        note = ""
        if ins.mnemonic == "bl":
            try:
                t = int(ins.op_str.lstrip("#"), 16)
                nm = m.symbol_at(t) or ""
                note = "  ; -> %s %s" % (hex(t), nm)
            except ValueError:
                pass
        mark = " <== MARK" if ins.address in marks else ""
        L.append("    %s: %s %s%s%s" % (
            hex(ins.address), ins.mnemonic, ins.op_str, note, mark))


def name_from_ptr(m, q: int) -> str:
    """fixup-encoded pointer -> cstring (auth low32+BASE, rebase 43bit, abs)."""
    cands = [(q & 0xFFFFFFFF) + BASE]
    c43 = q & 0x7FFFFFFFFFF
    if BASE <= c43 < BASE + 0x10000000:
        cands.append(c43)
    if BASE <= q < BASE + 0x10000000:
        cands.append(q)
    for t in dict.fromkeys(cands):
        s = cstr(m, t)
        if s and len(s) >= 2 and all(32 <= ord(c) < 127 for c in s):
            return s
    return "<unk>"


def decode_name(m, loc: int) -> str:
    """Relative method-list name field targets an __objc_selrefs CELL holding
    a fixup pointer (observed: q = 0x8000000230e83 -> low32+BASE = methname).
    Try u64-decode first, fall back to direct cstring."""
    raw = data_slice(m, loc, loc + 8)
    if len(raw) == 8:
        s = name_from_ptr(m, struct.unpack("<Q", raw)[0])
        if not s.startswith("<unk"):
            return s
    s = cstr(m, loc)
    if s and all(32 <= ord(c) < 127 for c in s):
        return s
    return "<unk@0x%x>" % loc


def scan_class(m, cls_va: int) -> tuple[str, list[tuple[str, int]]]:
    """class -> (name, [(sel, imp)]) via class_ro baseMethods."""
    try:
        ro_raw = struct.unpack("<Q", data_slice(m, cls_va + 0x20, cls_va + 0x28))[0]
        ro = fixp(ro_raw)
        nm = cstr(m, fixp(struct.unpack("<Q", data_slice(m, ro + 0x18, ro + 0x20))[0]))
        ml_raw = struct.unpack("<Q", data_slice(m, ro + 0x20, ro + 0x28))[0]
        if ml_raw == 0:
            return nm, []
        ml = fixp(ml_raw)
        hdr = data_slice(m, ml, ml + 8)
        if len(hdr) < 8:
            return nm, []
        flags, count = struct.unpack("<II", hdr)
        out = []
        ent = ml + 8
        if count > 4000:
            return nm, []
        if flags & 0x80000000:
            for j in range(count):
                e = data_slice(m, ent + j * 12, ent + j * 12 + 12)
                if len(e) < 12:
                    break
                no, to, io = struct.unpack("<iii", e)
                sel = decode_name(m, ent + j * 12 + no)
                imp = ent + j * 12 + 8 + io
                out.append((sel, imp))
        else:
            for j in range(count):
                e = data_slice(m, ent + j * 24, ent + j * 24 + 24)
                if len(e) < 24:
                    break
                sp, tp, ip = struct.unpack("<QQQ", e)
                sel = name_from_ptr(m, sp)
                imp = fixp(ip)
                out.append((sel, imp))
        return nm, out
    except Exception as e:  # noqa: BLE001
        return "?<%s>" % e, []


def dump_bin(tag: str) -> dict[str, tuple[str, int]]:
    path = BINS[tag]
    m = M.MachO(str(path))
    L.append("")
    L.append("=== bin %s (%s) ===" % (tag, path.name))
    cl = next(s for s in m.sections if s["name"] == "__objc_classlist")
    raw = data_slice(m, cl["addr"], cl["addr"] + cl["size"])
    hits: dict[str, tuple[str, int]] = {}
    classes = 0
    sanity: list[tuple[str, list]] = []
    for i in range(0, len(raw) - 7, 8):
        va = fixp(struct.unpack_from("<Q", raw, i)[0])
        nm, methods = scan_class(m, va)
        if nm.startswith("?"):
            continue
        classes += 1
        if methods and len(sanity) < 3:
            sanity.append((nm, methods))
        for sel, imp in methods:
            sl = sel.lower()
            if any(n in sl for n in NEEDLES):
                hits[sel] = (nm, imp)
    L.append("    classes scanned: %d, selector hits: %d" % (classes, len(hits)))
    # sanity: first class's first decoded selectors
    if sanity:
        L.append("    sanity sample:")
        for nm0, meths0 in sanity:
            for sel0, imp0 in meths0[:5]:
                L.append("      -[%s %s] imp=0x%x" % (nm0, sel0, imp0))
    for sel, (nm, imp) in sorted(hits.items()):
        L.append("      %s  -[%s]  imp=0x%x" % (sel, nm, imp))
    return hits


def main() -> int:
    # [A] both binaries
    hits24 = dump_bin("24")
    hits27 = dump_bin("27")

    # [B] symtab block/class names
    for tag in ("24", "27"):
        m = M.MachO(str(BINS[tag]))
        L.append("")
        L.append("[B] %s symtab matches:" % tag)
        n = 0
        for name, t, s, d, v in m.symbols:
            if not name or not v:
                continue
            ln = name.lower()
            if ("block_invoke" in ln and ("adhoc" in ln or "identity" in ln)) \
                    or ("rppairing" in ln) or ("rpidentity" in ln):
                L.append("    0x%x %s" % (v, name))
                n += 1
                if n > 60:
                    L.append("    ...truncated")
                    break

    # [C] 24B156 primary IMP window
    m24 = M.MachO(str(BINS["24"]))
    for sel, (nm, imp) in sorted(hits24.items()):
        if "adhocpaired" in sel.lower():
            window(m24, imp, imp + 0x160,
                   "[C] 24B156 -[%s %s] imp=0x%x head 0x160:"
                   % (nm, sel, imp), marks=(imp,))

    # [D] 27.3 windows
    m27 = M.MachO(str(BINS["27"]))
    for sel, (nm, imp) in sorted(hits27.items()):
        if "adhocpaired" in sel.lower():
            window(m27, imp, imp + 0x160,
                   "[D] 27.3 -[%s %s] imp=0x%x head 0x160:"
                   % (nm, sel, imp), marks=(imp,))

    outp = LAB / "logs" / "b1-step6.txt"
    outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
    print("\n".join(L))
    print("\nSAVED %d lines -> %s" % (len(L), outp))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
