"""Probe diagnostics_relay for a mode-entry / app-launch request.

diagnostics_relay accepts a short list of request names and returns
`Status: UnknownRequest` for anything else, so the command surface can be
mapped without guessing types. This pass sends only names that could start a
second app runtime or report the UI mode. It never sends Restart, Shutdown,
Sleep, Purge, ClearNVRAM or NANDTask.

If a mode is entered, the script sends Exit at the end. Recovery is a reboot.

    $env:DEVICE_UDID = "..."
    python lab/tools/diag_mode_probe.py
"""
from __future__ import annotations

import asyncio
import json
import os
import pathlib
import sys
import time
import warnings

warnings.filterwarnings("ignore")

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.diagnostics import DiagnosticsService  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID")
RELAY = "com.apple.mobile.diagnostics_relay"

# Read-only mode/UI requests. Unknown names are expected to answer UnknownRequest.
CASES: list[tuple[str, dict]] = [
    ("GetUserInterfaceStatus", {"Request": "GetUserInterfaceStatus"}),
    ("GetMode", {"Request": "GetMode"}),
    ("DiagnosticsMode", {"Request": "DiagnosticsMode"}),
    ("EnterDiagnosticsMode", {"Request": "EnterDiagnosticsMode"}),
    ("ExitDiagnosticsMode", {"Request": "ExitDiagnosticsMode"}),
    ("Enter", {"Request": "Enter"}),
    ("Exit", {"Request": "Exit"}),
    ("Run", {"Request": "Run"}),
    ("ProcessList", {"Request": "ProcessList"}),
    ("GetProcessList", {"Request": "GetProcessList"}),
    ("LaunchApplication:Diagnostics",
     {"Request": "LaunchApplication", "BundleIdentifier": "com.apple.Diagnostics"}),
    ("OpenApplication:Diagnostics",
     {"Request": "OpenApplication", "BundleIdentifier": "com.apple.Diagnostics"}),
]

WATCH = (
    "Diagnostics", "diagnostics_relay", "diagnostics mode", "InDiagnosticsMode",
    "SpringBoard", "Setup", "launchd", "FrontBoard", "BackBoard",
)

MG_KEYS = ["InDiagnosticsMode", "ActivationState", "BrickState"]


async def read_mode(ld) -> dict:
    ds = DiagnosticsService(ld)
    out: dict = {}
    try:
        await asyncio.wait_for(ds.connect(), 15)
        reply = await asyncio.wait_for(
            ds.service.send_recv_plist({"Request": "MobileGestalt",
                                        "MobileGestaltKeys": MG_KEYS}), 15)
        if isinstance(reply, dict):
            diag = reply.get("Diagnostics")
            if isinstance(diag, dict):
                for key in MG_KEYS:
                    if key in diag:
                        out[key] = diag[key]
            out["status"] = reply.get("Status")
    except Exception as exc:  # noqa: BLE001
        out["error"] = f"{type(exc).__name__}: {exc}"[:200]
    finally:
        try:
            await ds.close()
        except Exception:  # noqa: BLE001
            pass
    return out


async def one(ld, label: str, body: dict) -> dict:
    rec: dict = {"label": label, "request": body}
    t0 = time.monotonic()
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(RELAY), 10)
    except Exception as exc:  # noqa: BLE001
        rec["error"] = f"connect {type(exc).__name__}: {exc}"[:200]
        rec["secs"] = round(time.monotonic() - t0, 2)
        return rec
    try:
        reply = await asyncio.wait_for(svc.send_recv_plist(body), 10)
        rec["reply"] = reply if not isinstance(reply, bytes) else {"bytes": len(reply)}
        rec["status"] = reply.get("Status") if isinstance(reply, dict) else None
    except Exception as exc:  # noqa: BLE001
        rec["error"] = f"{type(exc).__name__}: {exc}"[:240]
    finally:
        try:
            await asyncio.wait_for(svc.close(), 3)
        except Exception:  # noqa: BLE001
            pass
    rec["secs"] = round(time.monotonic() - t0, 2)
    return rec


async def main() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, autopair=False)
    report: dict = {"ts": C.now_iso(), "before": {}, "rows": [], "after": {}}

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
        except Exception as exc:  # noqa: BLE001
            stream_error = f"{type(exc).__name__}: {exc}"

    report["before"] = await read_mode(ld)
    print(f"[*] before: {report['before']}", flush=True)

    task = asyncio.create_task(reader())
    await asyncio.sleep(2.0)

    for label, body in CASES:
        rec = await one(ld, label, body)
        report["rows"].append(rec)
        shown = rec.get("status") or rec.get("error") or rec.get("reply")
        print(f"  {label:<30} {repr(shown)[:180]}", flush=True)
        await asyncio.sleep(0.6)

    # If any Enter-like request was accepted, try to leave the mode.
    entered = [r["label"] for r in report["rows"]
               if r.get("status") == "Success" and "Enter" in r["label"]]
    if entered:
        rec = await one(ld, "Exit:insurance", {"Request": "Exit"})
        report["rows"].append(rec)
        print(f"  {'Exit:insurance':<30} {repr(rec.get('status') or rec.get('error'))}", flush=True)

    await asyncio.sleep(3.0)
    task.cancel()
    try:
        await task
    except asyncio.CancelledError:
        pass

    report["after"] = await read_mode(ld)
    hits = []
    for ts, line in lines:
        if any(p.lower() in line.lower() for p in WATCH):
            hits.append({"offset": round(ts - t_start, 3), "line": line[:2000]})
    report["syslog"] = {"lines": len(lines), "stream_error": stream_error,
                        "hits": len(hits), "matches": hits[:200]}
    await ld.close()

    out = C.SNAPSHOTS / f"diag-mode-{time.strftime('%Y%m%d-%H%M%S')}.json"
    out.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")
    print(f"[*] after: {report['after']}")
    print(f"[*] syslog {len(lines)} lines, {len(hits)} watch hits")
    print(f"[*] wrote {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
