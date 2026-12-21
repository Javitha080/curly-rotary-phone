"""Service-offer matrix + file_relay dump attempt on the unactivated device.

Read-only: queries lockdown for each service's connection attributes (opens no
data session), then tries file_relay sources that could expose /var/mobile/Library/mad.
"""
import asyncio
import gzip
import io
import os
import traceback

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.file_relay import FileRelayService

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
OUT = os.path.join("lab", "logs")

SERVICES = [
    "com.apple.afc",
    "com.apple.afc.root",
    "com.apple.mobilebackup2",
    "com.apple.mobilebackup",
    "com.apple.mobile.file_relay",
    "com.apple.mobile.installation_proxy",
    "com.apple.mobile.installd",
    "com.apple.mobile.MCInstall",
    "com.apple.mobile.assertion_agent",
    "com.apple.mobile.diagnostics_relay",
    "com.apple.mobile.heartbeat",
    "com.apple.mobile.notification_proxy",
    "com.apple.mobile.SpringBoardServices",
    "com.apple.mobile.springboardservices",
    "com.apple.mobile.softwareupdated",
    "com.apple.mobile.activation",
    "com.apple.mobile.restored",
    "com.apple.mobile.iTunes",
    "com.apple.mobile.house_arrest",
    "com.apple.mobilegestalt.xpc",
    "com.apple.MobileGestalt.xpc",
    "com.apple.purplebuddy",
    "com.apple.mobile.data_sync",
    "com.apple.mobile.sync_data_class",
    "com.apple.mobile.ubiquity.dataclass",
    "com.apple.mobile.obliteration",
    "com.apple.mobile.wireless_lockdown",
    "com.apple.mobile.crashreportmover",
    "com.apple.crashreportcopymobile",
    "com.apple.mobile.SIMStatus",
    "com.apple.mobile.RestoreApp",
    "com.apple.mobile.software_update",
    "com.apple.internal.devicecompute",
    "com.apple.mobile.debug",
    "com.apple.mobile.enterprise",
    "com.apple.mobile.keybagd",
    "com.apple.mobile.kbd",
    "com.apple.mobile.usbmuxd",
    "com.apple.mobile.lockdown",
]


def parse_cpio(data: bytes):
    off = 0
    entries = []
    while off + 110 <= len(data):
        hdr = data[off:off + 110]
        if not hdr.startswith(b"070701"):
            break
        try:
            namesize = int(hdr[94:102], 16)
            filesize = int(hdr[54:62], 16)
        except ValueError:
            break
        name_off = off + 110
        name = data[name_off:name_off + namesize - 1].decode("utf-8", "replace")
        data_off = name_off + namesize
        data_off = (data_off + 3) & ~3
        entries.append((name, filesize))
        off = (data_off + filesize + 3) & ~3
        if name == "TRAILER!!!":
            break
    return entries


async def try_file_relay(ld, sources):
    tag = "-".join(sources).replace("/", "_")[:40]
    try:
        async with FileRelayService(ld) as fr:
            raw = await asyncio.wait_for(fr.request_sources(sources), timeout=90)
        if raw is None:
            print(f"FRELAY {sources}: no ack (None)")
            return
        path = os.path.join(OUT, f"filerelay-{tag}.bin")
        with open(path, "wb") as f:
            f.write(raw)
        print(f"FRELAY {sources}: {len(raw)} bytes -> {path} magic={raw[:4].hex()}")
        body = raw
        if raw[:2] == b"\x1f\x8b":
            try:
                body = gzip.decompress(raw)
                print(f"  gzip ok, {len(body)} bytes, cpio={body[:6]}")
            except Exception as e:
                print("  gzip fail:", e)
        entries = parse_cpio(body)
        print(f"  cpio entries: {len(entries)}")
        for name, size in entries[:40]:
            print(f"    {name} ({size})")
    except Exception as e:
        print(f"FRELAY {sources}: FAIL {type(e).__name__}: {e}")
        traceback.print_exc()


async def main():
    ld = await create_using_usbmux(serial=UDID)
    pr = ld.pair_record
    keys = sorted(pr.keys()) if isinstance(pr, dict) else []
    print("pair_record keys:", keys)
    print("has EscrowBag:", "EscrowBag" in pr)

    offered = []
    for name in SERVICES:
        got = False
        for esc in (False, True):
            if esc and "EscrowBag" not in pr:
                continue
            try:
                attr = await ld.get_service_connection_attributes(name, include_escrow_bag=esc)
                clean = {k: v for k, v in attr.items() if k not in ("Port",)}
                print(f"OFFERED {name} escrow={esc} port={attr.get('Port')} attrs={clean}")
                offered.append(name)
                got = True
                break
            except Exception as e:
                print(f"DENIED  {name} escrow={esc}: {type(e).__name__}: {e}")
        if got:
            continue

    print("offered:", offered)

    for sources in (["MobileActivation"], ["Lockdown"], ["MobileBackup"], ["MobileInstallation"]):
        await try_file_relay(ld, sources)


asyncio.run(main())
