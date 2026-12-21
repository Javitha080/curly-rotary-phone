"""Small malformed-manifest corpus for preboardservice_v2 over USB, 24B156.

The service is in the hello whitelist and answers CreateStashbag with
{Skip: True, Version: 2} after ~9 s. This sends malformed Manifest data values
(no StashKey, no valid stashbag) and records whether any connection dies
without the Skip reply. Syslog is captured for a crash signature.

    python lab/tools/preboard_manifest_corpus.py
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

CASES = [
    ("no-manifest", {"Command": "CreateStashbag"}),
    ("manifest-empty-data", {"Command": "CreateStashbag", "Manifest": b""}),
    ("manifest-64-zero", {"Command": "CreateStashbag", "Manifest": b"\x00" * 64}),
    ("manifest-ascii", {"Command": "CreateStashbag", "Manifest": b"not a plist"}),
    ("mv-string", {"Command": "CreateStashbag",
                   "Manifest": plistlib.dumps({"ManifestVersion": "1"})}),
    ("mv-array", {"Command": "CreateStashbag",
                  "Manifest": plistlib.dumps({"ManifestVersion": [1, 2, 3]})}),
    ("mv-dict", {"Command": "CreateStashbag",
                 "Manifest": plistlib.dumps({"ManifestVersion": {"x": 1}})}),
    ("nested", {"Command": "CreateStashbag",
                "Manifest": plistlib.dumps({"a": [{"b": [1, 2, {"c": "d"}]}] * 8})}),
    ("binary-empty", {"Command": "CreateStashbag",
                      "Manifest": plistlib.dumps({}, fmt=plistlib.FMT_BINARY)}),
]

CRASH = ("preboard", "Preboard", "osanalyticshelper", "ReportCrash", "Saved type",
         "EXC_", "SIGABRT", "SIGSEGV", "SIGBUS", "SIGTRAP", "Terminating",
         "service exited", "Service exited")


def summarize(obj) -> dict:
    if not isinstance(obj, dict):
        return {"type": type(obj).__name__, "repr": repr(obj)[:300]}
    return {k: (v if not isinstance(v, (bytes, dict, list)) else repr(v)[:200])
            for k, v in obj.items()}


async def one(ld, label: str, body: dict) -> dict:
    rec = {"label": label, "payload_keys": sorted(body.keys())}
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
    report = {"ts": C.now_iso(), "udid": UDID, "rows": []}
    ld = await create_using_usbmux(serial=UDID, connection_type="USB", autopair=False)

    lines: list[tuple[float, str]] = []
    t_start = time.time()

    async def reader() -> None:
        try:
            async with SyslogService(ld) as svc:
                async for line in svc.watch():
                    if len(lines) < 200_000:
                        lines.append((time.time(), str(line)))
        except asyncio.CancelledError:
            raise
        except Exception:  # noqa: BLE001
            pass

    task = asyncio.create_task(reader())
    await asyncio.sleep(3.0)
    print("[*] syslog connected", flush=True)

    for label, body in CASES:
        rec = await one(ld, label, body)
        report["rows"].append(rec)
        print(f"  {label:<20} -> {rec.get('outcome')} {repr(rec.get('reply'))[:200]} ({rec['secs']}s)",
              flush=True)

    await asyncio.sleep(4.0)
    task.cancel()
    try:
        await task
    except asyncio.CancelledError:
        pass

    hits = []
    for ts, line in lines:
        low = line.lower()
        if any(p.lower() in low for p in CRASH):
            hits.append({"offset": round(ts - t_start, 3), "line": line[:2000]})
    report["syslog"] = {"lines": len(lines), "hits": len(hits), "matches": hits[:80]}

    ts = time.strftime("%Y%m%d-%H%M%S")
    raw = C.LOGS / f"preboard-corpus-{ts}.jsonl"
    with raw.open("w", encoding="utf-8") as fh:
        for t, line in lines:
            fh.write(json.dumps({"offset": round(t - t_start, 3), "line": line},
                                ensure_ascii=False) + "\n")
    out = C.SNAPSHOTS / f"preboard-corpus-{ts}.json"
    out.write_text(json.dumps(report, indent=2, default=str, ensure_ascii=False),
                   encoding="utf-8")
    print(f"[*] syslog {len(lines)} lines / {len(hits)} hits; raw={raw}")
    for h in hits[:30]:
        print(f"  +{h['offset']:7.2f} {h['line'][:220]}")
    print(f"[*] wrote {out}")
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
