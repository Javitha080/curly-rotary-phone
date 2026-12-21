#!/usr/bin/env python3
"""A3: find all code xrefs to key slots / CFStrings / error strings."""
from __future__ import annotations

import pathlib
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import macho_tool as M  # noqa: E402
import fixups as F  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)

TARGETS = {
    0x1003d1460: "slot kMAOptionsSkipCertificateValidation",
    0x1003f3cc8: "CFSTR SkipCertificateValidation",
    0x1003d1678: "slot kMAEnforceValidActivationRecordKey",
    0x1003f44a8: "CFSTR EnforceValidActivationRecord",
    0x1003d1758: "slot kMAEnforceValidActivationRecordOverrideValue",
    0x1003f47e8: "CFSTR EnforceValidActivationRecordOverrideValue",
    0x1003f35c8: "CFSTR Failed to verify activation record certificate.",
}


def main() -> int:
    m = M.MachO(str(BIN))
    sec = next(s for s in m.sections if s["name"] == "__text")
    tva = sec["addr"]
    code = m.data[sec["offset"]:sec["offset"] + sec["size"]]

    syms = sorted((a, n) for a, n in m.sym_by_addr.items() if isinstance(n, str))

    # address -> (adrp target page) per register, reset naively at each symbol? we just
    # track last adrp per reg; arm64 code between adrp and add is typically adjacent.
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    pages: dict[str, int] = {}
    hits: dict[int, list[tuple[int, str]]] = {t: [] for t in TARGETS}
    for ins in md.disasm(code, tva):
        mn, ops = ins.mnemonic, ins.op_str
        if mn == "adrp":
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) == 2:
                try:
                    pages[parts[0]] = int(parts[1].lstrip("#"), 16)
                except ValueError:
                    pass
        elif mn in ("add", "ldr", "str"):
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) >= 2 and parts[1] in pages:
                try:
                    if mn == "add" and len(parts) == 3 and parts[2].startswith("#"):
                        tgt = pages[parts[1]] + int(parts[2].lstrip("#"), 16)
                        if tgt in hits:
                            hits[tgt].append((ins.address, f"{mn} {ops}"))
                    elif "[" in ops and "]" in ops:
                        inside = ops[ops.index("[") + 1:ops.index("]")]
                        ip = [p.strip() for p in inside.split(",")]
                        base = pages[parts[1]]
                        off = 0
                        if len(ip) == 2 and ip[1].startswith("#"):
                            off = int(ip[1].lstrip("#"), 16)
                        tgt = base + off
                        if tgt in hits:
                            hits[tgt].append((ins.address, f"{mn} {ops}"))
                except ValueError:
                    pass

    for t, label in TARGETS.items():
        print(f"== {label} @ 0x{t:x} ==")
        for pc, text in hits[t]:
            print(f"  0x{pc:x}  {text}  in {m.symbol_at(pc)}")
        if not hits[t]:
            print("  (none)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
