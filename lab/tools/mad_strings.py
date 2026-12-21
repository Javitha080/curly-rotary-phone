"""Enumerate MAD command/selector strings from the mobileactivationd binary.

Evidence: lab/logs/mad_strings.txt
"""
import pathlib
import re
import sys

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
OUT = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\mad_strings.txt")

data = BIN.read_bytes()
print(f"size {len(data)}")

# printable runs >= 6
strings = re.findall(rb"[\x20-\x7e]{6,}", data)
strs = [s.decode("ascii", "replace") for s in strings]
print(f"strings {len(strs)}")

lines = []
lines.append(f"# mad_strings {len(strs)} total")

def add(tag, pat):
    hits = sorted({s for s in strs if re.search(pat, s, re.I)})
    lines.append(f"\n## {tag} ({len(hits)})")
    for h in hits:
        lines.append("  " + h)

add("Request-ish", r"Request\b|Request$")
add("selector-ish", r"^_(handle|dealwith|copy|create|get|set)[A-Za-z_]+$")
add("ark/state", r"data_ark|activationstate|brickstate|activation record|hactivation")
add("domain", r"^com\.apple\.[a-z0-9.]+$")

OUT.write_text("\n".join(lines), encoding="utf-8")
print(f"wrote {OUT} ({len(lines)} lines)")
for ln in lines:
    print(ln)
