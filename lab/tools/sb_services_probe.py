"""Read-only SpringBoardServices probe: home-screen layout + orientation.

Sends only the classic read commands (getIconState / getInterfaceOrientation) to
com.apple.springboard.services. Never calls setIconState or a launch.

    python lab/tools/sb_services_probe.py
"""
from __future__ import annotations

import os

import argparse
import asyncio
import json
import pathlib
import sys
import time
import warnings

warnings.filterwarnings("ignore")

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
SERVICE = "com.apple.springboard.services"


async def collect_icons(node, out, depth=0):
    """Flatten the icon-state tree into {bundleId: pageIndex} where visible."""
    if isinstance(node, dict):
        bid = node.get("displayIdentifier") or node.get("bundleIdentifier")
        if bid:
            out.append(bid)
        for v in node.values():
            await collect_icons(v, out, depth + 1)
    elif isinstance(node, list):
        for v in node:
            await collect_icons(v, out, depth + 1)


async def run(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    ts = time.strftime("%Y%m%d-%H%M%S")
    ld = await create_using_usbmux(serial=UDID, pair_timeout=30)
    print(f"[*] {C.now_iso()} paired={ld.paired}")

    report: dict = {"ts": C.now_iso(), "udid": UDID, "commands": {}}
    try:
        attrs = await asyncio.wait_for(ld.get_service_connection_attributes(SERVICE), 8.0)
        print(f"[*] {SERVICE} attrs: {attrs}")
        report["attrs"] = {k: (v.hex() if isinstance(v, bytes) else v) for k, v in attrs.items()}

        conn = await ld.create_service_connection(attrs["Port"])
        try:
            for cmd in ("getInterfaceOrientation", "getIconState"):
                try:
                    await asyncio.wait_for(conn.send_plist({"command": cmd}), 6.0)
                    resp = await asyncio.wait_for(conn.recv_plist(), 12.0)
                except Exception as e:  # noqa: BLE001
                    print(f"  {cmd}: ERR {type(e).__name__}: {e}")
                    report["commands"][cmd] = f"ERR {type(e).__name__}: {e}"[:200]
                    continue

                if cmd == "getIconState":
                    ids: list[str] = []
                    await collect_icons(resp, ids)
                    report["commands"][cmd] = {"type": type(resp).__name__, "icon_count": len(ids),
                                               "icons": ids[:400]}
                    print(f"  getIconState: {type(resp).__name__}, icons={len(ids)}")
                    for bid in ids[:60]:
                        print(f"      {bid}")
                    p = C.CAPTURES / f"sb-iconstate-{ts}.json"
                    p.write_text(json.dumps(resp, indent=2, default=str), encoding="utf-8")
                    report["icon_state_file"] = str(p)
                else:
                    report["commands"][cmd] = resp
                    print(f"  {cmd}: {resp!r}")
        finally:
            try:
                await conn.close()
            except Exception:  # noqa: BLE001
                pass
    except Exception as e:  # noqa: BLE001
        print(f"[!] service failed: {type(e).__name__}: {e}")
        report["error"] = f"{type(e).__name__}: {e}"[:300]
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    out = C.SNAPSHOTS / f"sb-services-{ts}.json"
    out.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")
    print(f"[*] wrote {out}")
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="SpringBoardServices read probe")
    args = ap.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    raise SystemExit(main())
