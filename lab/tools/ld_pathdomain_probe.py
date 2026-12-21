"""Probe lockdownd SetValue with path-shaped domains.

Question: does a '/'-containing domain get routed through CFPreferences (a
path-to-plist domain) instead of the lockdown data ark? If yes, SetValue is a
host file-placement primitive for an absolute path -- the missing piece for
planting mobileactivationd's /Library/internal/data_ark.plist.

Verification is independent of lockdownd: any candidate path under
/private/var/mobile/Media is read back through AFC, which is rooted exactly
there and talks to afcd, not lockdownd.

Evidence: lab/snapshots/ld-pathdomain-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import warnings
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import _common as C  # noqa: E402

warnings.filterwarnings("ignore")

MEDIA = "/private/var/mobile/Media"


def flat(v):
    if isinstance(v, bytes):
        return {"type": "bytes", "len": len(v), "sha256": C.sha256(v)}
    if isinstance(v, dict):
        return {k: flat(x) for k, x in v.items()}
    if isinstance(v, list):
        return [flat(x) for x in v]
    return v


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    C.ensure_dirs()
    ld = await create_using_usbmux()
    afc = AfcService(ld)
    await afc.connect()

    snap = {
        "started": C.now_iso(),
        "baseline_state": None,
        "baseline_media": [],
        "cases": [],
        "afc_after": {},
        "contents": {},
        "cleanup": {},
        "final_state": None,
    }

    async def get(key, domain=None):
        try:
            return flat(await asyncio.wait_for(ld.get_value(domain=domain, key=key), 8))
        except Exception as e:  # noqa: BLE001
            return {"error": f"{type(e).__name__}: {e}"}

    async def setv(value, key, domain):
        try:
            r = await asyncio.wait_for(
                ld.set_value(value, domain=domain, key=key), 8)
            return {"response": flat(r)}
        except Exception as e:  # noqa: BLE001
            return {"error": f"{type(e).__name__}: {e}"}

    async def afc_stat(path):
        try:
            st = await asyncio.wait_for(afc.stat(path), 8)
            if isinstance(st, dict):
                st = {k: st.get(k) for k in
                      ("st_size", "st_mode", "st_ifmt", "st_mtime") if k in st}
            return {"ok": True, "stat": flat(st)}
        except Exception as e:  # noqa: BLE001
            return {"ok": False, "error": f"{type(e).__name__}: {e}"}

    try:
        snap["baseline_state"] = await get("ActivationState")
        try:
            names = await asyncio.wait_for(afc.listdir("/"), 8)
            snap["baseline_media"] = sorted(names)
        except Exception as e:  # noqa: BLE001
            snap["baseline_media"] = f"ERR {type(e).__name__}: {e}"

        cases = [
            ("abs_plist", MEDIA + "/xe0n_pathdomain.plist",
             "Xe0nPathProbe", "PathDomainWorks"),
            ("abs_noext", MEDIA + "/xe0n_pathdomain",
             "Xe0nPathProbe2", "PathDomainWorks2"),
            ("rel_slash", "foo/bar", "Xe0nPathProbe3", "PathDomainWorks3"),
        ]
        for name, domain, key, value in cases:
            c = {"name": name, "domain": domain, "key": key}
            c["set"] = await setv(value, key, domain)
            c["get"] = await get(key, domain)
            snap["cases"].append(c)
            print(f"== {name}: domain={domain!r}")
            print(f"   set: {json.dumps(c['set'], default=str)[:400]}")
            print(f"   get: {json.dumps(c['get'], default=str)[:300]}")

        # Independent oracle: AFC view of Media root.
        for p in ("/xe0n_pathdomain.plist", "/xe0n_pathdomain",
                  "/foo/bar"):
            snap["afc_after"][p] = await afc_stat(p)
            print(f"   afc stat {p}: {json.dumps(snap['afc_after'][p], default=str)[:300]}")
        try:
            names = await asyncio.wait_for(afc.listdir("/"), 8)
            snap["media_after"] = sorted(names)
            snap["media_new"] = [n for n in snap["media_after"]
                                 if n not in (snap["baseline_media"] or [])]
        except Exception as e:  # noqa: BLE001
            snap["media_after"] = f"ERR {type(e).__name__}: {e}"

        try:
            data = await asyncio.wait_for(
                afc.get_file_contents("/xe0n_pathdomain.plist"), 8)
            snap["contents"]["/xe0n_pathdomain.plist"] = {
                "len": len(data),
                "head": data[:300].decode("utf-8", "replace"),
                "sha256": C.sha256(data),
            }
            print(f"== AFC content: {snap['contents']['/xe0n_pathdomain.plist']['head']!r}")
        except Exception as e:  # noqa: BLE001
            snap["contents"]["/xe0n_pathdomain.plist"] = \
                f"ERR {type(e).__name__}: {e}"

        # Cleanup: remove test keys and any files that appeared.
        for name, domain, key, value in cases:
            try:
                snap["cleanup"][domain] = flat(await asyncio.wait_for(
                    ld.remove_value(domain=domain, key=key), 8))
            except Exception as e:  # noqa: BLE001
                snap["cleanup"][domain] = f"ERR {type(e).__name__}: {e}"
        for p in ("/xe0n_pathdomain.plist", "/xe0n_pathdomain", "/foo/bar"):
            try:
                await afc.rm(p)
                snap["cleanup"][p] = "removed"
            except Exception:
                snap["cleanup"][p] = "absent"
        snap["final_state"] = await get("ActivationState")

        out = C.SNAPSHOTS / f"ld-pathdomain-{C.stamp()}.json"
        out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
        print(f"[*] evidence: {out}")
    finally:
        try:
            await afc.close()
        except Exception:
            pass
        try:
            await ld.close()
        except Exception:
            pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
