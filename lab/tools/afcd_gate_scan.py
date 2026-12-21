"""Scan the pulled afcd binary for strings that could gate content writes:
activation state, brick, entitlement, sandbox, policy checks."""
from __future__ import annotations

import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

CANDIDATES = [
    pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\afcd"),
    pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd"),
]

PATTERN = re.compile(
    rb"(ActivationState|BrickState|Unactivated|activation|afcd|write|Write|"
    rb"entitle|Entitle|sandbox|Sandbox|allow|deny|prohibit|Prohibit|"
    rb"UNKNOWN_ERROR|AFC_E_|EACCES|not permitted|read-only|readonly)",
    re.IGNORECASE,
)


def main() -> int:
    out_lines: list[str] = []
    for binpath in CANDIDATES:
        if not binpath.exists():
            out_lines.append(f"[!] missing {binpath}")
            continue
        data = binpath.read_bytes()
        out_lines.append(f"=== {binpath.name} ({len(data)} bytes) ===")
        seen: set[bytes] = set()
        for m in re.finditer(rb"[\x20-\x7e]{6,}", data):
            s = m.group()
            if PATTERN.search(s) and s not in seen:
                seen.add(s)
                out_lines.append(f"  0x{m.start():x}  {s.decode('ascii', 'replace')}")
    text = "\n".join(out_lines)
    out = C.LOGS / "afcd-write-gate-strings.txt"
    out.write_text(text + "\n", encoding="utf-8")
    print(text[:6000])
    print(f"\n[+] -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
