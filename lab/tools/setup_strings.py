"""Extract interesting strings from Setup.app without loading the whole binary.

    python lab/tools/setup_strings.py [--grep PATTERN]
"""
from __future__ import annotations

import argparse
import re
from pathlib import Path

BIN = Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\analysis\rootfs_extract"
           r"\Applications\Setup.app\Setup")

# FMIP / activation / dismissal / preference vocabulary.
DEFAULT = re.compile(
    r"FMIP|FindMy|find.?my|ActivationLock|activation.?lock|LockedToOwner|locked.?to.?owner|"
    r"FMIPLock|purplebuddy|PurpleBuddy|SetupAssistant|setup.?assistant|"
    r"dismiss|Dismiss|skip|Skip|bypass|Bypass|unlock|Unlock|"
    r"activation.?record|ActivationRecord|activation.?state|ActivationState|"
    r"AppleID|apple.?id|masked|Masked|owner|Owner|"
    r"Retail|Diagnostics|diagnostics|"
    r"preference|Preference|defaults|Defaults|"
    r"challenge|Challenge|proximity|Proximity",
    re.I,
)


def strings(data: bytes, minimum: int = 5):
    current = bytearray()
    for byte in data:
        if 32 <= byte < 127:
            current.append(byte)
        else:
            if len(current) >= minimum:
                yield current.decode("ascii", "replace")
            current = bytearray()
    if len(current) >= minimum:
        yield current.decode("ascii", "replace")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--grep", default=None)
    ap.add_argument("--min", type=int, default=5)
    ap.add_argument("--limit", type=int, default=4000)
    args = ap.parse_args()
    pattern = re.compile(args.grep, re.I) if args.grep else DEFAULT
    data = BIN.read_bytes()
    seen = set()
    shown = 0
    for text in strings(data, args.min):
        if text in seen:
            continue
        seen.add(text)
        if pattern.search(text):
            print(text)
            shown += 1
            if shown >= args.limit:
                break
    print(f"--- {shown} strings, {len(data)} bytes ---")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
