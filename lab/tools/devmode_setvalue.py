"""Two decisive probes:

A. DeveloperModeStatus via SetValue over classic lockdown.
   get_value(domain='com.apple.security.mac.amfi', key='DeveloperModeStatus')
   reads False. If the same domain accepts a write, the reader may pick it up
   (same mechanism as the proven com.apple.mobile.iTunes SetValue).
   Re-read after write; also re-read after a reboot later if write accepted.

B. Classify remote.trusted StartService: does it die for EVERY service
   (endpoint doesn't support StartService) or only gated ones?
   Test with com.apple.mobileactivationd (allowed over classic) as control.

Evidence: lab/logs/devmode_setvalue.txt
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))

import activation as act  # noqa: E402
from pymobiledevice3.remote import userspace_tunnel  # noqa: E402

SERIAL = "00008101-001A20C201FA001E"
AMFI_DOMAIN = "com.apple.security.mac.amfi"
LOG = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\devmode_setvalue.txt")
lines: list[str] = []


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(f"{dt.datetime.now().strftime('%H:%M:%S')} {s}")
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


async def part_a() -> None:
    log("=== A: DeveloperModeStatus SetValue over classic lockdown ===")
    ld = await act.connect()
    try:
        before = await ld.get_value(domain=AMFI_DOMAIN, key="DeveloperModeStatus")
        log(f"before: {before!r}")
        try:
            resp = await ld.set_value(True, AMFI_DOMAIN, "DeveloperModeStatus")
            log(f"set_value(True) -> {resp!r}")
        except Exception as e:
            log(f"set_value FAILED: {type(e).__name__}: {e}")
        after = await ld.get_value(domain=AMFI_DOMAIN, key="DeveloperModeStatus")
        log(f"after: {after!r}")
        # also probe which keys the domain exposes (lockdown lists dict when key omitted)
        try:
            whole = await ld.get_value(domain=AMFI_DOMAIN)
            log(f"domain dump: {whole!r}")
        except Exception as e:
            log(f"domain dump FAILED: {type(e).__name__}: {e}")
    finally:
        try:
            await ld.close()
        except Exception:
            pass


async def part_b() -> None:
    log("=== B: remote.trusted StartService control test ===")
    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        conn = await rsd.start_lockdown_service("com.apple.mobile.lockdown.remote.trusted")
        try:
            for svc in ("com.apple.mobileactivationd",      # allowed over classic
                        "com.apple.afc",                   # allowed over classic
                        "com.apple.mobile.installation_proxy"):  # gated
                try:
                    await asyncio.wait_for(
                        conn.send_plist({"Request": "StartService", "Label": "probe", "Service": svc}),
                        timeout=5)
                    resp = await asyncio.wait_for(conn.recv_plist(), timeout=6)
                    log(f"  {svc} -> {resp!r}")
                except Exception as e:
                    log(f"  {svc} -> {type(e).__name__}: {e}")
                    try:
                        await conn.close()
                    except Exception:
                        pass
                    conn = await rsd.start_lockdown_service("com.apple.mobile.lockdown.remote.trusted")
        finally:
            try:
                await conn.close()
            except Exception:
                pass
    finally:
        try:
            await rsd.close()
        except Exception:
            pass


async def main() -> int:
    log(f"probe {dt.datetime.now().isoformat(timespec='seconds')}")
    await part_a()
    await part_b()
    return 0


if __name__ == "__main__":
    raise SystemExit(act.run(main()))
