"""Live fuzz of mobileactivationd's seven reachable plist handlers.

Goal: find a memory-safety or logic fault in the daemon's own parsing (W1 --
the only boundary crossing not foreclosed by published CVEs). Crashes are
acceptable and are the point: a crash report is evidence of where the fault
lives.

Method per round:
  baseline crash-report listing -> send a battery of malformed requests ->
  re-list crash reports -> diff. Syslog relay is streamed the whole time so
  the daemon's own assertions are captured.

Read-only in effect: none of these payloads can reach a state writer (Route A
is Apple-rooted), so the worst case is a daemon crash, which launchd restarts.
"""
from __future__ import annotations

import asyncio
import json
import time
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.crash_reports import CrashReportsManager  # noqa: E402
from pymobiledevice3.services.mobile_activation import (  # noqa: E402
    MobileActivationService,
)
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

OUT = Path("lab/logs")
SNAP = Path("lab/snapshots")


def deep(depth: int) -> dict:
    node: dict = {}
    cur = node
    for i in range(depth):
        nxt: dict = {}
        cur["k"] = nxt
        cur = nxt
    cur["leaf"] = "x" * 16
    return node


def wide(n: int) -> list:
    return ["A" * 64 for _ in range(n)]


async def ident(d) -> dict:
    o = {}
    for k in ("ProductType", "ProductVersion", "BuildVersion", "UniqueDeviceID",
              "SerialNumber", "ActivationState", "BrickState"):
        try:
            o[k] = await d.get_value(key=k)
        except Exception as e:  # noqa: BLE001
            o[k] = f"<{type(e).__name__}>"
    return o


async def crash_names(cr: CrashReportsManager) -> set[str]:
    try:
        names = await cr.ls()
        return set(str(n) for n in names)
    except Exception as e:  # noqa: BLE001
        print(f"  crash ls ERR {type(e).__name__}: {e}")
        return set()


# (command, label, payload-dict)
BATTERY: list[tuple[str, str, dict]] = [
    # --- type confusion on ActivationInfo -------------------------------
    ("HandleActivationInfoRequest", "ai-int", {"ActivationInfo": 1}),
    ("HandleActivationInfoRequest", "ai-str", {"ActivationInfo": "AAAA"}),
    ("HandleActivationInfoRequest", "ai-arr", {"ActivationInfo": ["x"] * 1000}),
    ("HandleActivationInfoRequest", "ai-empty", {}),
    ("HandleActivationInfoRequest", "ai-null", {"ActivationInfo": None}),

    # --- oversized strings ---------------------------------------------
    ("HandleActivationInfoRequest", "ai-1mb", {"ActivationInfo": {"A": "B" * (1 << 20)}}),
    ("HandleActivationInfoRequest", "ai-8mb", {"ActivationInfo": {"A": "C" * (8 << 20)}}),
    ("CreateActivationInfoRequest", "cai-1mb", {"Value": "D" * (1 << 20)}),

    # --- deep nesting ---------------------------------------------------
    ("HandleActivationInfoRequest", "ai-depth1k", {"ActivationInfo": deep(1000)}),
    ("HandleActivationInfoRequest", "ai-depth5k", {"ActivationInfo": deep(5000)}),

    # --- wide arrays ----------------------------------------------------
    ("HandleActivationInfoRequest", "ai-wide50k", {"ActivationInfo": {"L": wide(50_000)}}),

    # --- binary / control bytes ----------------------------------------
    ("HandleActivationInfoRequest", "ai-bin", {"ActivationInfo": {"B": "\x00\xff\xfe\xfd" * 4096}}),
    ("HandleActivationInfoRequest", "ai-fmt", {"ActivationInfo": {"F": "%s%s%s%n%n%n" * 512}}),

    # --- unicode / surrogate -------------------------------------------
    ("HandleActivationInfoRequest", "ai-unisurr", {"ActivationInfo": {"U": "\ud800" * 4096}}),

    # --- HandleActivationInfoWithSession --------------------------------
    ("HandleActivationInfoWithSessionRequest", "ah-int", {"Value": 1}),
    ("HandleActivationInfoWithSessionRequest", "ah-arr", {"Value": ["x"] * 10_000}),
    ("HandleActivationInfoWithSessionRequest", "ah-depth", {"Value": deep(2000)}),
    ("HandleActivationInfoWithSessionRequest", "ah-1mb", {"Value": {"S": "E" * (1 << 20)}}),

    # --- session info ---------------------------------------------------
    ("CreateTunnel1SessionInfoRequest", "csi-depth", {"Value": deep(2000)}),
    ("CreateTunnel1SessionInfoRequest", "csi-arr", {"Value": ["z"] * 50_000}),

    # --- state reads with junk ------------------------------------------
    ("GetActivationStateRequest", "gas-1mb", {"Value": "G" * (1 << 20)}),
    ("GetActivationStateRequest", "gas-fmt", {"Value": "%p%p%p%p" * 4096}),

    # --- deactivate with junk -------------------------------------------
    ("DeactivateRequest", "de-arr", {"Value": ["q"] * 50_000}),
    ("DeactivateRequest", "de-depth", {"Value": deep(2000)}),

    # --- unknown command shapes ----------------------------------------
    ("CreateTunnel1ActivationInfoRequest", "cta-1mb", {"Value": "H" * (1 << 20)}),
    ("CreateTunnel1ActivationInfoRequest", "cta-depth", {"Value": deep(2000)}),

    # --- extra keys ------------------------------------------------------
    ("HandleActivationInfoRequest", "ai-extra", {
        "ActivationInfo": {"A": "x" * 4096},
        "ActivationRecord": {"R": "y" * 4096},
        "TemporalActivationRecord": {"T": "z" * 4096},
        "AccountToken": "t" * 65536,
        "AccountTokenSignature": "s" * 65536,
        "UseFactoryCertificates": True,
        "UseQACertificates": True,
        "UseEnhancedValidation": True,
        "SkipUCRTValidation": True,
        "UseCommittedUIK": True,
    }),
]


async def main() -> int:
    ts = time.strftime("%Y%m%d-%H%M%S")
    res: dict = {"ts": ts, "rounds": []}
    d = await create_using_usbmux()
    res["identity"] = await ident(d)
    print("identity:", json.dumps(res["identity"]))

    cr = CrashReportsManager(d)
    before = await crash_names(cr)
    res["crash_baseline"] = sorted(before)
    print(f"crash reports at baseline: {len(before)}")

    # syslog capture for the whole run
    lines: list[str] = []
    stop = asyncio.Event()

    async def pump():
        svc = SyslogService(d)
        try:
            async for ln in svc.watch():
                lines.append(ln if isinstance(ln, str) else repr(ln))
                if stop.is_set():
                    break
        except Exception as e:  # noqa: BLE001
            lines.append(f"<stream ended: {type(e).__name__}: {e}>")

    task = asyncio.create_task(pump())
    await asyncio.sleep(2)

    ma = MobileActivationService(d)

    # sanity: daemon alive before we start
    try:
        alive = await ma.send_command("GetActivationStateRequest")
        res["pre_alive"] = repr(alive)[:200]
        print(f"pre-fuzz alive: {res['pre_alive']}")
    except Exception as e:  # noqa: BLE001
        res["pre_alive"] = f"ERR {type(e).__name__}: {e}"
        print(f"pre-fuzz ERR {res['pre_alive']}")

    for i, (cmd, label, payload) in enumerate(BATTERY, 1):
        entry: dict = {"i": i, "cmd": cmd, "label": label}
        try:
            data = {"Command": cmd}
            data.update(payload)
            r = await asyncio.wait_for(_send(ma, data), timeout=60)
            entry["resp"] = repr(r)[:300]
        except Exception as e:  # noqa: BLE001
            entry["resp"] = f"ERR {type(e).__name__}: {str(e)[:200]}"
        print(f"  [{i:2d}/{len(BATTERY)}] {cmd:44s} {label:14s} {entry['resp'][:120]}")
        res["rounds"].append(entry)

        # daemon still alive?
        try:
            await asyncio.wait_for(_send(ma, {"Command": "GetActivationStateRequest"}), timeout=15)
            entry["alive_after"] = True
        except Exception as e:  # noqa: BLE001
            entry["alive_after"] = f"False ({type(e).__name__})"
            print(f"        !! daemon unresponsive: {entry['alive_after']}")
            await asyncio.sleep(4)   # let launchd restart it
            try:
                await asyncio.wait_for(_send(ma, {"Command": "GetActivationStateRequest"}), timeout=20)
                print("        restarted OK")
            except Exception as e2:  # noqa: BLE001
                print(f"        still down: {type(e2).__name__}: {e2}")

        await asyncio.sleep(0.3)

    await asyncio.sleep(4)
    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except BaseException:  # noqa: BLE001
        pass

    after = await crash_names(cr)
    res["crash_after"] = sorted(after)
    res["crash_new"] = sorted(after - before)
    print(f"\ncrash reports after: {len(after)}  NEW: {len(res['crash_new'])}")
    for n in res["crash_new"]:
        print("   NEW:", n)

    res["identity_after"] = await ident(d)
    print("identity_after:", json.dumps(res["identity_after"]))

    logf = OUT / f"fuzz-ma-{ts}.jsonl"
    logf.write_text("\n".join(lines), encoding="utf-8")
    mad = [ln for ln in lines if "mobileactivationd" in ln]
    res["log"] = {"file": str(logf), "total": len(lines), "ma_lines": len(mad)}
    print(f"syslog captured {len(lines)} lines ({len(mad)} mobileactivationd) -> {logf}")

    # daemon's own lines around faults
    faultish = [ln for ln in mad if any(k in ln.lower()
                for k in ("fault", "abort", "assert", "terminat", "crash",
                          "overread", "overflow", "signal"))]
    res["fault_lines"] = faultish[:100]
    print(f"fault-ish mobileactivationd lines: {len(faultish)}")
    for ln in faultish[:40]:
        print("   ", ln[:230])

    p = SNAP / f"fuzz-ma-{ts}.json"
    p.write_text(json.dumps(res, indent=2, default=str), encoding="utf-8")
    print(f"\nwrote {p}")
    return 0


async def _send(ma: MobileActivationService, data: dict):
    async with await ma.lockdown.start_lockdown_service(ma.SERVICE_NAME) as svc:
        return await svc.send_recv_plist(data)


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
