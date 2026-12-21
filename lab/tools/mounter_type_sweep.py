"""Sweep ImageType strings through ReceiveBytes+MountImage and capture helper logs.

For every candidate type:
  1. ReceiveBytes 64-byte marker + 128 zero-byte signature
  2. drain ReceiveBytesAck / Complete
  3. MountImage with the same type and signature
  4. record the raw reply

A type the helper knows proceeds past the type gate and fails on image parsing
("Failed to init img4 manifest", disk image open error, ...). A type it does not
know returns "Unsupported disk image type". The reply text is the oracle.

Syslog from mobile_storage_proxy / MobileStorageMounter / mobile_image_mounter
is captured concurrently and filtered into the same snapshot.

Evidence: lab/snapshots/mounter-types-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

SERVICE = "com.apple.mobile.mobile_image_mounter"
MARKER = b"MA-TYPE-SWEEP-" + b"T" * 49  # 64 bytes, not a disk image
SIG = b"\x00" * 128

CASES = [
    "Developer",
    "Personalized",
    "Cryptex1",
    "Cryptex",
    "System",
    "Restore",
    "Ramdisk",
    "Update",
    "BaseSystem",
    "AppCache",
    "User",
    "Internal",
    "MobileAsset",
    "TrustCache",
    "Local",
    "Development",
    "Debug",
    "Factory",
    "QA",
    "Provisioning",
    "DiskImage",
    "HFS",
    "APFS",
    "dmg",
    "PersonalizedCryptex",
    "Cryptex1,Developer",
    "",
    None,  # omit ImageType entirely
]


def _summ(reply) -> dict:
    if not isinstance(reply, dict):
        return {"raw": str(reply)[:600]}
    out = {}
    for k in ("Status", "Error", "DetailedError", "ImagePresent", "ImageSignature"):
        if k in reply:
            v = reply[k]
            if isinstance(v, (bytes, bytearray)):
                out[k] = f"<{len(v)} bytes>"
            else:
                out[k] = str(v)[:600]
    if not out:
        out["keys"] = sorted(str(k) for k in reply)[:30]
    return out


async def one_case(ld, image_type) -> dict:
    row: dict = {"image_type": image_type if image_type is not None else "<omitted>"}
    svc = None
    try:
        svc = await ld.start_lockdown_service(SERVICE)
        req = {
            "Command": "ReceiveBytes",
            "ImageSize": len(MARKER),
            "ImageSignature": SIG,
        }
        if image_type is not None:
            req["ImageType"] = image_type
        ack = await asyncio.wait_for(svc.send_recv_plist(req), timeout=15)
        row["ack"] = _summ(ack)
        if isinstance(ack, dict) and ack.get("Status") == "ReceiveBytesAck":
            await svc.sendall(MARKER)
            done = await asyncio.wait_for(svc.recv_plist(), timeout=30)
            row["done"] = _summ(done)
        else:
            row["done"] = "<no ack>"
            return row

        mreq = {"Command": "MountImage", "ImageSignature": SIG}
        if image_type is not None:
            mreq["ImageType"] = image_type
        mrep = await asyncio.wait_for(svc.send_recv_plist(mreq), timeout=30)
        row["mount"] = _summ(mrep)
    except Exception as exc:  # noqa: BLE001
        row["exc"] = f"{type(exc).__name__}: {exc}"[:600]
    finally:
        if svc is not None:
            try:
                await svc.close()
            except Exception:  # noqa: BLE001
                pass
    return row


async def syslog_pump(svc, rows: list) -> None:
    try:
        async for entry in svc.syslog():
            image = (getattr(entry, "image_name", "") or "")
            msg = (getattr(entry, "message", "") or "")
            low = (image + " " + msg).lower()
            if any(t in low for t in (
                "mobilestorage", "mobile_storage", "image_mounter", "imagetype",
                "disk image", "backingstore", "img4", "mount",
            )):
                rows.append({
                    "ts": entry.timestamp.isoformat() if getattr(entry, "timestamp", None) else None,
                    "pid": getattr(entry, "pid", None),
                    "image": image,
                    "message": msg,
                })
    except Exception as exc:  # noqa: BLE001
        rows.append({"pump_exc": f"{type(exc).__name__}: {exc}"})


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.os_trace import OsTraceService

    stamp = time.strftime("%Y%m%d-%H%M%S")
    snap: dict = {"ts": stamp, "service": SERVICE, "cases": []}
    ld = await create_using_usbmux()

    trace = OsTraceService(ld)
    await trace.connect()
    log_rows: list = []
    pump_task = asyncio.create_task(syslog_pump(trace, log_rows))

    try:
        for image_type in CASES:
            row = await one_case(ld, image_type)
            snap["cases"].append(row)
            label = row["image_type"]
            verdict = row.get("mount") or row.get("exc") or row.get("done")
            print(f"{label!r}: {json.dumps(verdict, default=str)[:400]}", flush=True)
            await asyncio.sleep(0.6)
    finally:
        await asyncio.sleep(1.5)
        pump_task.cancel()
        try:
            await pump_task
        except (asyncio.CancelledError, Exception):  # noqa: BLE001
            pass
        try:
            await trace.close()
        except Exception:  # noqa: BLE001
            pass
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    snap["syslog"] = log_rows
    out = C.SNAPSHOTS / f"mounter-types-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] syslog rows kept: {len(log_rows)}")
    for r in log_rows[:80]:
        print(f"  {r.get('ts','')[11:23] if r.get('ts') else '--'} [{r.get('pid')}] "
              f"{(r.get('image') or '').split('/')[-1]}: {(r.get('message') or '')[:300]}")
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
