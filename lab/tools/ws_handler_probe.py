"""Identify which MobileActivationDaemon handler serves HandleActivationInfoWithSessionRequest.

Two callers reach _handle_activate:
  - handleActivationInfo:withCompletionBlock:              (legacy; forces
    UseFactoryCertificates=True at 0x10032d014 -> "factory certificates")
  - handleActivationInfoWithSession:...completionBlock:    (passes only
    {ActivationRandomness, UseCommittedUIK} -> absent factory flag ->
    0x1002fd348 -> "production certificates")

The two handlers emit different log lines, so streaming syslog across one
submission decides which path the dispatcher actually took.

Evidence: lab/snapshots/ws-handler-<stamp>.json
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

from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

MARKERS = (
    "Activation (legacy)",
    "Activation message",
    "handleActivationInfoWithSession",
    "handleActivationInfo:",
    "Tunnel1 Activation info",
    "Session creation requested",
)


async def amain() -> int:
    C.ensure_dirs()
    stamp = C.stamp()
    ld = await act.connect()
    lines: list[dict] = []
    stop = asyncio.Event()

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    text = str(line)
                    if "mobileactivationd" in text:
                        lines.append({"t": round(time.time(), 3), "line": text[:1600]})
                    if stop.is_set():
                        break
        except Exception as exc:  # noqa: BLE001
            lines.append({"t": round(time.time(), 3), "line": f"<syslog {type(exc).__name__}: {exc}>"})

    task = asyncio.create_task(reader())
    await asyncio.sleep(1.5)

    evidence: dict = {"started": C.now_iso(), "marker_lines": []}
    try:
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            print("session failed")
            return 1
        serial = session.inner.get("DeviceID", {}).get("SerialNumber")
        key, cert = act.rsa_key_and_cert()
        record = act.build_record(ld.udid, serial, act.randomness_of(session),
                                  key=key, cert=cert)
        payload = __import__("plistlib").dumps(record)

        mark = len(lines)
        t0 = time.monotonic()
        result = await act.send(ld, {"Command": "HandleActivationInfoWithSessionRequest",
                                     "Value": payload})
        elapsed_ms = int((time.monotonic() - t0) * 1000)
        await asyncio.sleep(1.2)

        window = [e["line"] for e in lines[mark:] if "mobileactivationd" in e["line"]]
        evidence.update({
            "elapsed_ms": elapsed_ms,
            "innermost": act.innermost(result),
            "raw": str(result.get("Error", ""))[:2500],
            "marker_lines": [w for w in window if any(m in w for m in MARKERS)],
            "all_window": window[:60],
            "state_after": {k: await ld.get_value(key=k)
                            for k in ("ActivationState", "BrickState")},
        })

        print(f"[{elapsed_ms}ms] innermost: {evidence['innermost']}")
        print("--- handler marker lines ---")
        for w in evidence["marker_lines"]:
            print("  ", w[:300])
        if not evidence["marker_lines"]:
            print("   <none matched>")
        print("--- factory/production in error ---")
        for tag in ("factory certificates", "production certificates",
                    "account token signature", "activation record certificate"):
            print(f"   {tag}: {tag in evidence['raw']}")
        print("--- first 25 window lines ---")
        for w in window[:25]:
            print("  ", w[:250])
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
        out = C.SNAPSHOTS / f"ws-handler-{stamp}.json"
        out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
        print("saved", out)
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(amain()))
