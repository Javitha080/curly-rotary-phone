"""Capture the syslog signature of a diagnostics_relay crash.

The .ips content is protected pre-unlock, but the daemon's own log lines and
osanalyticshelper's "Saved type" lines are not. This starts syslog_relay,
records lines, triggers one crash with a non-string Request, records for 18 s,
then saves every line plus a filtered view.

Evidence:
    lab/logs/syslog-crash-<stamp>.jsonl
    lab/snapshots/syslog-crash-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

RELAY = "com.apple.mobile.diagnostics_relay"

PATTERNS = (
    "mobile_diagnostics_relay", "osanalyticshelper", "ReportCrash", "Saved type",
    "EXC_", "SIGABRT", "SIGSEGV", "SIGTRAP", "SIGBUS", "Terminating",
    "watchdog", "Jetsam", "panic", "assert", "abort", "crash",
)


async def read_state(ld) -> dict:
    out = {}
    for key in ("ActivationState", "BrickState"):
        try:
            out[key] = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
        except Exception as exc:  # noqa: BLE001
            out[key] = f"<{type(exc).__name__}: {exc}>"
    return out


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux()
    lines: list[tuple[float, str]] = []
    stream_error: str | None = None

    async def reader() -> None:
        nonlocal stream_error
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    if len(lines) < 400_000:
                        lines.append((time.time(), str(line)))
        except asyncio.CancelledError:
            raise
        except Exception as exc:  # noqa: BLE001
            stream_error = f"{type(exc).__name__}: {exc}"

    task = asyncio.create_task(reader())
    await asyncio.sleep(3.0)
    print(f"[*] syslog connected, {len(lines)} lines buffered")
    print(f"[*] state before: {await read_state(ld)}")

    t0 = time.time()
    trigger: dict = {}
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(RELAY), timeout=15)
        try:
            resp = await asyncio.wait_for(
                svc.send_recv_plist({"Request": {"Request": "All"}}), timeout=6
            )
            trigger["response"] = repr(resp)[:240]
        except Exception as exc:  # noqa: BLE001
            trigger["send_error"] = f"{type(exc).__name__}: {exc}"
        finally:
            try:
                await svc.close()
            except Exception:  # noqa: BLE001
                pass
    except Exception as exc:  # noqa: BLE001
        trigger["connect_error"] = f"{type(exc).__name__}: {exc}"

    print(f"[*] trigger: {trigger}")
    await asyncio.sleep(18.0)
    task.cancel()
    try:
        await task
    except asyncio.CancelledError:
        pass

    stamp = C.stamp()
    raw_path = C.LOGS / f"syslog-crash-{stamp}.jsonl"
    with raw_path.open("w", encoding="utf-8") as fh:
        for ts, line in lines:
            fh.write(json.dumps({"offset": round(ts - t0, 3), "line": line}, ensure_ascii=False) + "\n")

    hits = []
    for ts, line in lines:
        low = line.lower()
        if any(p.lower() in low for p in PATTERNS):
            hits.append({"offset": round(ts - t0, 3), "line": line[:3000]})

    out = C.SNAPSHOTS / f"syslog-crash-{stamp}.json"
    out.write_text(
        json.dumps(
            {
                "trigger": trigger,
                "stream_error": stream_error,
                "lines": len(lines),
                "hits": len(hits),
                "state_after": await read_state(ld),
                "matches": hits,
            },
            indent=2,
            ensure_ascii=False,
        ),
        encoding="utf-8",
    )
    print(f"[*] captured {len(lines)} lines / {len(hits)} hits; raw={raw_path}")
    for h in hits[:80]:
        print(f"  +{h['offset']:7.2f} {h['line'][:260]}")
    await ld.close()
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
