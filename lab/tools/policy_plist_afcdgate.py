"""Extract the embedded service-policy plist from lockdownd (search for the
<plist> containing AllowUnactivatedService around file offset 0xb63bf) and
find string xrefs in afcd for GetActivationState / MobileActivation to locate
afcd's activation gate."""
from __future__ import annotations

import pathlib
import re
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM  # noqa: E402

C.setup_console()

LOCKDOWN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd"
)
AFCD = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\afcd"
)
TEXT_VA = 0x100000000


def dump_embedded_plist(data: bytes, anchor: int) -> str:
    # walk back to <?xml or <plist
    start = data.rfind(b"<?xml", 0, anchor + 200)
    if start < 0:
        start = data.rfind(b"<plist", 0, anchor + 200)
    if start < 0:
        return "[!] plist start not found"
    end = data.find(b"</plist>", anchor)
    if end < 0:
        return "[!] plist end not found"
    return data[start : end + 8].decode("utf-8", "replace")


def string_xrefs(data: bytes, needle: bytes) -> list[int]:
    """Return file offsets of adrp+add pairs that materialize &needle."""
    idx = data.find(needle)
    if idx < 0:
        return []
    str_va = TEXT_VA + idx
    str_page = str_va & ~0xFFF
    str_off = str_va & 0xFFF
    hits: list[int] = []
    for i in range(0, len(data) - 4, 4):
        w = struct.unpack_from("<I", data, i)[0]
        if (w & 0x9F000000) != 0x90000000:
            continue
        rd = w & 0x1F
        immlo = (w >> 29) & 0x3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        page = (i + TEXT_VA) & ~0xFFF
        if page + (imm << 12) != str_page:
            continue
        # look ahead for add xD, xN, #str_off with xN==rd
        for j in range(1, 8):
            w2 = struct.unpack_from("<I", data, i + j * 4)[0]
            if (w2 & 0xFFC00000) == 0x91000000:
                rd2 = w2 & 0x1F
                rn = (w2 >> 5) & 0x1F
                imm12 = (w2 >> 10) & 0xFFF
                if rn == rd and imm12 == str_off:
                    hits.append(i)
                    break
    return hits


def disasm_around(data: bytes, off: int, before: int, after: int) -> list[str]:
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    start = max(0, (off - before) & ~3)
    va = TEXT_VA + start
    out = []
    for insn in md.disasm(data[start : start + before + after], va):
        note = ""
        if insn.mnemonic == "bl":
            note = f"  ; bl {insn.op_str}"
        out.append(f"  {insn.address:#x}: {insn.mnemonic} {insn.op_str}{note}")
    return out


def main() -> int:
    lines: list[str] = []

    ld = LOCKDOWN.read_bytes()
    anchor = ld.find(b"AllowUnactivatedService")
    lines.append(f"=== lockdownd embedded policy plist (anchor {anchor:#x}) ===")
    lines.append(dump_embedded_plist(ld, anchor))
    lines.append("")

    # also the second plist region near AllowByProxy (0xb63bf)
    anchor2 = ld.find(b"<key>AllowByProxy</key>")
    if anchor2 >= 0 and anchor2 != anchor:
        lines.append(f"=== lockdownd AllowByProxy plist region ({anchor2:#x}) ===")
        lines.append(dump_embedded_plist(ld, anchor2))
        lines.append("")

    af = AFCD.read_bytes()
    for needle in (b"GetActivationState", b"RequestActivationState", b"com.apple.private.MobileActivation"):
        xrefs = string_xrefs(af, needle)
        lines.append(f"=== afcd xrefs to {needle!r}: {[hex(TEXT_VA + x) for x in xrefs]} ===")
        for x in xrefs[:4]:
            lines.extend(disasm_around(af, x, 0x40, 0x60))
            lines.append("  ---")

    text = "\n".join(lines)
    out = C.LOGS / "lockdown-policy-afcd-gate.txt"
    out.write_text(text + "\n", encoding="utf-8")
    print(text[:12000])
    print(f"\n[+] -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
