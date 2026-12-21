"""gate111 -- session latch analysis: callers of generateSession:/session getters
and the force flag passed to generateSession:.

Scans __TEXT for direct BL to the generateSession: IMP (0x100328d08), its objc
stub (0x100350760), session getter (0x100328e60), sessionHelloMessage getter
(0x100328eac), currentSessionDuration (0x100328c90), and prints the 12 insns
before each call site with symbol annotation.
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)

TARGETS = {
    0x100328d08: "generateSession: IMP",
    0x100350760: "objc_msgSend$generateSession:",
    0x100328e60: "session getter",
    0x100328eac: "sessionHelloMessage getter",
    0x100328c90: "currentSessionDuration",
    0x10032bc94: "createTunnel1SessionInfoWithCompletionBlock:",
}


def nearest_sym(m: M.MachO, va: int) -> str:
    best = None
    for addr, name in m.sym_by_addr.items():
        if addr <= va and (best is None or addr > best[0]):
            best = (addr, name)
    if best is None:
        return "?"
    return f"{best[1]} + 0x{va - best[0]:x}"


def main() -> int:
    m = M.MachO(str(BIN))
    d = m.data
    text = None
    for s in m.sections:
        if s["name"] == "__text":
            text = s
            break
    assert text
    base = text["addr"]
    size = text["size"]
    foff = text["offset"]

    # collect BL target -> call sites
    hits: dict[int, list[int]] = {}
    for i in range(0, size - 3, 4):
        w = struct.unpack_from("<I", d, foff + i)[0]
        if (w & 0xFC000000) != 0x94000000:
            continue
        imm = w & 0x03FFFFFF
        if imm & 0x02000000:
            imm -= 0x04000000
        target = (base + i + (imm << 2)) & 0xFFFFFFFFFFFFFFFF
        if target in TARGETS:
            hits.setdefault(target, []).append(base + i)

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = False
    md.skipdata = True

    for tgt, sites in sorted(hits.items()):
        print(f"\n=== {TARGETS[tgt]} @ {tgt:#x}: {len(sites)} BL call sites ===")
        for site in sites:
            start = site - 0x30
            code = d[foff + (start - base): foff + (start - base) + 0x34]
            print(f"\n-- site {site:#x} in {nearest_sym(m, site)}")
            for insn in md.disasm(code, start):
                mark = "  <==" if insn.address == site else ""
                print(f"   {insn.address:#x}: {insn.mnemonic:8s} {insn.op_str}{mark}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
