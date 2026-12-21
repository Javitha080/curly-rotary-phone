"""Per-command probe of the RSD-exposed daemons -- read-only commands only.

The first run showed that after one successful request the shim connection is
terminated, so each command now gets a fresh service connection. This isolates
the device's reply to the command itself from the connection teardown.

No write command is sent: no Handle*, no Deactivate, no Create/CommitStashbag,
no MountImage/UploadImage.

    python lab/tools/rsd_daemon_probe.py
"""
from __future__ import annotations

import os

import asyncio
import hashlib
import json
import pathlib
import sys
import time
import warnings

warnings.filterwarnings("ignore")

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

MA = "com.apple.mobileactivationd.shim.remote"
PB = "com.apple.preboardservice_v2.shim.remote"
MIM = "com.apple.mobile.mobile_image_mounter.shim.remote"

MA_COMMANDS = [
    "GetActivationStateRequest",
    "GetBrickStateRequest",
    "GetActivationInfoRequest",
    "GetSessionInfoRequest",
    "GetActivationRandomnessRequest",
    "GetSEPNonceRequest",
    "CreateTunnel1SessionInfoRequest",
    "NoSuchCommandRequest",
]

PB_COMMANDS = [
    "GetStashbag",
    "GetInfo",
    "ListStashbags",
    "NoSuchCommand",
]

MIM_COMMANDS = [
    {"Command": "CopyDevices"},
    {"Command": "LookupImage", "ImageType": "Personalized"},
    {"Command": "LookupImage", "ImageType": "Developer"},
]

TIMEOUT = 20


def _summarize(obj) -> dict:
    if not isinstance(obj, dict):
        return {"type": type(obj).__name__, "repr": repr(obj)[:300]}
    out: dict = {"keys": sorted(obj.keys())}
    for k, v in obj.items():
        if isinstance(v, bytes):
            out[k] = {"bytes": len(v), "sha256": hashlib.sha256(v).hexdigest()[:16]}
        elif isinstance(v, str) and len(v) > 400:
            out[k] = {"strlen": len(v), "sha256": hashlib.sha256(v.encode()).hexdigest()[:16],
                      "head": v[:160]}
        elif isinstance(v, dict):
            out[k] = {"dict_keys": sorted(v.keys())}
        elif isinstance(v, list):
            out[k] = {"list_len": len(v), "head": repr(v[:3])[:200]}
        else:
            out[k] = v if not isinstance(v, str) or len(v) <= 200 else v[:200]
    return out


async def one(rsd, name: str, payload: dict) -> dict:
    """Open a fresh connection, check in, send one plist, record the reply."""
    t0 = time.monotonic()
    rec: dict = {"service": name, "payload": payload}
    try:
        svc = await asyncio.wait_for(rsd.start_lockdown_service(name), 20)
    except Exception as e:  # noqa: BLE001
        rec["connect"] = f"ERR {type(e).__name__}: {e}"[:300]
        rec["secs"] = round(time.monotonic() - t0, 2)
        return rec
    try:
        resp = await asyncio.wait_for(svc.send_recv_plist(payload), TIMEOUT)
        rec["reply"] = _summarize(resp)
    except Exception as e:  # noqa: BLE001
        rec["reply"] = f"ERR {type(e).__name__}: {e}"[:300]
    finally:
        try:
            await asyncio.wait_for(svc.close(), 3)
        except Exception:  # noqa: BLE001
            pass
    rec["secs"] = round(time.monotonic() - t0, 2)
    return rec


async def main() -> int:
    from pymobiledevice3.remote.userspace_tunnel import UserspaceRsdTunnel

    C.ensure_dirs()
    report: dict = {"ts": C.now_iso(), "udid": UDID, "rows": []}

    tunnel = UserspaceRsdTunnel(serial=UDID)
    try:
        print("[*] opening userspace RSD tunnel ...", flush=True)
        rsd = await asyncio.wait_for(tunnel.aopen(), 90)
        report["build"] = rsd.product_build_version
        print(f"[+] {rsd.product_version} ({rsd.product_build_version})", flush=True)

        for name, payloads in ((MA, [{"Command": c} for c in MA_COMMANDS]),
                               (PB, [{"Command": c} for c in PB_COMMANDS]),
                               (MIM, MIM_COMMANDS)):
            for p in payloads:
                rec = await one(rsd, name, p)
                report["rows"].append(rec)
                print(f"  {name.split('.')[2]:<22} {p.get('Command'):<34} {p.get('ImageType', ''):<13} "
                      f"-> {repr(rec.get('reply', rec.get('connect')))[:230]}", flush=True)
    except Exception as e:  # noqa: BLE001
        print(f"[!] probe failed: {type(e).__name__}: {e}", flush=True)
        report["error"] = f"{type(e).__name__}: {e}"
    finally:
        try:
            await tunnel.aclose()
        except Exception:  # noqa: BLE001
            pass

    ts = time.strftime("%Y%m%d-%H%M%S")
    out = C.SNAPSHOTS / f"rsd-daemon-probe-{ts}.json"
    out.write_text(json.dumps(report, indent=1, default=str), encoding="utf-8")
    print(f"[*] wrote {out}", flush=True)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
