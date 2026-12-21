"""Reproduce the diagnostics_relay dict-Request fault with syslog and liveness checks.

Observed once on 2026-12-07 22:26: sending {"Request": {"Request": "All"}} to the
relay terminated the connection and the next liveness probe failed, while the
relay answered normally seconds later. This tool repeats the exact payload three
times, with a syslog stream open, and records every liveness attempt and any
crash/restart lines. Read-only otherwise: the only payloads are the malformed
Request dict and a normal {"Request": "All"} probe.

Usage:
    python lab/tools/diag_dict_repro.py
Evidence:
    lab/snapshots/diag-dict-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

RELAY = "com.apple.mobile.diagnostics_relay"
BAD = {"Request": {"Request": "All"}}
KEYWORDS = ("diagnostic", "osanalytics", "crash", "terminat", "jetsam", "watchdog", "exited")


async def read_state(ld) -> dict:
    out = {}
    for key in ("ActivationState", "BrickState"):
        try:
            out[key] = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
        except Exception as exc:  # noqa: BLE001
            out[key] = f"<{type(exc).__name__}: {exc}>"
    return out


async def send_bad(ld) -> dict:
    row: dict = {}
    svc = None
    started = time.monotonic()
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(RELAY), timeout=10)
        resp = await asyncio.wait_for(svc.send_recv_plist(BAD), timeout=10)
        row = {"outcome": "reply", "type": type(resp).__name__, "repr": repr(resp)[:200]}
    except Exception as exc:  # noqa: BLE001
        row = {"outcome": "exception", "error": f"{type(exc).__name__}: {exc}"}
    finally:
        row["elapsed"] = round(time.monotonic() - started, 2)
        if svc is not None:
            try:
                await svc.close()
            except Exception:  # noqa: BLE001
                pass
    return row


async def probe(ld) -> dict:
    svc = None
    started = time.monotonic()
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(RELAY), timeout=10)
        resp = await asyncio.wait_for(svc.send_recv_plist({"Request": "All"}), timeout=12)
        ok = isinstance(resp, dict) and resp.get("Status") == "Success"
        return {"ok": ok, "elapsed": round(time.monotonic() - started, 2)}
    except Exception as exc:  # noqa: BLE001
        return {"ok": False, "elapsed": round(time.monotonic() - started, 2),
                "error": f"{type(exc).__name__}: {exc}"}
    finally:
        if svc is not None:
            try:
                await svc.close()
            except Exception:  # noqa: BLE001
                pass


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.syslog import SyslogService

    C.ensure_dirs()
    ld = await create_using_usbmux()
    evidence = {"initial": await read_state(ld), "rounds": [], "syslog_hits": [], "final": None}

    syslog_lines: list[str] = []
    stop = asyncio.Event()

    async def collector() -> None:
        svc = None
        try:
            svc = await asyncio.wait_for(ld.start_lockdown_service("com.apple.syslog_relay"), timeout=10)
            async for line in svc.watch():
                text = line.decode("utf-8", "replace") if isinstance(line, bytes) else str(line)
                syslog_lines.append(text.rstrip())
                if stop.is_set():
                    break
        except Exception as exc:  # noqa: BLE001
            syslog_lines.append(f"<syslog error: {type(exc).__name__}: {exc}>")

    task = asyncio.create_task(collector())
    await asyncio.sleep(1.5)

    for r in range(3):
        bad = await send_bad(ld)
        attempts = []
        for i in range(5):
            await asyncio.sleep(1.0)
            attempts.append(await probe(ld))
            if attempts[-1]["ok"]:
                break
        evidence["rounds"].append({"round": r, "bad": bad, "liveness": attempts,
                                   "state": await read_state(ld)})
        print(f"[*] round {r}: {bad.get('outcome')} -> liveness {[a['ok'] for a in attempts]}")
        await asyncio.sleep(2.0)

    stop.set()
    await asyncio.sleep(0.5)
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    for line in syslog_lines:
        low = line.lower()
        if any(k in low for k in KEYWORDS):
            evidence["syslog_hits"].append(line[:400])

    evidence["final"] = await read_state(ld)
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass

    path = C.SNAPSHOTS / f"diag-dict-{C.stamp()}.json"
    path.write_text(json.dumps(evidence, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"[*] syslog lines={len(syslog_lines)}, hits={len(evidence['syslog_hits'])}")
    for line in evidence["syslog_hits"][:12]:
        print("   ", line)
    print(f"[*] final state: {evidence['final']}")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
