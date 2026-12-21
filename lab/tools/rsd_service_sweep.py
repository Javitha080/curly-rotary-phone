"""Sweep every service the live RSD advertises and record its check-in verdict.

Each RSD shim is probed with the standard handshake:

    connect(port) -> RSDCheckin -> (device echo) -> (device StartService result)

An ``Error`` in the StartService result is the device-side gate (the same
``ServiceProhibited`` lockdownd applies to the underlying service). A clean
StartService means the surface is reachable over the tunnel.

Read-only: only the check-in is sent; no service-specific command follows.

    python lab/tools/rsd_service_sweep.py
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

# Control plane: opening these inside the tunnel can disturb the tunnel itself.
SKIP = {
    "com.apple.internal.devicecompute.CoreDeviceProxy.shim.remote",
    "com.apple.dt.remotepairingdeviced.lockdown.shim.remote",
}

PRIORITY = [
    "com.apple.mobileactivationd.shim.remote",
    "com.apple.mobile.lockdown.shim.remote",
    "com.apple.springboardservices.shim.remote",
    "com.apple.accessibility.axAuditDaemon.remoteserver.shim.remote",
    "com.apple.mobile.diagnostics_relay.shim.remote",
    "com.apple.iosdiagnostics.relay.shim.remote",
    "com.apple.afc.shim.remote",
    "com.apple.crashreportcopymobile.shim.remote",
    "com.apple.crashreportmover.shim.remote",
    "com.apple.mobile.installation_proxy.shim.remote",
    "com.apple.mobile.house_arrest.shim.remote",
    "com.apple.mobile.file_relay.shim.remote",
    "com.apple.misagent.shim.remote",
    "com.apple.amfi.lockdown.shim.remote",
    "com.apple.webinspector.shim.remote",
    "com.apple.PurpleReverseProxy.Ctrl.shim.remote",
    "com.apple.PurpleReverseProxy.Conn.shim.remote",
    "com.apple.mobile.MCInstall.shim.remote",
    "com.apple.companion_proxy.shim.remote",
    "com.apple.carkit.service.shim.remote",
]


def _short(obj, n: int = 400) -> str:
    s = repr(obj)
    return s if len(s) <= n else s[:n] + f"...<{len(s)}>"


async def probe(rsd, name: str, port: int) -> dict:
    t0 = time.monotonic()
    rec: dict = {"port": port}
    svc = None
    try:
        svc = await asyncio.wait_for(rsd.create_service_connection(port), 4)
        checkin = {"Label": "pymobiledevice3", "ProtocolVersion": "2", "Request": "RSDCheckin"}
        try:
            r1 = await asyncio.wait_for(svc.send_recv_plist(checkin), 4)
            rec["r1"] = _short(r1, 200)
        except Exception as e:  # noqa: BLE001
            rec["r1"] = f"ERR {type(e).__name__}: {e}"
            rec["verdict"] = "NO_CHECKIN_REPLY"
            return rec
        try:
            r2 = await asyncio.wait_for(svc.recv_plist(), 4)
        except Exception as e:  # noqa: BLE001
            rec["r2"] = f"ERR {type(e).__name__}: {e}"
            rec["verdict"] = "NO_STARTSERVICE_REPLY"
            return rec
        rec["r2"] = _short(r2)
        if isinstance(r2, dict) and r2.get("Error"):
            rec["verdict"] = f"PROHIBITED:{r2['Error']}"
        elif isinstance(r2, dict) and r2.get("Request") == "StartService":
            rec["verdict"] = "ALLOWED"
        else:
            rec["verdict"] = "OTHER_REPLY"
    except Exception as e:  # noqa: BLE001
        rec["verdict"] = f"CONNECT_FAIL:{type(e).__name__}: {e}"
    finally:
        if svc is not None:
            try:
                await asyncio.wait_for(svc.close(), 3)
            except Exception:  # noqa: BLE001
                pass
        rec["secs"] = round(time.monotonic() - t0, 2)
    return rec


async def main() -> int:
    from pymobiledevice3.remote.userspace_tunnel import UserspaceRsdTunnel

    C.ensure_dirs()
    ts = time.strftime("%Y%m%d-%H%M%S")
    report: dict = {"ts": C.now_iso(), "udid": UDID, "services": {}}

    tunnel = UserspaceRsdTunnel(serial=UDID)
    try:
        print("[*] opening userspace RSD tunnel ...", flush=True)
        rsd = await asyncio.wait_for(tunnel.aopen(), 90)
        services = dict(rsd.peer_info.get("Services", {}))
        report["build"] = rsd.product_build_version
        report["service_count"] = len(services)
        print(f"[+] {rsd.product_version} ({rsd.product_build_version}) services={len(services)}", flush=True)

        order = [n for n in PRIORITY if n in services]
        order += sorted(n for n in services if n not in PRIORITY and n not in SKIP)

        counts: dict[str, int] = {}
        for name in order:
            if name in SKIP:
                continue
            entry = services.get(name, {})
            try:
                port = int(entry.get("Port", 0))
            except (TypeError, ValueError):
                port = 0
            rec = await probe(rsd, name, port)
            report["services"][name] = rec
            key = rec["verdict"].split(":", 1)[0]
            counts[key] = counts.get(key, 0) + 1
            print(f"  {rec['verdict']:<34} {port:>6}  {name}", flush=True)

        report["counts"] = counts
        print("\n[+] counts:", json.dumps(counts), flush=True)
    except Exception as e:  # noqa: BLE001
        print(f"[!] sweep failed: {type(e).__name__}: {e}", flush=True)
        report["error"] = f"{type(e).__name__}: {e}"
    finally:
        try:
            await tunnel.aclose()
        except Exception:  # noqa: BLE001
            pass

    out = C.SNAPSHOTS / f"rsd-sweep-{ts}.json"
    out.write_text(json.dumps(report, indent=1, default=str), encoding="utf-8")
    print(f"[*] wrote {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
