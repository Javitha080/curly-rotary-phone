"""Raw RSD check-in exchange against one shim, printing every plist response."""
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
TARGETS = [
    "com.apple.springboardservices.shim.remote",
    "com.apple.accessibility.axAuditDaemon.remoteserver.shim.remote",
    "com.apple.mobile.installation_proxy.shim.remote",
    "com.apple.mobile.house_arrest.shim.remote",
]


async def probe(rsd, name: str, report: dict) -> None:
    print(f"\n=== {name}")
    try:
        svc = await rsd.create_service_connection(rsd.get_service_port(name))
        await svc.start()
    except Exception as e:  # noqa: BLE001
        print(f"  connect ERR {type(e).__name__}: {e}")
        report[name] = f"connect ERR {type(e).__name__}: {e}"[:200]
        return
    try:
        await svc.send_plist({"Label": "pymobiledevice3", "ProtocolVersion": "2", "Request": "RSDCheckin"})
        for i in range(2):
            try:
                resp = await asyncio.wait_for(svc.recv_plist(), 8)
            except Exception as e:  # noqa: BLE001
                print(f"  recv[{i}] ERR {type(e).__name__}: {e}")
                report.setdefault(name, {})[f"recv{i}"] = f"ERR {type(e).__name__}: {e}"[:200]
                break
            print(f"  recv[{i}]: {repr(resp)[:500]}")
            report.setdefault(name, {})[f"recv{i}"] = repr(resp)[:400]
    except Exception as e:  # noqa: BLE001
        print(f"  exchange ERR {type(e).__name__}: {e}")
        report[name] = f"exchange ERR {type(e).__name__}: {e}"[:200]
    finally:
        try:
            await svc.close()
        except Exception:  # noqa: BLE001
            pass


async def main() -> int:
    from pymobiledevice3.remote.userspace_tunnel import UserspaceRsdTunnel

    C.ensure_dirs()
    report: dict = {"ts": C.now_iso()}
    tunnel = UserspaceRsdTunnel(serial=UDID)
    try:
        rsd = await asyncio.wait_for(tunnel.aopen(), 90)
        print(f"[+] rsd {rsd.product_version} ({rsd.product_build_version})")
        for name in TARGETS:
            await probe(rsd, name, report)
    finally:
        try:
            await tunnel.aclose()
        except Exception:  # noqa: BLE001
            pass

    ts = time.strftime("%Y%m%d-%H%M%S")
    out = C.SNAPSHOTS / f"rsd-shim-raw-{ts}.json"
    out.write_text(json.dumps(report, indent=1, default=str), encoding="utf-8")
    print(f"\n[*] {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
