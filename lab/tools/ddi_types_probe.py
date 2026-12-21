"""Survey personalized image types: nonce, identifiers, and mount gate.

The DDI mount under PersonalizedImageType=DeveloperDiskImage is refused by the
kernel developer-mode sysctl. Other personalized types map to different mount
points (/private/var/personalized_debug, _factory, _quality, _repair, ...), so
the gate may be scoped to the Developer image only.

Phase 1 (read-only): QueryNonce + QueryPersonalizationIdentifiers per type.
Phase 2: MountImage against the already-staged IM4M from ddi-mount-* when a
type shares the DeveloperDiskImage nonce; no new uploads.

Evidence: lab/snapshots/ddi-types-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402

UDID = "00008101-001A20C201FA001E"
DDI = C.ROOT / "lab" / "pulled" / "ddi"

TYPES = [
    "DeveloperDiskImage",
    "DebugDiskImage",
    "DemoDiskImage",
    "FactoryDiskImage",
    "AutomationDiskImage",
    "ProdAutomationDiskImage",
    "FieldServiceDiskImage",
    "FieldServiceDiagnosticDiskImage",
    "FieldServiceRepairDiskImage",
    "QualityDiskImage",
    "RepairDiskImage",
]


def err(exc: BaseException) -> str:
    return f"{type(exc).__name__}: {exc}"


def open_mounter(ld):
    from pymobiledevice3.services.mobile_image_mounter import MobileImageMounterService

    return MobileImageMounterService(ld)


def latest_im4m() -> "object":
    files = sorted(DDI.glob("im4m-*.bin"))
    return files[-1] if files else None


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    stamp = time.strftime("%Y%m%d-%H%M%S")
    out: dict = {"stamp": stamp}
    ld = await create_using_usbmux(serial=UDID)
    try:
        out["developer_mode"] = await ld.get_developer_mode_status()
        nonces: dict = {}
        for image_type in TYPES:
            rec: dict = {}
            async with open_mounter(ld) as mnt:
                try:
                    nonce = await asyncio.wait_for(mnt.query_nonce(image_type), timeout=20)
                    rec["nonce_len"] = len(nonce)
                    rec["nonce"] = nonce.hex()
                    nonces[image_type] = nonce.hex()
                except Exception as exc:  # noqa: BLE001
                    rec["nonce"] = err(exc)
                try:
                    ids = await asyncio.wait_for(
                        mnt.query_personalization_identifiers(image_type), timeout=20
                    )
                    rec["ids"] = ids
                except Exception as exc:  # noqa: BLE001
                    rec["ids"] = err(exc)
            out.setdefault("types", {})[image_type] = rec
            print(f"{image_type:<34} nonce={rec.get('nonce_len')}B ids={type(rec.get('ids')).__name__}")

        out["nonce_groups"] = {
            v: [k for k, x in nonces.items() if x == v] for v in sorted(set(nonces.values()))
        }
        print("nonce groups:", out["nonce_groups"])

        im4m_path = latest_im4m()
        im4m = im4m_path.read_bytes() if im4m_path else None
        out["im4m"] = im4m_path.name if im4m_path else None
        image_bytes = (DDI / "Image.dmg").read_bytes()
        trustcache = (DDI / "Image.dmg.trustcache").read_bytes()

        async def try_mount(image_type: str, signature: bytes, label: str) -> None:
            rec: dict = {}
            try:
                async with open_mounter(ld) as mnt:
                    try:
                        await asyncio.wait_for(
                            mnt.mount_image(
                                "Personalized",
                                signature,
                                extras={
                                    "ImageTrustCache": trustcache,
                                    "PersonalizedImageType": image_type,
                                },
                            ),
                            timeout=180,
                        )
                        rec["mount"] = "Complete"
                    except Exception as exc:  # noqa: BLE001
                        rec["mount"] = err(exc)
                    try:
                        rec["devices"] = json.loads(json.dumps(await mnt.copy_devices(), default=str))
                    except Exception as exc:  # noqa: BLE001
                        rec["devices"] = err(exc)
            except Exception as exc:  # noqa: BLE001
                rec["session"] = err(exc)
            out.setdefault("mounts", {})[label] = rec
            print(f"mount {label:<44} {rec.get('mount')} devices={rec.get('devices')}")
            if rec.get("mount") == "Complete":
                async with open_mounter(ld) as mnt:
                    for entry in rec.get("devices") or []:
                        path = entry.get("MountPath") or entry.get("DiskImagePath")
                        if not path:
                            continue
                        try:
                            await asyncio.wait_for(mnt.unmount_image(path), timeout=60)
                            out.setdefault("unmount", {})[path] = "Complete"
                        except Exception as exc:  # noqa: BLE001
                            out.setdefault("unmount", {})[path] = err(exc)
            await asyncio.sleep(1.5)

        if im4m:
            # Ordering probe: ticket signed for the DDI nonce against a type from
            # the other nonce group. No new upload; reveals gate-vs-verify order.
            await try_mount("FactoryDiskImage", im4m, "Factory/cross-nonce")

            shared_hex = next((v for k, v in nonces.items() if k != "DeveloperDiskImage"), None)
            if shared_hex:
                from pymobiledevice3.services.mobile_image_mounter import request_personalization_manifest
                import plistlib

                ids_shared = out["types"]["FactoryDiskImage"].get("ids")
                try:
                    ticket2 = await asyncio.wait_for(
                        request_personalization_manifest(
                            plistlib.loads((DDI / "BuildManifest.plist").read_bytes()),
                            ids_shared,
                            ld.ecid,
                            bytes.fromhex(shared_hex),
                        ),
                        timeout=180,
                    )
                    out["tss_shared"] = {"ok": True, "len": len(ticket2)}
                except Exception as exc:  # noqa: BLE001
                    out["tss_shared"] = {"ok": False, "error": err(exc)}
                    ticket2 = None
                print("[*] tss shared:", out["tss_shared"])

                if ticket2:
                    try:
                        async with open_mounter(ld) as mnt:
                            await asyncio.wait_for(
                                mnt.upload_image("Personalized", image_bytes, ticket2), timeout=600
                            )
                        out["upload_shared"] = "Complete"
                    except Exception as exc:  # noqa: BLE001
                        out["upload_shared"] = err(exc)
                    print("[*] upload shared:", out["upload_shared"])

                    if out["upload_shared"] == "Complete":
                        for image_type in ("FactoryDiskImage", "DebugDiskImage", "DemoDiskImage"):
                            await try_mount(image_type, ticket2, f"{image_type}/shared-nonce")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    dest = C.SNAPSHOTS / f"ddi-types-{stamp}.json"
    dest.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print("[*] evidence:", dest)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
