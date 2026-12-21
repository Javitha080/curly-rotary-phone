"""Test the ios-26-activation-research #23 claim on 24B156.

Claim (iOS 26.3, iPhone16,1): preboardservice_v2 is reachable pre-activation
and dies on a CreateStashbag whose Manifest carries `ManifestVersion`.

This probe sends the two minimal shapes over the RSD shim
(`com.apple.preboardservice_v2.shim.remote`), fresh connection per request:

    1. CreateStashbag + Manifest = {}                  (baseline)
    2. CreateStashbag + Manifest = {ManifestVersion:1} (claimed crash)

No StashKey is sent and no real stashbag content is supplied. Syslog is
captured across the window to distinguish a daemon crash/respawn from the
normal one-request-per-connection teardown.

    python lab/tools/preboard_create_probe.py
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import plistlib
import sys
import time
import warnings

warnings.filterwarnings("ignore")

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
PB = "com.apple.preboardservice_v2.shim.remote"
TIMEOUT = 20

CRASH_PATTERNS = (
    "preboard", "Preboard", "osanalyticshelper", "ReportCrash", "Saved type",
    "EXC_", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGTRAP", "Terminating",
    "service exited", "Service exited", "respawn", "Jetsam", "watchdog",
)


def payload(manifest: dict) -> dict:
    return {
        "Command": "CreateStashbag",
        "Manifest": plistlib.dumps(manifest),  # bytes -> plist <data>
    }


def summarize(obj) -> dict:
    if not isinstance(obj, dict):
        return {"type": type(obj).__name__, "repr": repr(obj)[:400]}
    out: dict = {"keys": sorted(obj.keys())}
    for k, v in obj.items():
        if isinstance(v, bytes):
            out[k] = {"bytes": len(v)}
        elif isinstance(v, (dict, list)):
            out[k] = {"type": type(v).__name__, "repr": repr(v)[:300]}
        else:
            out[k] = v if not isinstance(v, str) or len(v) <= 300 else v[:300]
    return out


async def one(rsd, label: str, body: dict) -> dict:
    rec: dict = {"label": label, "payload_keys": sorted(body.keys())}
    t0 = time.monotonic()
    try:
        svc = await asyncio.wait_for(rsd.start_lockdown_service(PB), 20)
    except Exception as e:  # noqa: BLE001
        rec["connect"] = f"ERR {type(e).__name__}: {e}"[:300]
        rec["secs"] = round(time.monotonic() - t0, 2)
        return rec
    try:
        resp = await asyncio.wait_for(svc.send_recv_plist(body), TIMEOUT)
        rec["reply"] = summarize(resp)
        rec["outcome"] = "reply"
    except Exception as e:  # noqa: BLE001
        rec["reply"] = f"ERR {type(e).__name__}: {e}"[:300]
        rec["outcome"] = "no-reply"
    finally:
        try:
            await asyncio.wait_for(svc.close(), 3)
        except Exception:  # noqa: BLE001
            pass
    rec["secs"] = round(time.monotonic() - t0, 2)
    return rec


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.remote.userspace_tunnel import UserspaceRsdTunnel
    from pymobiledevice3.services.syslog import SyslogService

    C.ensure_dirs()
    report: dict = {"ts": C.now_iso(), "udid": UDID, "rows": []}

    ld = await create_using_usbmux()
    lines: list[tuple[float, str]] = []
    stream_error: str | None = None
    t_start = time.time()

    async def reader() -> None:
        nonlocal stream_error
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    if len(lines) < 200_000:
                        lines.append((time.time(), str(line)))
        except asyncio.CancelledError:
            raise
        except Exception as e:  # noqa: BLE001
            stream_error = f"{type(e).__name__}: {e}"

    task = asyncio.create_task(reader())
    await asyncio.sleep(3.0)

    tunnel = UserspaceRsdTunnel(serial=UDID)
    try:
        print("[*] opening userspace RSD tunnel ...", flush=True)
        rsd = await asyncio.wait_for(tunnel.aopen(), 90)
        report["build"] = rsd.product_build_version
        print(f"[+] {rsd.product_version} ({rsd.product_build_version})", flush=True)

        rows = [
            ("baseline-empty-manifest", payload({})),
            ("manifestversion-1", payload({"ManifestVersion": 1})),
            ("baseline-after", payload({})),
        ]
        for label, body in rows:
            rec = await one(rsd, label, body)
            report["rows"].append(rec)
            print(f"  {label:<26} -> {rec.get('outcome')} {repr(rec.get('reply'))[:220]}", flush=True)
            await asyncio.sleep(1.5)
    except Exception as e:  # noqa: BLE001
        print(f"[!] probe failed: {type(e).__name__}: {e}", flush=True)
        report["error"] = f"{type(e).__name__}: {e}"
    finally:
        try:
            await tunnel.aclose()
        except Exception:  # noqa: BLE001
            pass

    await asyncio.sleep(6.0)
    task.cancel()
    try:
        await task
    except asyncio.CancelledError:
        pass
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass

    hits = []
    for ts, line in lines:
        low = line.lower()
        if any(p.lower() in low for p in CRASH_PATTERNS):
            hits.append({"offset": round(ts - t_start, 3), "line": line[:3000]})
    report["syslog"] = {
        "lines": len(lines),
        "stream_error": stream_error,
        "hits": len(hits),
        "matches": hits[:120],
    }

    ts = time.strftime("%Y%m%d-%H%M%S")
    raw = C.LOGS / f"preboard-create-{ts}.jsonl"
    with raw.open("w", encoding="utf-8") as fh:
        for t, line in lines:
            fh.write(json.dumps({"offset": round(t - t_start, 3), "line": line},
                                ensure_ascii=False) + "\n")
    out = C.SNAPSHOTS / f"preboard-create-{ts}.json"
    out.write_text(json.dumps(report, indent=2, default=str, ensure_ascii=False),
                   encoding="utf-8")

    print(f"[*] syslog {len(lines)} lines / {len(hits)} hits; raw={raw}")
    for h in hits[:40]:
        print(f"  +{h['offset']:7.2f} {h['line'][:240]}")
    print(f"[*] wrote {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
