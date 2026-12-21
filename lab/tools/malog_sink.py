"""Resolve the log sink of the property-log dump: disassemble helper
0x1002d7aec (append-formatted-entry) and scan the property-log func
(0x10033b21c..~0x10033bc00) for BLs to os_log/syslog-family stubs, plus
resolve BL targets to known libc/libsystem symbols via the stub region."""
from __future__ import annotations

import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM  # noqa: E402

C.setup_console()

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
)
TEXT_VA = 0x100000000

# stub region: BLs from text land in the stub table (usually 0x10034xxxx here);
# resolve stub -> got/objc via chained fixups is heavy; instead resolve the
# STUB's own target: stubs are: adrp x16, page; ldr x16, [x16, #off]; br x16
# and the got slot holds the dylib symbol. We instead match the import list
# we already have from prior RE (ma imports live in a symbol-stub section).

def load_imports() -> dict[int, str]:
    """Parse the dyld chained-fixup/import table for symbol name -> stub VA.

    Prior tooling produced ma_symtab.txt with import stub addresses; parse it."""
    syms: dict[int, str] = {}
    symfile = C.LOGS / "ma_symtab.txt"
    if symfile.exists():
        for line in symfile.read_text(encoding="utf-8", errors="replace").splitlines():
            parts = line.split()
            if len(parts) >= 2:
                try:
                    addr = int(parts[0], 16)
                except ValueError:
                    continue
                syms[addr] = parts[1]
    return syms


def disasm(data: bytes, va: int, size: int, imports: dict[int, str]) -> list[str]:
    off = va - TEXT_VA
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    out = []
    for insn in md.disasm(data[off : off + size], va):
        note = ""
        if insn.mnemonic in ("bl", "b"):
            try:
                tgt = int(insn.op_str.lstrip("#"), 16)
            except ValueError:
                tgt = -1
            name = imports.get(tgt, "")
            note = f"  ; {insn.op_str} {name}"
            if name and any(k in name.lower() for k in ("log", "syslog", "write", "fprintf", "vproc", "activity")):
                note += "   ***"
        out.append(f"  {insn.address:#x}: {insn.mnemonic} {insn.op_str}{note}")
    return out


def main() -> int:
    data = BIN.read_bytes()
    imports = load_imports()
    lines: list[str] = []
    lines.append(f"[i] {len(imports)} import stubs resolved")
    lines.append("=== helper 0x1002d7aec (first 0x180 bytes) ===")
    lines.extend(disasm(data, 0x1002D7AEC, 0x180, imports))
    lines.append("")
    lines.append("=== property-log func tail region 0x10033b58c-0x10033b730 ===")
    lines.extend(disasm(data, 0x10033B58C, 0x1A4, imports))
    lines.append("")
    lines.append("=== region 0x10033bb00-0x10033bd00 (function end?) ===")
    lines.extend(disasm(data, 0x10033BB00, 0x200, imports))
    text = "\n".join(lines)
    out = C.LOGS / "malog-sink.txt"
    out.write_text(text + "\n", encoding="utf-8")
    print(text[:14000])
    print(f"\n[+] -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
