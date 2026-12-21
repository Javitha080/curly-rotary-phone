"""Instrumented HactivateRequest probe.

HactivateRequest is a real command: at 6 s it timed out instead of answering
"Received unknown command". This probe sends it with a long deadline, polls
activation/brick state on an independent lockdown connection while the request
is in flight, watches syslog for the hactivation short-circuit line
("Hactivation is enabled" / "short circuiting" / "dealwith_activation"), and
checks the crash-report directory before/after.

Value variants are only tried after the bare form is understood. Nothing here
writes files; the daemon may write data_ark on its own, which is the point.

Evidence:
    lab/snapshots/ma-hactivate-<stamp>.json
    lab/logs/ma-hactivate-<stamp>.jsonl
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.crash_reports import CrashReportsManager  # noqa: E402
from pymobiledevice3.services.mobile_activation import MobileActivationService  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

WATCH = ("hactivation", "Hactivation", "short circuit", "short-circuit",
         "dealwith_activation", "mobileactivationd", "ActivationState", "BrickState",
         "Saved type", "ReportCrash", "osanalytics")

CASES = [
    ("bare", {}),
    ("value-empty", {"Value": {}}),
    ("value-enabled", {"Value": {"HactivationEnabled": True}}),
    ("value-enabled-devtype", {"Value": {"HactivationEnabled": True, "DeviceType": "iPhone"}}),
    ("value-devtype", {"Value": {"DeviceType": "iPhone"}}),
]

DEADLINE = 40.0          # per-request cap
POLL_EVERY = 2.0         # state poll interval while in flight


async def read_state(ld) -> dict:
    out: dict = {}
    try:
        out["daemon"] = (await act.command(ld, "GetActivationStateRequest"))["Value"]
    except Exception as exc:  # noqa: BLE001
        out["daemon"] = f"<{type(exc).__name__}: {exc}>"
    for k in ("ActivationState", "BrickState"):
        try:
            out[k] = await ld.get_value(key=k)
        except Exception as exc:  # noqa: BLE001
            out[k] = f"<{type(exc).__name__}: {exc}>"
    return out


async def crash_list(ld) -> list[str]:
    try:
        async with CrashReportsManager(ld) as mgr:
            return list(await mgr.ls("/", depth=1))
    except Exception:  # noqa: BLE001
        return []


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()

    lines: list[dict] = []
    stop = asyncio.Event()

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    text = str(line)
                    if any(m.lower() in text.lower() for m in WATCH):
                        lines.append({"t": round(time.time(), 3), "line": text[:2000]})
                    if stop.is_set():
                        break
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.0)
    stamp = C.stamp()
    snap: dict = {"started": C.now_iso(), "cases": [], "deadline": DEADLINE}
    try:
        snap["state_before"] = await read_state(ld)
        snap["crashes_before"] = await crash_list(ld)
        print(f"[*] before: {snap['state_before']}")

        for label, payload in CASES:
            row: dict = {"case": label, "payload": payload, "timeline": []}
            mark = len(lines)
            t0 = time.time()
            req: dict = {"Command": "HactivateRequest", **payload}

            async def poll() -> None:
                try:
                    pld = await create_using_usbmux()
                    try:
                        while True:
                            st = await read_state(pld)
                            row["timeline"].append({"t": round(time.time() - t0, 2), "state": st})
                            await asyncio.sleep(POLL_EVERY)
                    finally:
                        await pld.close()
                except Exception as exc:  # noqa: BLE001
                    row["timeline"].append({"t": round(time.time() - t0, 2),
                                            "error": f"{type(exc).__name__}: {exc}"})

            poller = asyncio.create_task(poll())
            try:
                async with await ld.start_lockdown_service("com.apple.mobileactivationd") as svc:
                    reply = await asyncio.wait_for(svc.send_recv_plist(req), timeout=DEADLINE)
                row["reply"] = reply
                row["outcome"] = "reply"
            except asyncio.TimeoutError:
                row["outcome"] = f"timeout>{DEADLINE}s"
            except Exception as exc:  # noqa: BLE001
                row["outcome"] = f"{type(exc).__name__}: {exc}"
            row["elapsed_s"] = round(time.time() - t0, 2)
            poller.cancel()
            try:
                await poller
            except asyncio.CancelledError:
                pass

            await asyncio.sleep(1.5)
            try:
                fresh = await create_using_usbmux()
                try:
                    row["state_after"] = await read_state(fresh)
                finally:
                    await fresh.close()
            except Exception as exc:  # noqa: BLE001
                row["state_after"] = f"{type(exc).__name__}: {exc}"
            row["syslog_window"] = [e["line"][:400] for e in lines[mark:]]
            snap["cases"].append(row)
            print(f"  {label:<26} {row['outcome']:<24} after={row['state_after'].get('daemon')} "
                  f"loglines={len(row['syslog_window'])}")

            if str(row["state_after"].get("daemon")) == "Activated" or \
               str(row["state_after"].get("BrickState")) in ("0", "False", "false"):
                print("[!] state moved - stopping case sweep")
                break

        snap["crashes_after"] = await crash_list(ld)
        snap["new_crashes"] = [x for x in snap["crashes_after"] if x not in snap["crashes_before"]]
        print(f"[*] new crashes: {snap['new_crashes']}")
    finally:
        stop.set()
        task.cancel()
        try:
            await task
        except asyncio.CancelledError:
            pass
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    logp = C.LOGS / f"ma-hactivate-{stamp}.jsonl"
    logp.write_text("\n".join(json.dumps(e, ensure_ascii=False) for e in lines), encoding="utf-8")
    out = C.SNAPSHOTS / f"ma-hactivate-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] logs: {logp}")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
