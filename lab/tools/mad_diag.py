"""mad_diag.py: read-only mobileactivationd diagnostic commands over lockdown,
one at a time, fresh connection each. Nothing written to the device.

  GetActivationStateRequest (control)
  GetActivationLockStateRequest
  GetUCRTVersionInfoRequest
  GetUCRTDEPEnrollmentStateRequest
  CopyUCRTRequest / CopyDCRTRequest
  CopySplunkDeviceIdentifiersRequest
  CopySplunkDailyStatsRequest
  CopySplunkLogsRequest            <- MAD's own log (saved raw)

Evidence: lab/snapshots/mad-diag-<stamp>.json (+ pulled/mad-splunklogs-*.bin)
"""
from __future__ import annotations

import datetime as dt
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))

import activation as act  # noqa: E402

STAMP = dt.datetime.now().strftime("%Y%m%d-%H%M%S")

CMDS = [
    "GetActivationStateRequest",
    "GetActivationLockStateRequest",
    "GetUCRTVersionInfoRequest",
    "GetUCRTDEPEnrollmentStateRequest",
    "CopyUCRTRequest",
    "CopyDCRTRequest",
    "CopySplunkDeviceIdentifiersRequest",
    "CopySplunkDailyStatsRequest",
    "CopySplunkLogsRequest",
]


def preview(res: dict, limit: int = 600) -> str:
    if "Error" in res:
        return f"ERROR: {act.innermost(res)}"
    v = res.get("Value")
    s = repr(v)
    return s[:limit] + ("..." if len(s) > limit else "")


async def main() -> int:
    report: dict = {"generated": dt.datetime.now().isoformat(timespec="seconds"),
                    "commands": {}}
    for cmd in CMDS:
        ld = await act.connect()
        try:
            res = await act.send(ld, {"Command": cmd})
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass
        entry: dict = {"keys": sorted(res)}
        if "Error" in res:
            entry["error"] = act.innermost(res)
            print(f"{cmd}: ERROR {entry['error']}")
        else:
            v = res.get("Value")
            entry["value_type"] = type(v).__name__
            if isinstance(v, (bytes, bytearray)):
                entry["value_bytes"] = len(v)
                out = ROOT / "lab" / "pulled" / f"mad-{cmd}-{STAMP}.bin"
                out.write_bytes(bytes(v))
                entry["saved"] = str(out.relative_to(ROOT))
                print(f"{cmd}: {len(v)} B -> {out.name}")
            elif isinstance(v, str) and len(v) > 500:
                entry["value_len"] = len(v)
                out = ROOT / "lab" / "pulled" / f"mad-{cmd}-{STAMP}.txt"
                out.write_text(v, encoding="utf-8", errors="replace")
                entry["saved"] = str(out.relative_to(ROOT))
                print(f"{cmd}: str {len(v)} -> {out.name}")
                print("   ", v[:200].replace("\n", " | "))
            else:
                entry["value_preview"] = preview(res)
                print(f"{cmd}: {entry['value_preview'][:300]}")
        report["commands"][cmd] = entry

    out = ROOT / "lab" / "snapshots" / f"mad-diag-{STAMP}.json"
    out.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")
    print("evidence:", out)
    return 0


if __name__ == "__main__":
    raise SystemExit(act.run(main()))
