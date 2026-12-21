#!/usr/bin/env python3
"""Read a BuildManifest.plist, report build identity and which device classes carry
SPTM/TXM components. Optionally match local bootloader files by digest.

Usage: bm_sptm.py <BuildManifest.plist> [file-to-match ...]
"""
import hashlib
import plistlib
import sys


def digest_bytes(v):
    return v if isinstance(v, (bytes, bytearray)) else b""


def main():
    path = sys.argv[1]
    with open(path, "rb") as fh:
        bm = plistlib.load(fh)
    print("== %s" % path)
    print("ProductVersion=%s ProductBuildVersion=%s ProductType=%s" % (
        bm.get("ProductVersion"), bm.get("ProductBuildVersion"), bm.get("ProductType")))
    idents = bm.get("BuildIdentities", [])
    print("identities=%d" % len(idents))
    # digest index for matching local files
    dmap = {}
    for ident in idents:
        for k, v in (ident.get("Manifest") or {}).items():
            d = v.get("Digest")
            if isinstance(d, (bytes, bytearray)):
                dmap.setdefault((len(d), bytes(d)), []).append((ident.get("Info", {}).get("DeviceClass"), k))

    rows = []
    for ident in idents:
        info = ident.get("Info", {})
        dc = info.get("DeviceClass", "?")
        man = ident.get("Manifest") or {}
        keys = sorted(k for k in man if ("PageTableMonitor" in k or "TrustedExecutionMonitor" in k
                                         or "SPTM" in k or "TXM" in k))
        rows.append((dc, info.get("DeviceType"), ident.get("Variant"), keys))

    # per-device-class summary: all keys seen or none
    seen = {}
    for dc, dt, var, keys in rows:
        entry = seen.setdefault(dc, {"dt": dt, "with": set(), "without": 0, "keys": set()})
        if keys:
            entry["with"].add(var)
            entry["keys"].update(keys)
        else:
            entry["without"] += 1

    for dc in sorted(seen):
        e = seen[dc]
        print("DC %-8s type=%-12s idents_with=%d idents_without=%d keys=%s" % (
            dc, e["dt"], len(e["with"]), e["without"], sorted(e["keys"])))

    # print one full identity for iPhone13,2
    for ident in idents:
        info = ident.get("Info", {})
        if info.get("DeviceClass") == "d53gap":
            man = ident.get("Manifest") or {}
            keys = sorted(k for k in man if ("PageTableMonitor" in k or "TrustedExecutionMonitor" in k
                                             or "SPTM" in k or "TXM" in k))
            print("d53gap example: DeviceType=%s Variant=%s BuildNumber=%s keys=%s" % (
                info.get("DeviceType"), ident.get("Variant"), info.get("BuildNumber"), keys))
            break

    for local in sys.argv[2:]:
        with open(local, "rb") as fh:
            d = fh.read()
        hits = []
        for alg in ("sha1", "sha256"):
            dg = getattr(hashlib, alg)(d).digest()
            for (ln, b), where in dmap.items():
                if b == dg:
                    hits.append((alg, len(dg), where[:6]))
        print("LOCAL %s size=%d sha256=%s matches=%s" % (
            local, len(d), hashlib.sha256(d).hexdigest().upper()[:32], hits[:6]))


if __name__ == "__main__":
    main()
