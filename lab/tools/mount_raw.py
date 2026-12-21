"""Raw Personalized-DDI mount probe, bypassing the CLIENT-side DevMode check.

pymobiledevice3's raise_if_cannot_mount() refuses before talking to the device.
The real question: does mobile_storage_proxy enforce Developer Mode
device-side for MountImage on 24B156 at Hello?

Sequence (all raw send_recv_plist, full responses printed):
  1. LookupImage/QueryNonce sanity (mounter service up)
  2. QueryPersonalizationManifest("DeveloperDiskImage", sha384(image))
     -> cached IM4M from device, else fall back to local im4m file,
        else request from Apple TSS (internet)
  3. ReceiveBytes stream of lab/pulled/ddi/Image.dmg
  4. MountImage with ImageTrustCache
  5. print raw device response (Status / DetailedError / Error)

Read-only until step 3 (upload lands in a staging area, cleaned by
unmount-or-reboot; no fs writes outside the mounter staging).
"""
from __future__ import annotations

import asyncio
import datetime as dt
import hashlib
import json
import pathlib
import plistlib
import sys

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.mobile_image_mounter import (
    PersonalizedImageMounter,
    request_personalization_manifest,
)

UDID = "00008101-001A20C201FA001E"
DDI = pathlib.Path(__file__).resolve().parents[1] / "pulled" / "ddi"
SNAP = pathlib.Path(__file__).resolve().parents[1] / "snapshots"
out: dict = {"ts": dt.datetime.now().isoformat(timespec="seconds")}


async def main() -> int:
    ld = await create_using_usbmux(serial=UDID)
    mounter = PersonalizedImageMounter(lockdown=ld)  # no raise_if_cannot_mount!

    image = (DDI / "Image.dmg").read_bytes()
    trustcache = (DDI / "Image.dmg.trustcache").read_bytes()
    build_manifest_path = DDI / "BuildManifest.plist"
    out["image_size"] = len(image)
    out["trustcache_size"] = len(trustcache)
    out["image_sha384"] = hashlib.sha384(image).hexdigest()

    # 0. dev mode (two-channel) + mount state
    out["devmode"] = await ld.get_developer_mode_status()
    try:
        out["already_mounted"] = await mounter.is_image_mounted("Personalized")
    except Exception as e:  # noqa: BLE001
        out["already_mounted"] = f"ERR {type(e).__name__}: {e}"

    # 1. manifest: device cache -> local im4m -> Apple TSS
    manifest = None
    try:
        manifest = await mounter.query_personalization_manifest(
            "DeveloperDiskImage", hashlib.sha384(image).digest()
        )
        out["manifest_source"] = "device-cache"
    except Exception as e:  # noqa: BLE001
        out["manifest_device_err"] = f"{type(e).__name__}: {e}"

    if manifest is None:
        local_im4m = sorted(DDI.glob("im4m-*.bin"))
        if local_im4m:
            manifest = local_im4m[-1].read_bytes()
            out["manifest_source"] = f"local:{local_im4m[-1].name}"

    if manifest is None:
        try:
            bm = plistlib.loads(build_manifest_path.read_bytes())
            manifest = await request_personalization_manifest(
                bm,
                await mounter.query_personalization_identifiers(),
                ld.ecid,
                await mounter.query_nonce("DeveloperDiskImage"),
            )
            out["manifest_source"] = "apple-tss"
        except Exception as e:  # noqa: BLE001
            out["manifest_tss_err"] = f"{type(e).__name__}: {e}"

    if manifest is None:
        print(json.dumps(out, indent=2))
        _save()
        return 2
    out["manifest_len"] = len(manifest)

    # mobile_storage_proxy CLOSES the socket after a failed
    # QueryPersonalizationManifest (pymobiledevice3's mount() documents this
    # and reconnects). Reconnect before uploading or the send lands on a dead
    # socket and fails with a misleading ConnectionTerminatedError.
    try:
        mounter._service = await ld.start_lockdown_service(
            "com.apple.mobile.mobile_image_mounter")
        out["reconnect"] = "OK"
    except Exception as e:  # noqa: BLE001
        out["reconnect"] = f"FAIL: {type(e).__name__}: {e}"
        print(json.dumps(out, indent=2))
        _save()
        return 3

    # 2. (staging happens per attempt below)

    # 3. mount -- RAW. Each attempt gets a FRESH upload: a failed mount
    # consumes the staged image (attempt without re-upload -> "Disk image is
    # missing"). Explicit MountPath first: in run3 it replaced the DevMode
    # -4 error with an earlier-stage error, so the check may live only in
    # the default-path branch.
    attempts = (
        {"Command": "MountImage", "ImageType": "Personalized",
         "ImageSignature": manifest, "ImageTrustCache": trustcache,
         "MountPath": "/System/Developer"},
        {"Command": "MountImage", "ImageType": "Personalized",
         "ImageSignature": manifest, "ImageTrustCache": trustcache},
    )
    for attempt, req in enumerate(attempts, start=1):
        # fresh staging per attempt
        try:
            await mounter.upload_image("Personalized", image, manifest)
        except Exception as e:  # noqa: BLE001
            out[f"upload_{attempt}"] = f"FAIL: {type(e).__name__}: {e}"
            mounter._service = await ld.start_lockdown_service(
                "com.apple.mobile.mobile_image_mounter")
            continue
        out[f"upload_{attempt}"] = "OK"
        resp = await mounter._send_recv(req)
        out[f"mount_response_{attempt}"] = {
            k: (v.decode("utf-8", "replace") if isinstance(v, bytes) else v)
            for k, v in resp.items()
        }
        print(f"attempt {attempt}:", json.dumps(out[f'mount_response_{attempt}'])[:500])
        if resp.get("Status") == "Complete":
            break
        # device closes the service socket on some failures; reconnect
        try:
            mounter._service = await ld.start_lockdown_service(
                "com.apple.mobile.mobile_image_mounter")
        except Exception:  # noqa: BLE001
            pass
    out["mount_response"] = out.get("mount_response_2") or out.get("mount_response_1")
    if any((r or {}).get("Status") == "Complete"
           for r in (out.get("mount_response_1"), out.get("mount_response_2"))):
        out["MOUNTED"] = True
        print("=== DDI MOUNTED ===")
    print(json.dumps(out, indent=2))
    _save()
    return 0


def _save() -> None:
    p = SNAP / f"mount-raw-{dt.datetime.now():%Y%m%d-%H%M%S}.json"
    p.write_text(json.dumps(out, indent=2), encoding="utf-8")
    print(f"saved {p}")


if __name__ == "__main__":
    sys.exit(asyncio.run(main()))
