"""Exact #23 transport test: CreateStashbag over USB lockdown, 24B156.

The RSD shim returned {Skip: True, Version: 2} for all three manifests. This
run uses the PoC's transport, com.apple.preboardservice_v2 on the USB hello
session, which is startable on this build (snapshot ld-preboard-*).

Fresh service connection per request. No StashKey, no real manifest content.
Syslog is captured across the window for a crash/respawn signature.

    python lab/tools/preboard_create_usb_probe.py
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

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
PB = "com.apple.preboardservice_v2"
TIMEOUT = 15

CRASH_PATTERNS = (
    "preboard", "Preboard", "osanalyticshelper", "ReportCrash", "Saved type",
    "EXC_", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGTRAP", "Terminating",
    "service exited", "Service exited", "respawn", "Jetsam", "watchdog",
)


def payload(manifest: dict) -> dict:
    return {"Command": "CreateStashbag", "Manifest": plistlib.dumps(manifest)}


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


async def one(ld, label: str, body: dict) -> dict:
    rec: dict = {"label": label, "payload_keys": sorted(body.keys())}
    t0 = time.monotonic()
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(PB), 15)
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
    C.ensure_dirs()
    report: dict = {"ts": C.now_iso(), "udid": UDID, "transport": "usb", "rows": []}

    ld = await create_using_usbmux(serial=UDID, autopair=False)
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
    print("[*] syslog connected", flush=True)

    for label, body in (
        ("baseline-empty-manifest", payload({})),
        ("manifestversion-1", payload({"ManifestVersion": 1})),
        ("baseline-after", payload({})),
    ):
        rec = await one(ld, label, body)
        report["rows"].append(rec)
        print(f"  {label:<26} -> {rec.get('outcome')} {repr(rec.get('reply'))[:240]}", flush=True)
        await asyncio.sleep(1.5)

    await asyncio.sleep(6.0)
    task.cancel()
    try:
        await task
    except asyncio.CancelledError:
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
    raw = C.LOGS / f"preboard-create-usb-{ts}.jsonl"
    with raw.open("w", encoding="utf-8") as fh:
        for t, line in lines:
            fh.write(json.dumps({"offset": round(t - t_start, 3), "line": line},
                                ensure_ascii=False) + "\n")
    out = C.SNAPSHOTS / f"preboard-create-usb-{ts}.json"
    out.write_text(json.dumps(report, indent=2, default=str, ensure_ascii=False),
                   encoding="utf-8")

    print(f"[*] syslog {len(lines)} lines / {len(hits)} hits; raw={raw}")
    for h in hits[:40]:
        print(f"  +{h['offset']:7.2f} {h['line'][:240]}")
    print(f"[*] wrote {out}")
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
