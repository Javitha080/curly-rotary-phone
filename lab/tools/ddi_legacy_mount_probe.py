"""Mount the real DDI through the legacy "Developer" image type.

The personalized path refuses at MountImage with "Developer mode is not
enabled" (sysctl security.mac.amfi.developer_mode_status). The earlier type
sweep showed the legacy Developer path does not return that refusal, so this
probe mounts the same real UDIF Image.dmg under ImageType "Developer" with the
TSS IM4M as signature, then walks developer services.

Mount is ephemeral and reverted by UnmountImage when it succeeds.
Evidence: lab/snapshots/ddi-legacy-<stamp>.json
"""
from __future__ import annotations

import asyncio
import hashlib
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

UDID = "00008101-001A20C201FA001E"
DDI = C.ROOT / "lab" / "pulled" / "ddi"
IMAGE = DDI / "Image.dmg"

DEV_SERVICES = [
    "com.apple.dt.dvt",
    "com.apple.debugserver.DVTSecureSocketProxy",
    "com.apple.debugserver",
    "com.apple.instruments.dtservicehub",
    "com.apple.dt.simulatorcontrol",
    "com.apple.coredevice.deviceinfo",
]


def err(exc: BaseException) -> str:
    return f"{type(exc).__name__}: {exc}"


def open_mounter(ld):
    from pymobiledevice3.services.mobile_image_mounter import MobileImageMounterService

    return MobileImageMounterService(ld)


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    stamp = time.strftime("%Y%m%d-%H%M%S")
    out: dict = {"stamp": stamp}
    image_bytes = IMAGE.read_bytes()
    out["image"] = {"len": len(image_bytes), "sha384": hashlib.sha384(image_bytes).hexdigest()}
    token = b"\x00" * 128

    ld = await create_using_usbmux(serial=UDID)
    try:
        result: dict = {}
        async with open_mounter(ld) as mnt:
            try:
                await asyncio.wait_for(mnt.upload_image("Developer", image_bytes, token), timeout=600)
                result["upload"] = "Complete"
            except Exception as exc:  # noqa: BLE001
                result["upload"] = err(exc)
            print("[*] upload:", result["upload"])

            if result["upload"] == "Complete":
                try:
                    await asyncio.wait_for(mnt.mount_image("Developer", token), timeout=300)
                    result["mount"] = "Complete"
                except Exception as exc:  # noqa: BLE001
                    result["mount"] = err(exc)
                print("[*] mount:", result["mount"])

            for req in ({"Command": "CopyDevices"}, {"Command": "LookupImage", "ImageType": "Developer"}):
                try:
                    resp = await asyncio.wait_for(mnt._send_recv(req), timeout=20)
                    result[req["Command"]] = json.loads(json.dumps(resp, default=lambda b: f"<{len(b)} bytes>"))
                except Exception as exc:  # noqa: BLE001
                    result[req["Command"]] = err(exc)
            print("[*] devices:", result.get("CopyDevices"))
        out["mount_attempt"] = result

        probes: dict = {}
        for name in DEV_SERVICES:
            try:
                svc = await asyncio.wait_for(ld.start_lockdown_service(name), timeout=15)
                probes[name] = "Started"
                try:
                    await svc.close()
                except Exception:  # noqa: BLE001
                    pass
            except Exception as exc:  # noqa: BLE001
                probes[name] = err(exc)
        out["services"] = probes
        out["developer_mode"] = await ld.get_developer_mode_status()
        out["activation_state"] = ld.all_values.get("ActivationState")

        entries = result.get("CopyDevices") or []
        if isinstance(entries, list) and entries:
            async with open_mounter(ld) as mnt:
                for entry in entries:
                    path = entry.get("MountPath") or entry.get("DiskImagePath")
                    if not path:
                        continue
                    try:
                        await asyncio.wait_for(mnt.unmount_image(path), timeout=60)
                        out.setdefault("unmount", {})[path] = "Complete"
                    except Exception as exc:  # noqa: BLE001
                        out.setdefault("unmount", {})[path] = err(exc)
                try:
                    out["after_unmount"] = json.loads(json.dumps(await mnt.copy_devices(), default=str))
                except Exception as exc:  # noqa: BLE001
                    out["after_unmount"] = err(exc)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    dest = C.SNAPSHOTS / f"ddi-legacy-{stamp}.json"
    dest.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", dest)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
