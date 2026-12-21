#!/usr/bin/env python3
"""Dump details of one iPhone13,2 identity from a BuildManifest.plist."""
import plistlib
import sys


def short(v, n=120):
    if isinstance(v, (bytes, bytearray)):
        return "bytes[%d]:%s" % (len(v), bytes(v).hex())
    s = str(v)
    return s if len(s) <= n else s[:n] + "..."


def main(path):
    with open(path, "rb") as fh:
        bm = plistlib.load(fh)
    idents = bm.get("BuildIdentities", [])
    for ident in idents:
        info = ident.get("Info", {})
        if info.get("DeviceClass") == "d53gap":
            print("INFO:", {k: short(v) for k, v in info.items()})
            man = ident.get("Manifest", {})
            print("manifest keys (%d):" % len(man), sorted(man.keys())[:120])
            for k in sorted(man):
                kl = k.lower()
                if any(t in kl for t in ("sptm", "pagetablemonitor", "trustedexecutionmonitor", "ibss", "ibec", "iboot", "llb", "kernelcache")):
                    e = man[k]
                    print("--", k)
                    for ek, ev in e.items():
                        if ek == "Info":
                            print("   Info:", short(ev, 300))
                        else:
                            print("   %s: %s" % (ek, short(ev, 200)))
            break


if __name__ == "__main__":
    main(sys.argv[1])
