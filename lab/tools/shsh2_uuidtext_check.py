"""Inspect dropped SHSH2 blob + diagnose uuidtext lookup convention for unifiedlog_iterator.

1) SHSH2: dump all plist keys/values, compare ECID/nonce/generator/device/build
   against the earlier plist blob if present.
2) uuidtext: for each failing catalog entry in mini-1B-v4.err.txt, test existence
   under Apple layout (uuidtext/XX/<30hex>) and full-32hex layout (uuidtext/XX/<32hex>).
"""
import hashlib
import pathlib
import re
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

ROOT = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch")
ARCHIVE = ROOT / "lab" / "logs" / "ostrace-20261212-102748.logarchive"
ERR = ROOT / "lab" / "logs" / "mini-1B-v4.err.txt"
SHSH2 = ROOT / "<ECID>_iPhone13,2_d53gap_27.2.1-24B156_a24f227b7f81fe17290130f86667ef2bd90ef5a10a5181b65ae57dff146c9084.shsh2"
OLD_BLOB = ROOT / "iPhone13,2_27.2.1(24B156)_001A20C201FA001E(<ECID>).plist"

# ---------- 1) SHSH2 ----------
import plistlib

print("=" * 20, "SHSH2 inspection", "=" * 20)
d = plistlib.loads(SHSH2.read_bytes())
for k in sorted(d.keys()):
    v = d[k]
    if isinstance(v, bytes):
        print(f"{k}: bytes len={len(v)} sha256={hashlib.sha256(v).hexdigest()}")
    else:
        print(f"{k}: {v!r}")

if OLD_BLOB.exists():
    print("--- compare with earlier plist blob ---")
    o = plistlib.loads(OLD_BLOB.read_bytes())
    ok = [k for k in o if k in d]
    same = [k for k in ok if o[k] == d[k]]
    diff = [k for k in ok if o[k] != d[k]]
    print(f"shared keys: {len(ok)}  identical: {len(same)}  differing: {diff}")
    for k in diff:
        ov, nv = o[k], d[k]
        if isinstance(ov, bytes) and isinstance(nv, bytes):
            print(f"  {k}: old len={len(ov)} sha={hashlib.sha256(ov).hexdigest()[:16]}  new len={len(nv)} sha={hashlib.sha256(nv).hexdigest()[:16]}")
        else:
            print(f"  {k}: old={ov!r} new={nv!r}")
    print(f"old-only keys: {sorted(set(o) - set(d))}")
    print(f"new-only keys: {sorted(set(d) - set(o))}")

# ---------- 2) uuidtext convention ----------
print("=" * 20, "uuidtext lookup", "=" * 20)
if not ERR.exists():
    print("err file missing:", ERR)
    sys.exit(0)

entries = set()
for line in ERR.read_text(encoding="utf-8", errors="replace").splitlines():
    m = re.search(r"UUIDText file for entry: ([0-9A-Fa-f]+)", line)
    if m:
        entries.add(m.group(1).upper())
print("distinct failing entries:", len(entries))

exists30 = exists32 = missing30 = missing32 = 0
both = 0
samples = []
for e in entries:
    if len(e) != 32:
        continue
    d30 = ARCHIVE / "uuidtext" / e[:2] / e[2:]
    d32 = ARCHIVE / "uuidtext" / e[:2] / e
    if d30.exists():
        exists30 += 1
    else:
        missing30 += 1
        if len(samples) < 5:
            samples.append(("missing30", e))
    if d32.exists():
        exists32 += 1
    else:
        missing32 += 1
    if d30.exists() and d32.exists():
        both += 1
print(f"Apple 30hex layout exists: {exists30} / missing: {missing30}")
print(f"full 32hex layout exists:  {exists32} / missing: {missing32}")
print(f"both: {both}")
for s in samples:
    print("  ", s)

# uuidtext tree inventory (robust walk)
n_real = n_ad = n30 = n32 = nzero = 0
sizes = []
ut = ARCHIVE / "uuidtext"
for p in ut.rglob("*"):
    if not p.is_file():
        continue
    if p.name.startswith("._"):
        n_ad += 1
        continue
    n_real += 1
    ln = len(p.name)
    if ln == 30:
        n30 += 1
    elif ln == 32:
        n32 += 1
    if p.stat().st_size == 0:
        nzero += 1
    sizes.append(p.stat().st_size)
print(f"uuidtext tree: real={n_real} (30hex={n30} 32hex={n32}) appledouble={n_ad} zero={nzero}")
if sizes:
    sizes.sort()
    print(f"size min={sizes[0]} median={sizes[len(sizes)//2]} max={sizes[-1]}")
