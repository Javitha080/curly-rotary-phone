"""Dump handshake capture keys/sizes + newest handshake (read-only)."""
import pathlib
import plistlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

paths = [
    pathlib.Path(r"lab\logs\hs-resp-20261214-210530.plist"),
]
# also find any other handshake captures
for p in sorted(pathlib.Path(r"lab\logs").glob("hs-*")):
    if p not in paths and p.suffix in (".plist", ".bin"):
        paths.append(p)

for p in paths:
    print("== %s (%d bytes)" % (p, p.stat().st_size))
    try:
        d = plistlib.loads(p.read_bytes())
    except Exception as e:  # noqa: BLE001
        print("   parse fail: %s" % e)
        # try as inner Value dict
        continue
    if isinstance(d, dict):
        for k in sorted(d):
            v = d[k]
            if isinstance(v, (bytes, bytearray)):
                print("   %-32s bytes[%d] head=%s" % (
                    k, len(v), bytes(v[:8].hex())))
            elif isinstance(v, dict):
                print("   %-32s dict keys=%s" % (k, sorted(v)))
            else:
                s = repr(v)
                print("   %-32s %s" % (k, s[:100]))
    else:
        print("   type=%s" % type(d))
