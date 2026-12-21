"""b1_selcallers -- Track 2 B1: rapportd selector caller enumeration.

Port of sel_callers.py (Setup.app) to rapportd, batched:
  [0] resolve selref 0x10027d120 (loaded by stub 0x1001b8200 called from
      fn 0x1000e00a8) -> selector name
  [1] for each target selector: ALL selref slots -> stubs -> BL/B callers
      with owning symbol + fn-start (pacibsp walk-back)
  [2] around every identitiesOfType caller: scan +/-0x60 for
      MOVZ Wd,#0xf (type-0xf argument) -- the CVE-132447 trigger shape

Selectors: deviceIRKData, deviceIRKData:type:source:completionHandler:,
           edPKData, identitiesOfType, addOrUpdateAdHocPairedIdentity

Usage: python lab/tools/b1_selcallers.py [--bin 27.3]

Evidence: lab/logs/b1-selcallers.txt
"""
from __future__ import annotations

import argparse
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
NEEDLES = [
    "deviceIRKData",
    "edPKData",
    "identitiesOfType",
    "addOrUpdateAdHocPairedIdentity",
]
SELREF_KNOWN = 0x10027D120
STUB_KNOWN = 0x1001B8200
BASE = 0x100000000

md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []


def read_cstr(m, va: int, n: int = 300) -> str:
    b = m.read(va, n) or b""
    return b.split(b"\0")[0].decode("utf-8", "replace")


def selref_target(v: int) -> int:
    # chained-fixup flag lives at bit51; mask keeps low bits
    return BASE + (v & 0x7FFFFFFFFFF)


def find_selrefs(m, needle: str) -> list[tuple[int, str]]:
    out = []
    for sec in m.sections:
        if sec["name"] != "__objc_selrefs":
            continue
        for off in range(0, sec["size"], 8):
            s = sec["addr"] + off
            v = struct.unpack("<Q", m.read(s, 8))[0]
            if v == 0:
                continue
            tgt = selref_target(v)
            if not (0x100000000 <= tgt < 0x101000000):
                continue
            name = read_cstr(m, tgt)
            if not name or not all(32 <= ord(c) < 127 for c in name):
                continue
            if needle.lower() in name.lower():
                out.append((s, name))
    return out


def find_stub_for_slot(m, slot: int) -> int | None:
    """objc stub: adrp x1,page ; ldr xN,[x1,#imm12*8] -> slot."""
    for sec in m.sections:
        if sec["name"] not in ("__objc_stubs", "__auth_stubs"):
            continue
        blob = m.read(sec["addr"], sec["size"]) or b""
        for off in range(0, len(blob) - 8, 4):
            w0 = struct.unpack_from("<I", blob, off)[0]
            if (w0 & 0x9F00001F) != 0x90000001:      # adrp x1
                continue
            immlo = (w0 >> 29) & 3
            immhi = (w0 >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= 1 << 21
            page = ((sec["addr"] + off) & ~0xFFF) + (imm << 12)
            w1 = struct.unpack_from("<I", blob, off + 4)[0]
            if (w1 & 0xFFC0001F) != 0xF9400001:      # ldr xN,[x1,#imm]
                continue
            imm12 = (w1 >> 10) & 0xFFF
            if page + imm12 * 8 == slot:
                return sec["addr"] + off
    return None


def branch_decoder(blob: bytes, base: int) -> list[tuple[int, int, str]]:
    out = []
    for off in range(0, len(blob) - 3, 4):
        w = struct.unpack_from("<I", blob, off)[0]
        if (w & 0xFC000000) == 0x94000000:
            imm = w & 0x03FFFFFF
            if imm & (1 << 25):
                imm -= 1 << 26
            out.append((base + off, base + off + imm * 4, "bl"))
        elif (w & 0xFC000000) == 0x14000000:
            imm = w & 0x03FFFFFF
            if imm & (1 << 25):
                imm -= 1 << 26
            out.append((base + off, base + off + imm * 4, "b"))
    return out


def owner_of(syms: list[tuple[int, str]], pc: int) -> str:
    best = ("", 0)
    for d, n in syms:
        if d <= pc and n:
            best = (n, d)
        elif d > pc:
            break
    if best[0]:
        return best[0] if pc == best[1] else "%s+%s" % (best[0], hex(pc - best[1]))
    return "?"


def fn_start(m, va: int, text_addr: int) -> int:
    """walk back to pacibsp prologue (k=0 inclusive)."""
    lo = max(text_addr, va - 0x600)
    oo0 = m.vm_to_off(lo)
    oo1 = m.vm_to_off(va + 4)
    if oo0 is None or oo1 is None:
        return va
    blob = data_slice(m, lo, va + 4)
    insns = list(md.disasm(blob, lo))
    start = va
    for ins in insns:
        if ins.address <= va and ins.mnemonic == "pacibsp":
            start = ins.address
    return start


_data_cache: dict[str, bytes] = {}


def data_slice(m, va0: int, va1: int) -> bytes:
    oo0 = m.vm_to_off(va0)
    if oo0 is None:
        return b""
    take = va1 - va0
    return m.data[oo0:oo0 + take]


def window(m, va0: int, va1: int, title: str) -> None:
    L.append("")
    L.append(title)
    blob = data_slice(m, va0, va1)
    for ins in md.disasm(blob, va0):
        if ins.address >= va1:
            break
        L.append("    %s: %s %s" % (hex(ins.address), ins.mnemonic, ins.op_str))


def is_movz_w_imm15(w: int) -> bool:
    # MOVZ Wd, #0xf, LSL #0 -> 0x52800000 | (0xf << 5) | Rd
    return (w & 0xFFE0001F) == 0x52800000 and ((w >> 5) & 0xFFFF) == 0xF


def load_exports(path) -> list[tuple[int, str]]:
    """VA -> export name list from the export trie (via lief)."""
    out: list[tuple[int, str]] = []
    try:
        import lief  # noqa: PLC0415
        lb = lief.parse(str(path))
        if lb is None:
            return out
        for attr in ("exported_symbols", "exported_functions"):
            coll = getattr(lb, attr, None)
            if coll is None:
                continue
            for s in coll:
                try:
                    nm = s.name if hasattr(s, "name") else str(s)
                    va = int(s.value) if hasattr(s, "value") else int(s.address)
                except Exception:  # noqa: BLE001
                    continue
                if va and nm:
                    out.append((va, nm))
            if out:
                break
    except Exception as e:  # noqa: BLE001
        L.append("    (exports unavailable: %s)" % e)
    return sorted(set(out))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--bin", choices=("24", "27"), default="24")
    args = ap.parse_args()
    path = BINS[args.bin]
    m = M.MachO(str(path))
    syms = sorted((v, n) for (n, t, s, d, v) in m.symbols if n and v)
    exports = load_exports(path)
    # merge: exports usually richer; keep both, owner_of uses merged list
    merged = sorted(set(syms) | set(exports))
    L.append("=== b1_selcallers rapportd bin=%s size=%d syms=%d exports=%d ===" % (
        args.bin, len(m.data), len(syms), len(exports)))
    syms = merged
    text = next(s for s in m.sections if s["name"] == "__text")
    text_blob = m.read(text["addr"], text["size"]) or b""
    branches = branch_decoder(text_blob, text["addr"])

    # [0] known selref
    v = struct.unpack("<Q", m.read(SELREF_KNOWN, 8))[0]
    tgt = selref_target(v)
    L.append("")
    L.append("[0] selref 0x%x raw=0x%x -> 0x%x = %r" % (
        SELREF_KNOWN, v, tgt, read_cstr(m, tgt)))
    L.append("    known stub 0x%x name=%s" % (
        STUB_KNOWN, m.stub_name(STUB_KNOWN) or "?"))
    for pc, t, kind in branches:
        if t == STUB_KNOWN:
            fs = fn_start(m, pc, text["addr"])
            L.append("    %s at 0x%x owner=%s fnstart=0x%x" % (
                kind, pc, owner_of(syms, pc), fs))

    # [1] target selectors
    idcallers: list[int] = []
    for needle in NEEDLES:
        L.append("")
        L.append("[1] selector needle %r:" % needle)
        refs = find_selrefs(m, needle)
        if not refs:
            L.append("    no selref")
            continue
        for slot, name in refs:
            L.append("    selref 0x%x -> %r" % (slot, name))
            stub = find_stub_for_slot(m, slot)
            if stub is None:
                L.append("       no stub")
                continue
            L.append("       stub 0x%x (%s)" % (
                stub, m.stub_name(stub) or "?"))
            hits = [(pc, kind) for pc, t, kind in branches if t == stub]
            if not hits:
                L.append("       no callers")
            for pc, kind in hits:
                fs = fn_start(m, pc, text["addr"])
                L.append("       %s at 0x%x owner=%s fn=0x%x" % (
                    kind, pc, owner_of(syms, pc), fs))
                if "identitiesOfType" in name:
                    idcallers.append(pc)

    # [2] type-0xf scan around identitiesOfType callers
    L.append("")
    L.append("[2] MOVZ W,#0xf scan around %d identitiesOfType callers:"
             % len(idcallers))
    for pc in idcallers:
        lo = max(text["addr"], pc - 0x60)
        blob = data_slice(m, lo, pc + 0x40)
        found = []
        for off in range(0, len(blob) - 3, 4):
            w = struct.unpack_from("<I", blob, off)[0]
            if is_movz_w_imm15(w):
                found.append(lo + off)
        L.append("    caller 0x%x: movz-w-#0xf at %s" % (
            pc, [hex(f) for f in found]))
        if found:
            window(m, max(text["addr"], pc - 0x40), pc + 0x30,
                   "      context around 0x%x:" % pc)

    outp = LAB / "logs" / ("b1-selcallers%s.txt" % (
        "" if args.bin == "24" else "-27"))
    outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
    print("\n".join(L))
    print("\nSAVED %d lines -> %s" % (len(L), outp))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
