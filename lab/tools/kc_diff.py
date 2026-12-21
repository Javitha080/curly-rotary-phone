"""Diff two kernel collections at section granularity.

Usage:
    python lab/tools/kc_diff.py <old.bin> <new.bin> [--json out.json]

Reports:
  - whole-image diff runs
  - per-kext section hash changes
  - for each differing byte run, the kext/section that contains it
"""
from __future__ import annotations

import hashlib
import json
import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import kc_parse as K


def sections_index(path: pathlib.Path) -> tuple[bytes, list[dict]]:
    buf = path.read_bytes()
    hdr = K.parse_header(buf, 0)
    entries = []
    for cmd, cmdsize, p in K.iter_commands(buf, hdr):
        if cmd != K.LC_FILESET_ENTRY:
            continue
        fileoff = K.u64(buf, p + 16)
        name_off = K.u32(buf, p + 24)
        entries.append((K.cstr(buf, p + name_off), fileoff))
    entries.sort(key=lambda e: e[1])
    index = []
    for i, (name, fileoff) in enumerate(entries):
        sub = K.parse_header(buf, fileoff)
        for sec in K.section_info(buf, sub):
            if sec["size"] and sec["offset"]:
                index.append({
                    "kext": name,
                    "seg": sec["segname"],
                    "sect": sec["sectname"],
                    "offset": sec["offset"],
                    "size": sec["size"],
                })
    index.sort(key=lambda s: s["offset"])
    return buf, index


def locate(index: list[dict], off: int) -> dict | None:
    # Sections overlap (PRELINK_INFO spans the packed kext __TEXT blobs), so a
    # sorted binary search can miss the containing section. Pick the smallest
    # containing range; the section count is small enough for a linear scan.
    best = None
    for cand in index:
        if cand["offset"] <= off < cand["offset"] + cand["size"]:
            if best is None or cand["size"] < best["size"]:
                best = cand
    return best


def diff_runs(a: bytes, b: bytes) -> list[tuple[int, int]]:
    runs = []
    start = None
    for i in range(min(len(a), len(b))):
        if a[i] != b[i]:
            if start is None:
                start = i
        elif start is not None:
            runs.append((start, i))
            start = None
    if start is not None:
        runs.append((start, min(len(a), len(b))))
    return runs


def main() -> int:
    args = sys.argv[1:]
    if len(args) < 2:
        print(__doc__)
        return 2
    old_path, new_path = pathlib.Path(args[0]), pathlib.Path(args[1])
    as_json = None
    if "--json" in args:
        as_json = pathlib.Path(args[args.index("--json") + 1])

    old, old_idx = sections_index(old_path)
    new, new_idx = sections_index(new_path)
    print(f"old {old_path.name} {len(old)} bytes sha256={hashlib.sha256(old).hexdigest()}")
    print(f"new {new_path.name} {len(new)} bytes sha256={hashlib.sha256(new).hexdigest()}")

    runs = diff_runs(old, new)
    total = sum(e - s for s, e in runs)
    print(f"differing bytes: {total} in {len(runs)} runs")

    grouped: dict[tuple[str, str, str], dict] = {}
    for s, e in runs:
        hit = locate(old_idx, s) or locate(new_idx, s)
        key = (hit["kext"], hit["seg"], hit["sect"]) if hit else ("<unmapped>", "", "")
        g = grouped.setdefault(key, {"bytes": 0, "runs": 0, "first": s, "last": e})
        g["bytes"] += e - s
        g["runs"] += 1
        g["last"] = e
    print("\nchanged sections:")
    for key, g in sorted(grouped.items(), key=lambda kv: -kv[1]["bytes"]):
        print(f"  {key[0]:58} {key[1]}/{key[2]:18} {g['bytes']:5d} B in {g['runs']:3d} run(s) @ {g['first']:#x}..{g['last']:#x}")

    old_kexts = {k["name"]: k for k in K.parse_kc(old_path)[0]}
    new_kexts = {k["name"]: k for k in K.parse_kc(new_path)[0]}
    changed = []
    for name in sorted(set(old_kexts) | set(new_kexts)):
        a, b = old_kexts.get(name), new_kexts.get(name)
        if not a or not b:
            changed.append({"name": name, "status": "added" if b else "removed"})
            continue
        secs = {}
        for sec in set(a["hashes"]) | set(b["hashes"]):
            ha, hb = a["hashes"].get(sec), b["hashes"].get(sec)
            if ha != hb:
                secs[sec] = {"old": ha, "new": hb}
        if a["sha256_text"] != b["sha256_text"] or secs:
            changed.append({
                "name": name,
                "status": "modified",
                "text_blob": a["sha256_text"] != b["sha256_text"],
                "sections": secs,
            })
    print(f"\nkext-level changes: {len(changed)}")
    for c in changed:
        if c["status"] != "modified":
            print(f"  {c['status']:8} {c['name']}")
        else:
            detail = ",".join(c["sections"]) or "text-blob only"
            print(f"  modified {c['name']:58} {detail}")

    if as_json:
        as_json.write_text(json.dumps({
            "old": str(old_path), "new": str(new_path),
            "old_sha256": hashlib.sha256(old).hexdigest(),
            "new_sha256": hashlib.sha256(new).hexdigest(),
            "diff_bytes": total, "runs": len(runs),
            "changed_sections": [
                {"kext": k[0], "segment": k[1], "section": k[2], **v}
                for k, v in grouped.items()
            ],
            "kext_changes": changed,
        }, indent=1) + "\n", encoding="utf-8")
        print(f"[*] wrote {as_json}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
