"""Live AFC content-write retest on 27.2.1: push a canary WITH BYTES to Media
(Books/ and root), read it back, report sizes, then delete.

Earlier session recorded '0-byte create only (0xE800400A)' for AFC writes.
R1nderPest 2.4 relies on afc push of real file content (bookassetd planting),
so this must be re-verified precisely: create vs write-content vs read-back.
Non-destructive: only our own canary files, removed at the end.
"""
from __future__ import annotations

import os

import asyncio
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
CANARY = b"AFCWRITEPROBE-27.2.1-" + b"X" * 64


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    lockdown = await create_using_usbmux(serial=UDID, connection_type="USB")
    results: list[str] = []
    try:
        afc = AfcService(lockdown)
        for dest_dir in ("/Books", "/"):
            name = f"_afcprobe_{abs(hash(dest_dir)) % 10000}.bin"
            remote = dest_dir.rstrip("/") + "/" + name
            try:
                await afc.write(remote, CANARY)
                results.append(f"[write] {remote}: OK ({len(CANARY)} bytes)")
            except Exception as exc:  # noqa: BLE001
                results.append(f"[write] {remote}: FAIL {type(exc).__name__}: {exc}")
                continue
            try:
                back = await afc.read(remote)
                ok = back == CANARY
                results.append(
                    f"[read ] {remote}: {len(back)} bytes match={ok}"
                )
            except Exception as exc:  # noqa: BLE001
                results.append(f"[read ] {remote}: FAIL {type(exc).__name__}: {exc}")
            # listing check
            try:
                ents = await afc.listdir(dest_dir)
                present = name in ents
                results.append(f"[list ] {dest_dir}: canary_present={present}")
            except Exception as exc:  # noqa: BLE001
                results.append(f"[list ] {dest_dir}: FAIL {type(exc).__name__}: {exc}")
            # cleanup
            try:
                await afc.remove(remote)
                results.append(f"[rm   ] {remote}: OK")
            except Exception as exc:  # noqa: BLE001
                results.append(f"[rm   ] {remote}: FAIL {type(exc).__name__}: {exc}")

        # Also check Books dir contents (is there an existing Books dir?)
        try:
            ents = await afc.listdir("/")
            results.append(f"[list ] / root: {sorted(ents)[:40]}")
        except Exception as exc:  # noqa: BLE001
            results.append(f"[list ] / root: FAIL {exc}")
    finally:
        try:
            lockdown.close()
        except Exception:  # noqa: BLE001
            pass

    out = C.LOGS / "afc-write-retest.txt"
    out.write_text("\n".join(results) + "\n", encoding="utf-8")
    print("\n".join(results))
    print(f"[+] -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
