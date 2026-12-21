"""Phase 5 — speak the REAL protocols on the two open XPC channels:
  A) storage_mounter_proxy.bridge  (mobile_storage_proxy commands, XPCRequestDictionary wrapper)
  B) remote.installcoordination_proxy  (RequestVersion/ProtocolVersion-gated Query)

Both channels handshook in Phase 4; this verifies end-to-end daemon answers at Hello.
Read-only commands only (CopyDevices / QueryDeveloperModeStatus / identifiers / nonce / Query).
Evidence: lab/logs/rsd_channel_verify.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib

from pymobiledevice3.remote import userspace_tunnel
from pymobiledevice3.services.install_coordination_proxy import InstallCoordinationProxyService
from pymobiledevice3.services.storage_mounter_bridge import StorageMounterBridgeService

SERIAL = "00008101-001A20C201FA001E"
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\rsd_channel_verify.txt")
lines: list[str] = []


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


def fmt(obj) -> str:
    return repr(obj)[:600]


async def main() -> int:
    log(f"channel verify {dt.datetime.now().isoformat(timespec='seconds')}")
    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        # ---- A) storage_mounter bridge ----
        log("=== storage_mounter_proxy.bridge ===")
        try:
            async with StorageMounterBridgeService(rsd) as mounter:
                try:
                    devs = await asyncio.wait_for(mounter.copy_devices(), timeout=10)
                    log(f"  CopyDevices: {fmt(devs)}")
                except Exception as e:
                    log(f"  CopyDevices: {type(e).__name__}: {e}")
                try:
                    dm = await asyncio.wait_for(mounter.query_developer_mode_status(), timeout=10)
                    log(f"  QueryDeveloperModeStatus: {fmt(dm)}")
                except Exception as e:
                    log(f"  QueryDeveloperModeStatus: {type(e).__name__}: {e}")
                try:
                    ids = await asyncio.wait_for(mounter.query_personalization_identifiers(), timeout=10)
                    log(f"  QueryPersonalizationIdentifiers: {fmt(ids)}")
                except Exception as e:
                    log(f"  QueryPersonalizationIdentifiers: {type(e).__name__}: {e}")
                try:
                    nonce = await asyncio.wait_for(mounter.query_nonce(), timeout=10)
                    log(f"  QueryNonce: {fmt(nonce)}")
                except Exception as e:
                    log(f"  QueryNonce: {type(e).__name__}: {e}")
                # probe one invoke() beyond the known set to map the daemon's command surface
                for cmd in ("ImageType", "CopyAllImages", "QueryAllPersonalizedImages"):
                    try:
                        r = await asyncio.wait_for(mounter.invoke(cmd), timeout=8)
                        log(f"  invoke {cmd}: {fmt(r)}")
                    except Exception as e:
                        log(f"  invoke {cmd}: {type(e).__name__}: {str(e)[:250]}")
        except Exception as e:
            log(f"  bridge session: {type(e).__name__}: {e}")

        # ---- B) installcoordination Query ----
        log("=== remote.installcoordination_proxy ===")
        bundles = [
            "com.apple.Preferences",
            "com.apple.mobilesafari",
            "com.apple.springboard",
            "com.apple.Setup",
            "com.apple.AppStore",
        ]
        try:
            async with InstallCoordinationProxyService(rsd) as ic:
                for b in bundles:
                    try:
                        rec = await asyncio.wait_for(ic.query(b), timeout=10)
                        log(f"  Query {b}: uuid={rec.db_uuid} seq={rec.db_sequence} "
                            f"path={rec.install_path} pid={rec.persistent_identifier.hex()[:32]}")
                    except Exception as e:
                        log(f"  Query {b}: {type(e).__name__}: {str(e)[:300]}")
        except Exception as e:
            log(f"  ic session: {type(e).__name__}: {e}")

        log("done")
        return 0
    finally:
        for attr in ("close", "disconnect"):
            fn = getattr(rsd, attr, None)
            if callable(fn):
                try:
                    r = fn()
                    if asyncio.iscoroutine(r):
                        await r
                except Exception:
                    pass
                break


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
