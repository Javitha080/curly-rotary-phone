"""Distinct mobileactivationd log messages in the record-fuzz capture."""
import json
import pathlib
import re
import collections

root = pathlib.Path(__file__).resolve().parents[1]
path = sorted((root / "logs").glob("ma-record-fuzz-*.jsonl"))[-1]
rows = [json.loads(x)["line"] for x in path.read_text(encoding="utf-8").splitlines() if x.strip()]
pat = re.compile(r"iPhone mobileactivationd(?:\([^)]*\))?\[\d+\] <\w+>: (.*)")
counts: collections.Counter = collections.Counter()
for line in rows:
    m = pat.search(line)
    if m:
        msg = re.sub(r"0x[0-9a-f]+", "0xX", m.group(1))
        msg = re.sub(r"\d+", "N", msg)
        counts[msg[:110]] += 1
for msg, n in counts.most_common(30):
    print(f"{n:4}  {msg}")
