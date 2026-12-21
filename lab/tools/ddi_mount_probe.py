"""Mount the personalized Developer Disk Image on the Unactivated device.

Path reopened by the operator: if mobile_image_mounter accepts a personalized
DDI while ActivationState=Unactivated, DVT/debugserver services may become
reachable, yielding a spawn channel before activation.

Sequence:
  read-only state -> QueryPersonalizationManifest -> TSS ApImg4Ticket
  -> ReceiveBytes(Image.dmg) -> MountImage(ImageTrustCache) -> service walk

The client-side Developer Mode guard is deliberately skipped so the daemon
itself decides. Mounting is ephemeral and stages only the image under the
mounter's backingStore; no NVRAM/restore writes and no AFC staging.

Evidence: lab/snapshots/ddi-mount-<stamp>.json
"""
from __future__ import annotations

import asyncio
import hashlib
import json
import sys
import time
import traceback

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

UDID = "00008101-001A20C201FA001E"
DDI = C.ROOT / "lab" / "pulled" / "ddi"
IMAGE = DDI / "Image.dmg"
TRUSTCACHE = DDI / "Image.dmg.trustcache"
BUILD_MANIFEST = DDI / "BuildManifest.plist"

SERVICE = "com.apple.mobile.mobile_image_mounter"
IMAGE_TYPE = "Personalized"
PERSONALIZED_IMAGE_TYPE = "DeveloperDiskImage"

DEV_SERVICES = [
    "com.apple.dt.dvt",
    "com.apple.debugserver.DVTSecureSocketProxy",
    "com.apple.debugserver",
    "com.apple.instruments.dtservicehub",
    "com.apple.dt.simulatorcontrol",
    "com.apple.coredevice.deviceinfo",
    "com.apple.coredevice.feature.mountddi",
]


def err(exc: BaseException) -> str:
    return f"{type(exc).__name__}: {exc}"


def open_mounter(ld):
    from pymobiledevice3.services.mobile_image_mounter import MobileImageMounterService

    return MobileImageMounterService(ld)


async def read_state(ld, out: dict) -> None:
    from pymobiledevice3.services.mobile_image_mounter import MobileImageMounterService

    async with MobileImageMounterService(ld) as mnt:
        for request in (
            {"Command": "CopyDevices"},
            {"Command": "QueryDeveloperModeStatus"},
            {"Command": "QueryNonce", "PersonalizedImageType": PERSONALIZED_IMAGE_TYPE},
            {"Command": "QueryPersonalizationIdentifiers", "PersonalizedImageType": PERSONALIZED_IMAGE_TYPE},
            {"Command": "LookupImage", "ImageType": IMAGE_TYPE},
        ):
            key = request["Command"] + ("/" + request.get("ImageType", request.get("PersonalizedImageType", ""))).rstrip("/")
            try:
                resp = await asyncio.wait_for(mnt._send_recv(request), timeout=20)
                if "PersonalizationNonce" in resp:
                    out[f"state/{key}"] = {"nonce_len": len(resp["PersonalizationNonce"]), "nonce_hex": resp["PersonalizationNonce"].hex()}
                else:
                    out[f"state/{key}"] = json.loads(json.dumps(resp, default=lambda b: f"<{len(b)} bytes {b[:16].hex()}...>"))
            except Exception as exc:  # noqa: BLE001
                out[f"state/{key}"] = err(exc)


async def stored_manifest(ld, image_sha384: bytes, out: dict) -> None:
    from pymobiledevice3.services.mobile_image_mounter import MobileImageMounterService

    async with MobileImageMounterService(ld) as mnt:
        try:
            manifest = await asyncio.wait_for(
                mnt.query_personalization_manifest(PERSONALIZED_IMAGE_TYPE, image_sha384), timeout=25
            )
            out["stored_manifest"] = {"len": len(manifest), "head": manifest[:32].hex()}
        except Exception as exc:  # noqa: BLE001
            out["stored_manifest"] = err(exc)


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.restore.tss import TSSError
    from pymobiledevice3.services.mobile_image_mounter import request_personalization_manifest

    stamp = time.strftime("%Y%m%d-%H%M%S")
    out: dict = {"stamp": stamp, "udid": UDID}
    image_bytes = IMAGE.read_bytes()
    trustcache_bytes = TRUSTCACHE.read_bytes()
    image_sha384 = hashlib.sha384(image_bytes).digest()
    out["image"] = {"len": len(image_bytes), "sha384": image_sha384.hex(), "trustcache_len": len(trustcache_bytes)}

    ld = await create_using_usbmux(serial=UDID)
    try:
        out["lockdown"] = {
            "product": ld.product_version,
            "build": ld.product_build_version,
            "activation_state": ld.all_values.get("ActivationState"),
            "brick_state": ld.all_values.get("BrickState"),
            "developer_mode": await ld.get_developer_mode_status(),
        }
        print("[*] lockdown:", out["lockdown"])

        await read_state(ld, out)
        print("[*] mounter state:", {k: v for k, v in out.items() if k.startswith("state/")})

        await stored_manifest(ld, image_sha384, out)
        print("[*] stored manifest:", out["stored_manifest"])

        # Fresh connection: the manifest query may have made the daemon drop the socket.
        async with open_mounter(ld) as mnt:
            ids = await asyncio.wait_for(mnt.query_personalization_identifiers(PERSONALIZED_IMAGE_TYPE), timeout=20)
            nonce = await asyncio.wait_for(mnt.query_nonce(PERSONALIZED_IMAGE_TYPE), timeout=20)
        out["ids"] = ids
        print("[*] identifiers:", ids, "nonce", len(nonce), "bytes")

        manifest_dict = __import__("plistlib").loads(BUILD_MANIFEST.read_bytes())
        try:
            ticket = await asyncio.wait_for(
                request_personalization_manifest(manifest_dict, ids, ld.ecid, nonce),
                timeout=180,
            )
            out["tss"] = {"ok": True, "ticket_len": len(ticket), "ticket_head": ticket[:32].hex()}
            tss_file = DDI / f"im4m-{stamp}.bin"
            tss_file.write_bytes(ticket)
            out["tss"]["saved"] = tss_file.name
        except TSSError as exc:
            out["tss"] = {"ok": False, "error": err(exc)}
            ticket = None
        except Exception as exc:  # noqa: BLE001
            out["tss"] = {"ok": False, "error": err(exc), "trace": traceback.format_exc()[-1500:]}
            ticket = None
        print("[*] tss:", out["tss"])

        if ticket:
            result: dict = {}
            try:
                async with open_mounter(ld) as mnt:
                    try:
                        await asyncio.wait_for(mnt.upload_image(IMAGE_TYPE, image_bytes, ticket), timeout=600)
                        result["upload"] = "Complete"
                    except Exception as exc:  # noqa: BLE001
                        result["upload"] = err(exc)
                    print("[*] upload:", result["upload"])
                    if result["upload"] == "Complete":
                        try:
                            await asyncio.wait_for(
                                mnt.mount_image(IMAGE_TYPE, ticket, extras={"ImageTrustCache": trustcache_bytes}),
                                timeout=300,
                            )
                            result["mount"] = "Complete"
                        except Exception as exc:  # noqa: BLE001
                            result["mount"] = err(exc)
                        print("[*] mount:", result["mount"])
            except Exception as exc:  # noqa: BLE001
                result["session"] = err(exc)
            out["mount_result"] = result

        # Post-attempt state and developer service walk.
        await read_state(ld, out)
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
        out["post_services"] = probes
        for name, value in probes.items():
            print(f"  {name:<48} {value}")

        out["post_developer_mode"] = await ld.get_developer_mode_status()
        out["activation_state_after"] = ld.all_values.get("ActivationState")
        print("[*] post:", out["post_developer_mode"], out["activation_state_after"])
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    dest = C.SNAPSHOTS / f"ddi-mount-{stamp}.json"
    dest.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", dest)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
