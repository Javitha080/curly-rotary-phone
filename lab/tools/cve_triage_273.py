#!/usr/bin/env python3
"""27.3 CVE channel triage (fixed_in == 27.3, OPEN on 24B156).

Groups the 137 entries by catalog channel (surfaces) + primitive and prints:
  - radio/host/lan channels with full descriptions (reachable from our rig)
  - setup-web + kernel-interface + unmapped groups as component summaries
  - app-only group as component summary (spawn-channel-gated)

Output: lab/logs/cve-triage-273.txt
"""
import collections
import json
from pathlib import Path

CAT = Path("cve/catalog.json")
OUT = Path("lab/logs/cve-triage-273.txt")

def flat(v):
    if isinstance(v, list):
        return ",".join(str(x) for x in v) or "-"
    return str(v) if v is not None else "-"

def main():
    d = json.loads(CAT.read_text(encoding="utf-8"))
    e = [x for x in d["cves"] if x.get("fixed_in") == "27.3"]
    g = collections.defaultdict(list)
    for x in e:
        g[flat(x.get("surfaces"))].append(x)

    lines = [f"27.3 triage: {len(e)} OPEN entries on 24B156", ""]

    # radio/host channels: full detail (candidate live triggers)
    for ch in ("lan", "usb-host", "wifi-frame", "bt-radio", "baseband-radio"):
        for x in g.get(ch, []):
            desc = " ".join(x["description"].split())
            lines.append(f"[{ch}] {x['cve']} | {x['component']} | prim={flat(x.get('primitive'))} | impact={flat(x.get('impact_class'))}")
            lines.append(f"    {desc}")
            refs = x.get("references") or []
            for r in refs[:3]:
                lines.append(f"    ref: {r}")
            lines.append("")

    # grouped summaries for the rest
    for ch in ("setup-web", "kernel-interface", "app-only", "unmapped"):
        items = g.get(ch, [])
        lines.append(f"== {ch} ({len(items)}) ==")
        bycomp = collections.Counter(x["component"] for x in items)
        for comp, n in bycomp.most_common():
            cves = ", ".join(x["cve"] for x in items if x["component"] == comp)
            prims = sorted({flat(x.get("primitive")) for x in items if x["component"] == comp})
            lines.append(f"  {comp} x{n}: {cves}  prims={'/'.join(prims)}")
        lines.append("")

    OUT.write_text("\n".join(lines), encoding="utf-8")
    print("\n".join(lines[:80]))
    print(f"... full output -> {OUT} ({len(lines)} lines)")

if __name__ == "__main__":
    main()
