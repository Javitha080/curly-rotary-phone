"""Determine the os_log type used by maLog (0x10033b730) and the property-log
func (0x10033b21c) in mobileactivationd: disassemble both, list BL targets and
any log-type constants passed (x1/x2 args to os_log family), plus find the
call site that logs format struct 0x1003f9708 (should_hactivate dump)."""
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
TEXT_VA = 0x100000000  # __TEXT base for this macho (validated in prior RE)

FUNCS = {
    "property-log func": 0x10033B21C,
    "maLog": 0x10033B730,
}
# os_log family names we resolve from BL targets (plt/got stubs resolved by VA)
INTERESTING = (
    "os_log", "_os_log", "os_log_with", "syslog", "_syslog", "vproc",
    "os_log_enabled", "memorystatus",
)


def load() -> tuple[bytes, dict[int, str]]:
    data = BIN.read_bytes()
    # map VA -> symbol via the symbol table we already extracted (ma_symtab.txt)
    syms: dict[int, str] = {}
    symfile = C.LOGS / "ma_symtab.txt"
    if symfile.exists():
        for line in symfile.read_text(encoding="utf-8", errors="replace").splitlines():
            # expected formats vary; accept "0xADDR name" or "ADDR name"
            parts = line.split()
            if len(parts) >= 2:
                try:
                    addr = int(parts[0], 16) if parts[0].startswith("0x") else int(parts[0], 16)
                except ValueError:
                    continue
                syms[addr] = parts[1]
    return data, syms


def va_to_off(va: int) -> int | None:
    # single __TEXT segment assumption used throughout prior RE
    off = va - TEXT_VA
    return off if 0 <= off else None


def disasm_func(data: bytes, va: int, name: str, syms: dict[int, str]) -> list[str]:
    off = va_to_off(va)
    if off is None:
        return [f"[!] bad va {va:#x}"]
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = False
    out: list[str] = [f"=== {name} @ {va:#x} ==="]
    count = 0
    for insn in md.disasm(data[off : off + 0x900], va):
        text = insn.mnemonic + " " + insn.op_str
        note = ""
        if insn.mnemonic == "bl":
            # parse target
            try:
                tgt = int(insn.op_str, 16)
            except ValueError:
                tgt = -1
            if tgt in syms:
                note = f"  ; {syms[tgt]}"
            else:
                # resolve possible adrp+add pairs later; just mark
                note = f"  ; -> {tgt:#x}"
            if any(k in note for k in INTERESTING) or "log" in note.lower() or "syslog" in note.lower():
                note += "   ***"
        out.append(f"  {insn.address:#x}: {text}{note}")
        count += 1
        if count > 220:
            out.append("  ... (truncated)")
            break
    return out


def find_format_xrefs(data: bytes, fmt_va: int) -> list[str]:
    """Find adrp/add pairs referencing fmt_va (0x1003f9708) in main region."""
    out: list[str] = []
    # scan __TEXT for adrp xN, page(fmt) followed within 6 insns by add/orr using it
    fmt_page = fmt_va & ~0xFFF
    fmt_imm12 = fmt_va & 0xFFF
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    # scan the whole text for adrp targeting the page
    # adrp: op 1xx10000 immlo(2) immhi(19) Rd(5) -> mask 0x9F000000 == 0x90000000
    hits: list[int] = []
    step = 4
    # limit scan to first 0x400000 bytes of text (main lives high; scan all)
    for i in range(0, len(data) - 4, step):
        w = struct.unpack_from("<I", data, i)[0]
        if (w & 0x9F000000) == 0x90000000:
            rd = w & 0x1F
            immlo = (w >> 29) & 0x3
            immhi = (w >> 5) & 0x7FFFF
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= 1 << 21
            page = (i + TEXT_VA) & ~0xFFF
            target = page + (imm << 12)
            if target == fmt_page:
                hits.append(i)
    for ioff in hits[:40]:
        # look ahead 8 insns for add/orr/ldr using rd
        rd = struct.unpack_from("<I", data, ioff)[0] & 0x1F
        va = ioff + TEXT_VA
        found_add = None
        for j in range(1, 10):
            w2 = struct.unpack_from("<I", data, ioff + j * 4)[0]
            # add immediate: 1001000100 sh(1) imm12 Rn Rd
            if (w2 & 0xFFC00000) == 0x91000000 and (w2 & 0x1F) == rd:
                rn = (w2 >> 5) & 0x1F
                if rn == rd:
                    imm12 = (w2 >> 10) & 0xFFF
                    if imm12 == fmt_imm12:
                        found_add = va + j * 4
                        break
        out.append(f"adrp @ {va:#x} rd=x{rd} -> add {'FOUND @ ' + hex(found_add) if found_add else 'not-in-window'}")
    return out


def main() -> int:
    data, syms = load()
    lines: list[str] = []
    for name, va in FUNCS.items():
        lines.extend(disasm_func(data, va, name, syms))
        lines.append("")
    lines.append("=== xrefs to format struct 0x1003f9708 ===")
    lines.extend(find_format_xrefs(data, 0x1003F9708))
    text = "\n".join(lines)
    out = C.LOGS / "malog-level.txt"
    out.write_text(text + "\n", encoding="utf-8")
    print(text[:9000])
    print(f"\n[+] -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
