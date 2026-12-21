"""Bring up the no-root userspace RSD tunnel and probe the shimmed services.

Over the RSD transport each shim advertises
``com.apple.mobile.lockdown.remote.trusted``; shutdown of the plain lockdown
surface does not apply to these entries. The script only issues read commands.

    python lab/tools/rsd_probe.py
"""
from __future__ import annotations

import os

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
WANT = [
    "com.apple.springboardservices.shim.remote",
    "com.apple.accessibility.axAuditDaemon.remoteserver.shim.remote",
    "com.apple.mobile.installation_proxy.shim.remote",
    "com.apple.mobile.house_arrest.shim.remote",
    "com.apple.mobile.file_relay.shim.remote",
]


async def main() -> int:
    from pymobiledevice3.remote.userspace_tunnel import UserspaceRsdTunnel

    C.ensure_dirs()
    ts = time.strftime("%Y%m%d-%H%M%S")
    report: dict = {"ts": C.now_iso(), "udid": UDID, "steps": {}}

    tunnel = UserspaceRsdTunnel(serial=UDID)
    try:
        print("[*] opening userspace RSD tunnel ...", flush=True)
        rsd = await asyncio.wait_for(tunnel.aopen(), 90)
        print(f"[+] connected  version={rsd.product_version} build={rsd.product_build_version}")

        services = rsd.peer_info.get("Services", {})
        print(f"[*] services={len(services)}")
        report["services"] = sorted(services)
        for name in WANT:
            print(f"    {'OK ' if name in services else 'NO '} {name}")

        out = C.SNAPSHOTS / f"rsd-live-{ts}.json"
        out.write_text(json.dumps({"peer_info": rsd.peer_info, "services": sorted(services)},
                                  indent=1, default=str), encoding="utf-8")
        report["snapshot"] = str(out)

        # 1) SpringBoardServices over the shim
        try:
            svc = await asyncio.wait_for(
                rsd.start_lockdown_service("com.apple.springboardservices.shim.remote"), 20)
            print("[+] springboardservices shim connected:", type(svc).__name__)
            try:
                await asyncio.wait_for(svc.send_plist({"command": "getInterfaceOrientation"}), 10)
                resp = await asyncio.wait_for(svc.recv_plist(), 20)
                print(f"    getInterfaceOrientation -> {resp!r}")
                report["steps"]["orientation"] = repr(resp)[:300]
            except Exception as e:  # noqa: BLE001
                print(f"    getInterfaceOrientation ERR {type(e).__name__}: {e}")
                report["steps"]["orientation"] = f"ERR {type(e).__name__}: {e}"[:300]
            try:
                await asyncio.wait_for(svc.send_plist({"command": "getIconState",
                                                       "formatVersion": "2"}), 10)
                resp = await asyncio.wait_for(svc.recv_plist(), 20)
                keys = list(resp.keys()) if isinstance(resp, dict) else type(resp).__name__
                print(f"    getIconState -> {keys}")
                p = C.CAPTURES / f"rsd-iconstate-{ts}.json"
                p.write_text(json.dumps(resp, indent=1, default=str), encoding="utf-8")
                report["steps"]["iconstate"] = f"ok {type(resp).__name__} -> {p}"
                print(f"    saved {p}")
            except Exception as e:  # noqa: BLE001
                print(f"    getIconState ERR {type(e).__name__}: {e}")
                report["steps"]["iconstate"] = f"ERR {type(e).__name__}: {e}"[:300]
            finally:
                try:
                    await svc.close()
                except Exception:  # noqa: BLE001
                    pass
        except Exception as e:  # noqa: BLE001
            print(f"[!] springboardservices shim failed: {type(e).__name__}: {e}")
            report["steps"]["sbservice"] = f"ERR {type(e).__name__}: {e}"[:300]

        # 2) axAuditDaemon reachability (connect only; no protocol traffic yet)
        try:
            ax = await asyncio.wait_for(
                rsd.start_lockdown_service(
                    "com.apple.accessibility.axAuditDaemon.remoteserver.shim.remote"), 20)
            print("[+] axAuditDaemon shim connected:", type(ax).__name__)
            report["steps"]["axaudit"] = "connected"
            try:
                await ax.close()
            except Exception:  # noqa: BLE001
                pass
        except Exception as e:  # noqa: BLE001
            print(f"[!] axAuditDaemon shim failed: {type(e).__name__}: {e}")
            report["steps"]["axaudit"] = f"ERR {type(e).__name__}: {e}"[:300]

    except Exception as e:  # noqa: BLE001
        print(f"[!] tunnel failed: {type(e).__name__}: {e}")
        report["steps"]["tunnel"] = f"ERR {type(e).__name__}: {e}"[:400]
    finally:
        try:
            await tunnel.aclose()
        except Exception:  # noqa: BLE001
            pass

    out = C.SNAPSHOTS / f"rsd-probe-{ts}.json"
    out.write_text(json.dumps(report, indent=1, default=str), encoding="utf-8")
    print(f"[*] wrote {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
