"""find_urls.py: scan protocol notes + poc dirs for activation endpoint URLs
(albert/deviceactivation/deviceservices) with surrounding context lines.
Zero-glob, pure pathlib walk with size cap to avoid timeouts.
"""
import pathlib
import re

ROOT = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch")
PATTERNS = [
    re.compile(rb"https?://[a-zA-Z0-9.\-]*(albert|deviceactivation|deviceservices|apple\.com/[a-zA-Z0-9/._-]*activat)[a-zA-Z0-9/._?=&%\-]*", re.I),
    re.compile(rb"(ActivationInfoXML|deviceActivation|devicesActivation|protocolVersion)", re.I),
]
MAX = 3_000_000
hits = 0
for p in ROOT.rglob("*"):
    if not p.is_file():
        continue
    if p.suffix.lower() not in (".py", ".md", ".txt", ".js", ".json", ".plist", ".xml", ".http", ".sh", ".php"):
        continue
    if "site-packages" in str(p) or ".git" in str(p) or ".playwright" in str(p):
        continue
    try:
        if p.stat().st_size > MAX:
            continue
        b = p.read_bytes()
    except OSError:
        continue
    for pat in PATTERNS:
        for m in pat.finditer(b):
            s = max(0, m.start() - 120)
            e = min(len(b), m.end() + 160)
            ctx = b[s:e].decode("utf-8", "replace").replace("\n", " ").replace("\r", "")
            print(f"--- {p.relative_to(ROOT)}")
            print(f"    {ctx}")
            hits += 1
            if hits > 120:
                raise SystemExit
