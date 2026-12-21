"""Probe every service name in lockdownd's embedded launchd table.

svc_from_lockdown.py swept raw `com.apple.*` strings and missed every name
inside an embedded plist, because those runs start with `<key>` and failed the
startswith filter.  The embedded table also carries, per service,

    <key>AllowUnactivatedService</key> <true|false/>

which is a static prediction of whether an UNACTIVATED device (ours) will
start the service.  Live StartService tests both the name and the flag:

  - offered            -> new channel, flag prediction wrong or irrelevant
  - specific error     -> flag enforced, record the exact error string
  - InvalidService     -> name not a lockdown service

MCInstall (AllowUnactivatedService=false) is the priority target: it is the
profile-install service named in pymobiledevice3#794 as a setup-skip route.

Also reads two candidate gate-adjacent lockdown keys (isSupervised) as a
control -- reads are free.

Evidence: lab/snapshots/svc-embeddedtable-<stamp>.json
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import re
import sys
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack

LOCKDOWN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd")

TRIED_SNAP = C.SNAPSHOTS / "svc-fromlockdown-20261211-091256.json"

# MCInstall first: the setup-skip candidate
PRIORITY = ["com.apple.mobile.MCInstall"]


def parse_table() -> dict[str, bool | None]:
    """service name -> AllowUnactivatedService (None if absent)."""
    raw = LOCKDOWN.read_bytes()
    out: dict[str, bool | None] = {}
    for m in re.finditer(rb"<key>(com\.apple\.[^<]{3,90})</key>\s*<dict>(.*?)</dict>",
                         raw, re.S):
        name = m.group(1).decode()
        body = m.group(2)
        flag: bool | None = None
        fm = re.search(rb"<key>AllowUnactivatedService</key>\s*<(true|false)/>", body)
        if fm:
            flag = fm.group(1) == b"true"
        # first occurrence wins (tables can repeat keys)
        if name not in out:
            out[name] = flag
    return out


async def amain() -> int:
    C.ensure_dirs()
    table = parse_table()
    tried_before: set[str] = set()
    if TRIED_SNAP.exists():
        prev = json.loads(TRIED_SNAP.read_text(encoding="utf-8"))
        tried_before = set(prev.get("tried", {}))

    # priority first, then everything else not already tried
    rest = sorted(n for n in table if n not in PRIORITY and n not in tried_before)
    order = [n for n in PRIORITY if n in table] + rest
    print(f"embedded table: {len(table)} services; "
          f"{len(tried_before)} already tried; probing {len(order)}", flush=True)

    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    ev: dict = {"table": {k: table[k] for k in order}, "results": {}}
    try:
        # control reads first -- free, and confirms session is live
        for key in ("isSupervised", "IsSupervised", "ActivationState"):
            try:
                v = await ld.get_value(key=key)
                ev.setdefault("reads", {})[key] = v
                print(f"  read {key} = {v!r}", flush=True)
            except Exception as exc:  # noqa: BLE001
                ev.setdefault("reads", {})[key] = f"{type(exc).__name__}: {exc}"
                print(f"  read {key}: {type(exc).__name__}: {exc}", flush=True)

        for name in order:
            try:
                async with await asyncio.wait_for(
                        ld.start_lockdown_service(name), timeout=10) as svc:
                    port = (getattr(svc, "port", None)
                            or getattr(svc, "server_port", None) or "live")
                rec = f"OK port={port}"
                ev["results"][name] = {"result": rec,
                                       "allow_unactivated": table[name]}
                print(f"  {name:<52} {rec}  "
                      f"(allowUnactivated={table[name]})  <== NEW CHANNEL",
                      flush=True)
            except Exception as exc:  # noqa: BLE001
                rec = f"{type(exc).__name__}:{exc}"
                ev["results"][name] = {"result": rec,
                                       "allow_unactivated": table[name]}
                flag = table[name]
                print(f"  {name:<52} {rec[:90]}  (allowUnactivated={flag})",
                      flush=True)

        offered = [n for n, r in ev["results"].items()
                   if r["result"].startswith("OK")]
        print(f"\noffered {len(offered)} of {len(order)}")
        for n in offered:
            print(f"   NEW CHANNEL: {n}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"svc-embeddedtable-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        print("saved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=600)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
