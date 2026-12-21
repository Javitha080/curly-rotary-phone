import json
import pathlib

p = sorted(pathlib.Path("lab/logs").glob("ma-type-fuzz-*.jsonl"))[-1]
bad = ("Terminating app due to uncaught exception", "NSInvalidArgumentException",
       "EXC_BAD_ACCESS", "EXC_CRASH", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGILL",
       "Saved type", "panic", "Jetsam")
rows = []
for line in p.read_text(encoding="utf-8").splitlines():
    if not line.strip():
        continue
    r = json.loads(line)
    text = r["line"]
    if any(b in text for b in bad):
        rows.append(text)
print(p.name, "total lines:", sum(1 for _ in p.read_text(encoding='utf-8').splitlines()))
print("real fault lines:", len(rows))
for t in rows[:20]:
    print("  ", t[:300])
