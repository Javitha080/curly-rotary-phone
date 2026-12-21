"""Probe how lockdownd answers the legacy Activate request shape.

Sends, on fresh connections: an unknown request, Deactivate, Activate with no
payload, Activate with an empty dict, and Activate with a non-record key. The
point is to see whether the connection drop is caused by the request name or by
the record contents.

Evidence: lab/snapshots/activate-shape-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402


async def attempt(ld, label: str, request: str, options):
    entry = {"label": label, "request": request}
    try:
        resp = await asyncio.wait_for(ld._request(request, options), timeout=20)
        entry["resp"] = str(resp)[:800]
    except Exception as exc:  # noqa: BLE001
        entry["exc"] = f"{type(exc).__name__}: {exc}"
    return entry


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    stamp = time.strftime("%Y%m%d-%H%M%S")
    steps = []
    for label, req, opts in [
        ("unknown", "XyzzyRequest", None),
        ("deactivate", "Deactivate", None),
        ("activate-empty", "Activate", None),
        ("activate-empty-dict", "Activate", {}),
        ("activate-wrong-key", "Activate", {"Nope": b"x"}),
    ]:
        ld = await create_using_usbmux()
        try:
            steps.append(await attempt(ld, label, req, opts))
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass
        print(steps[-1])
        await asyncio.sleep(0.8)

    out = C.SNAPSHOTS / f"activate-shape-{stamp}.json"
    out.write_text(json.dumps(steps, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
