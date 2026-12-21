"""Read captured actinfo field lengths + check signActRequest bytes."""
import pathlib
import plistlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
p = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\hs-actinfo-20261214-210530.plist")
d = plistlib.loads(p.read_bytes())
for k, v in d.items():
    if isinstance(v, (bytes, bytearray)):
        print("%-24s len=%-6d head=%s" % (k, len(v), bytes(v)[:16].hex()))
    else:
        print("%-24s %s" % (k, type(v).__name__))
# signActRequest detail
sa = d.get("signActRequest")
if sa:
    print("\nsignActRequest full hex:", bytes(sa).hex())
# ActivationInfoXML inner keys
try:
    inner = plistlib.loads(d["ActivationInfoXML"])
    print("\nActivationInfoXML keys:", list(inner.keys()))
    for k, v in inner.items():
        if isinstance(v, dict):
            print("  %s: %s" % (k, list(v.keys())))
except Exception as e:
    print("xml parse fail:", e)
