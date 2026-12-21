"""Locate and disassemble the WKMS/AEA key-unwrap path in restored_external.

Output: lab/pulled/wkms-restored-external.txt (strings, xrefs, code windows
with imported-symbol resolution for every bl/b target).
"""
from __future__ import annotations

import pathlib
import struct
import sys

import lief
from capstone import CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN, Cs

ROOT = pathlib.Path(__file__).resolve().parents[2]
BIN = ROOT / "lab" / "pulled" / "ramdisk" / "usr" / "local" / "bin" / "restored_external"
OUT = ROOT / "lab" / "pulled" / "wkms-restored-external.txt"

KEYWORDS = (
    "WKMS", "wkms", "AEA", "aea", "unwrap", "Unwrap", "SEP", "sep-", "sep_",
    "unwrappedKey", "AuthDataBox", "authData", "AppleEncryptedArchive",
    "software-generated", "PKA", "pka",
)

md = Cs(CS_ARCH_ARM64, CS_MODE_LITTLE_ENDIAN)
md.detail = True


def printable(data: bytes) -> list[str]:
    out, cur = [], bytearray()
    for byte in data:
        if 0x20 <= byte < 0x7F:
            cur.append(byte)
        else:
            if len(cur) >= 6:
                out.append(cur.decode())
            cur = bytearray()
    if len(cur) >= 6:
        out.append(cur.decode())
    return out


def main() -> int:
    b = lief.parse(str(BIN))
    imagebase = b.imagebase
    lines: list[str] = []

    def emit(text: str = "") -> None:
        lines.append(text)

    emit(f"binary   : {BIN}")
    emit(f"imagebase: {hex(imagebase)}  size={BIN.stat().st_size}")
    emit(f"sections : " + ", ".join(s.name for s in b.sections))
    emit(f"symbols  : {len(list(b.symbols))}  imported={len(list(b.imported_functions))}")

    # ---- symbols by address (function names, stubs) ----
    sym_at: dict[int, str] = {}
    for sym in b.symbols:
        if sym.value:
            sym_at.setdefault(sym.value, sym.name)

    # ---- strings of interest ----
    hits: list[tuple[int, str, str]] = []
    for sec in b.sections:
        if not sec.content:
            continue
        data = bytes(sec.content)
        for text in printable(data):
            if any(k in text for k in KEYWORDS):
                va = imagebase + sec.virtual_address + data.find(text.encode())
                hits.append((va, sec.name, text))
    emit(f"\n== strings of interest ({len(hits)})")
    for va, secname, text in hits:
        emit(f"{hex(va)}  {secname:<14} {text[:180]}")

    # ---- xrefs ----
    text = next(s for s in b.sections if s.name == "__text")
    tb = bytes(text.content)
    tva = imagebase + text.virtual_address
    targets = {va: t for va, _, t in hits if va >= imagebase}
    pages: dict[int, int] = {}
    xrefs: list[tuple[int, int, str]] = []
    for ins in md.disasm(tb, tva):
        if ins.mnemonic == "adrp":
            try:
                pages[ins.operands[0].reg] = ins.operands[1].imm
            except Exception:
                pass
            continue
        if ins.mnemonic not in ("add", "ldr") or not ins.operands:
            continue
        try:
            if ins.operands[0].type != 1:
                continue
            if ins.operands[1].type != 1:
                continue
            base = pages.get(ins.operands[1].reg)
            if base is None:
                continue
            if ins.mnemonic == "add" and len(ins.operands) >= 3 and ins.operands[2].type == 2:
                val = base + ins.operands[2].imm
            elif ins.mnemonic == "ldr" and len(ins.operands) >= 3 and ins.operands[2].type == 3:
                val = base + ins.operands[2].mem.disp
            else:
                continue
            if val in targets:
                xrefs.append((ins.address, val, targets[val]))
        except Exception:
            pass
    emit(f"\n== text xrefs ({len(xrefs)})")
    for addr, val, text_ in xrefs:
        emit(f"{hex(addr)} -> {hex(val)} {text_[:120]}")

    # ---- code windows around the first xref of each distinct target ----
    seen: set[int] = set()
    emit("\n== code windows")
    for addr, val, text_ in xrefs:
        if val in seen:
            continue
        seen.add(val)
        start = max(tva, addr - 0x120)
        stop = min(tva + len(tb), addr + 0x160)
        emit(f"\n---- {text_[:110]}  (xref {hex(addr)}) ----")
        for ins in md.disasm(tb[start - tva: stop - tva], start):
            note = ""
            if ins.mnemonic in ("bl", "b") and ins.operands and ins.operands[0].type == 2:
                name = sym_at.get(ins.operands[0].imm)
                if name:
                    note = f"  ; {name}"
            emit(f"  {hex(ins.address)}  {ins.mnemonic:<8} {ins.op_str}{note}")

    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"wrote {OUT} ({len(lines)} lines), strings={len(hits)} xrefs={len(xrefs)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
