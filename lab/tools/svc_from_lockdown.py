"""Probe every service name lockdownd's own string table contains.

Two earlier enumeration passes used hand-guessed names (142 in pass 1, 7 in
pass 2).  Neither was derived from the binary, so a name lockdownd itself
carries could have been missed -- and several of its strings look exactly like
service names that were never sent:

    com.apple.afc.unrestricted          (distinct from the com.apple.afc we have)
    com.apple.mobile.FactoryServices
    com.apple.mobile.demo
    com.apple.mobile.debug
    com.apple.mobile.chaperone
    com.apple.mobile.ldbackup
    com.apple.mobile.ldpair
    com.apple.mobile.data_sync
    com.apple.mobile.software_behavior
    com.apple.mobile.restriction
    com.apple.mobile.tart
    com.apple.mobile.internal
    com.apple.mobile.ipod

Any one of these that starts is a new channel; the AFC variants matter most
because afcd's jail is chosen by which service name lockdownd hands out.

StartService either yields a port or InvalidServiceError -- nothing else.

Evidence: lab/snapshots/svc-fromlockdown-<stamp>.json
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

# already known-good from svc-enum2 -- do not re-test
ALREADY_OFFERED = {
    "com.apple.afc",
    "com.apple.mobile.diagnostics_relay",
    "com.apple.mobile.insecure_notification_proxy",
    "com.apple.mobile.notification_proxy",
    "com.apple.mobileactivationd",
    "com.apple.os_trace_relay",
    "com.apple.syslog_relay",
}


def names_from_binary() -> list[str]:
    raw = LOCKDOWN.read_bytes()
    strs = set(m.group().decode() for m in re.finditer(rb"[\x20-\x7e]{5,}", raw))
    out = sorted(s for s in strs if s.startswith("com.apple.") and "." in s[10:])
    return out


async def amain() -> int:
    C.ensure_dirs()
    cands = [n for n in names_from_binary() if n not in ALREADY_OFFERED]
    print(f"lockdownd names {len(names_from_binary())} com.apple.* strings; "
          f"{len(cands)} untested", flush=True)

    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    out: dict = {"tried": {}, "offered": {}}
    try:
        for name in cands:
            try:
                async with await asyncio.wait_for(
                        ld.start_lockdown_service(name), timeout=10) as svc:
                    port = (getattr(svc, "port", None)
                            or getattr(svc, "server_port", None) or "live")
                rec = f"OK port={port}"
                out["offered"][name] = rec
            except Exception as exc:  # noqa: BLE001
                rec = f"ERR:{type(exc).__name__}:{exc}"
            out["tried"][name] = rec
            mark = "   <== OFFERED" if name in out["offered"] else ""
            print(f"  {name:<48} {rec[:96]}{mark}", flush=True)

        print(f"\ntried {len(out['tried'])}, offered {len(out['offered'])}")
        for k in out["offered"]:
            print(f"   NEW CHANNEL: {k} -> {out['offered'][k]}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"svc-fromlockdown-{C.stamp()}.json"
        p.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
        print("saved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
