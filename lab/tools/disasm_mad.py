"""Annotated ARM64 disassembly for mobileactivationd (24B156, iPhone13,2).

Resolves:
  * ADRP+ADD targets that point at constant NSString objects in __const
  * BL/B targets against the local symbol table
  * ADRP+LDR (literal pointer loads) into __const

Usage:
  python disasm_mad.py <symbol> [--range VA:VA] [--out FILE]
"""
from __future__ import annotations

import argparse
import pathlib
import struct
import sys

from capstone import CS_ARCH_ARM64, CS_MODE_ARM, Cs

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
TEXT_OFF, TEXT_VA, TEXT_SIZE = 0x1780, 0x100001780, 0x34CA7C
DCON_OFF, DCON_VA, DCON_SIZE = 0x3D0000, 0x1003D0000, 0x2C000


def load(path: pathlib.Path = BIN) -> tuple[bytes, list[tuple[int, str]], list[tuple[int, str]]]:
    b = path.read_bytes()
    ncmds = struct.unpack_from("<I", b, 16)[0]
    off = 32
    symtab = None
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", b, off)
        if cmd == 0x2:
            symtab = struct.unpack_from("<IIII", b, off + 8)
        off += cmdsize
    symoff, nsyms, stroff, _strsize = symtab
    syms: list[tuple[int, str]] = []
    for i in range(nsyms):
        strx, _ntype, _nsect, _ndesc, nvalue = struct.unpack_from("<IBBHQ", b, symoff + i * 16)
        end = b.find(b"\x00", stroff + strx)
        name = b[stroff + strx : end].decode("utf-8", "replace")
        if nvalue:
            syms.append((nvalue, name))
    syms.sort()
    return b, syms, []


def build_string_map(b: bytes) -> dict[int, str]:
    """Map const-string object base VA -> text.

    Object layout found in __const: {auth_ptr, 0x7c8, char *cstr, uint64 len}.
    """
    out: dict[int, str] = {}
    for off in range(DCON_OFF, DCON_OFF + DCON_SIZE - 32, 8):
        flags = struct.unpack_from("<Q", b, off + 8)[0]
        if flags != 0x7C8:
            continue
        ptr = struct.unpack_from("<Q", b, off + 16)[0]
        length = struct.unpack_from("<Q", b, off + 24)[0]
        target = ptr & 0x7FFFFFFFFFF
        if not (0x3B0000 <= target <= 0x3E0000) or length > 0x200:
            continue
        end = b.find(b"\x00", target)
        if end < 0:
            continue
        raw = b[target:end]
        if len(raw) != length:
            continue
        try:
            text = raw.decode("utf-8")
        except UnicodeDecodeError:
            continue
        base_va = DCON_VA + (off - DCON_OFF)
        out[base_va] = text
    return out


def dec_adrp(insn: int, pc: int) -> tuple[int, int]:
    rd = insn & 0x1F
    immlo = (insn >> 29) & 3
    immhi = (insn >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    return rd, (pc & ~0xFFF) + (imm << 12)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("symbol", nargs="?", default=None)
    ap.add_argument("--range", dest="range_", default=None)
    ap.add_argument("--out", default=None)
    args = ap.parse_args()

    b, syms, _ = load()
    strmap = build_string_map(b)
    addrs = [s[0] for s in syms]
    import json

    stub_file = pathlib.Path("lab/disasm/auth_stubs.json")
    stubmap = {int(k, 16): v for k, v in json.loads(stub_file.read_text()).items()} if stub_file.exists() else {}
    import bisect

    if args.range_:
        lo_s, hi_s = args.range_.split(":")
        lo, hi = int(lo_s, 0), int(hi_s, 0)
        label = f"range_{lo:x}_{hi:x}"
    else:
        name = args.symbol
        idx = next((i for i, (a, n) in enumerate(syms) if n == name), None)
        if idx is None:
            hits = [(a, n) for a, n in syms if name in n]
            for a, n in hits[:20]:
                print(f"  {a:#x} {n}")
            print(f"symbol {name!r} not found; {len(hits)} partial matches", file=sys.stderr)
            return 2
        lo = syms[idx][0]
        j = idx + 1
        while j < len(syms) and syms[j][0] == lo:
            j += 1
        hi = syms[j][0] if j < len(syms) else lo + 0x1000
        label = name.replace("+", "_").replace("[", "").replace("]", "").replace(" ", "_")

    def sym_at(va: int) -> str:
        if va in stubmap:
            return f"IMPORT {stubmap[va]}"
        j = bisect.bisect_right(addrs, va) - 1
        if j < 0:
            return "?"
        a, n = syms[j]
        return f"{n}+{va - a:#x}" if va != a else n

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = False

    lines: list[str] = []
    calls: list[str] = []
    strings: list[str] = []

    off = TEXT_OFF + (lo - TEXT_VA)
    code = b[off : off + (hi - lo)]
    prev_adrp: dict[int, int] = {}
    for insn in md.disasm(code, lo):
        pc = insn.address
        note = ""
        raw = struct.unpack_from("<I", b, TEXT_OFF + (pc - TEXT_VA))[0]
        if (raw & 0x9F000000) == 0x90000000:
            rd, page = dec_adrp(raw, pc)
            prev_adrp[rd] = page
        elif prev_adrp:
            rd = raw & 0x1F
            rn = (raw >> 5) & 0x1F
            if (raw & 0xFF800000) == 0x91000000 and rn in prev_adrp:
                tgt = prev_adrp[rn] + ((raw >> 10) & 0xFFF)
                if tgt in strmap:
                    note = f"  ; STR {strmap[tgt]!r}"
                    strings.append(f"{pc:#x} STR {strmap[tgt]!r}")
            elif (raw & 0xFFC00000) == 0xF9400000 and rn in prev_adrp:
                tgt = prev_adrp[rn] + (((raw >> 10) & 0xFFF) * 8)
                if tgt in strmap:
                    note = f"  ; STRPTR {strmap[tgt]!r}"
                    strings.append(f"{pc:#x} STRPTR {strmap[tgt]!r}")
        if insn.mnemonic in ("bl", "b") and insn.op_str.startswith("#"):
            try:
                tgt = int(insn.op_str[1:], 16)
            except ValueError:
                tgt = None
            if tgt is not None:
                note += f"  ; -> {sym_at(tgt)}"
                calls.append(f"{pc:#x} {insn.mnemonic} {sym_at(tgt)}")
        lines.append(f"{pc:#010x}: {insn.mnemonic:<8} {insn.op_str}{note}")

    header = [f"# {label}  {lo:#x}..{hi:#x}  ({hi-lo:#x} bytes, {len(lines)} insns)"]
    text = "\n".join(header + lines)
    if args.out:
        pathlib.Path(args.out).parent.mkdir(parents=True, exist_ok=True)
        pathlib.Path(args.out).write_text(text + "\n", encoding="utf-8")
    print(text)
    print("\n# --- string refs ---")
    for s in strings:
        print(s)
    print("\n# --- calls ---")
    for c in calls:
        print(c)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
