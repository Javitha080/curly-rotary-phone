"""AFC content-write retest v2 on 27.2.1 using the CORRECT pymobiledevice3 API
(set_file_contents / push / fwrite). Push a canary WITH BYTES to /Books and /
root, read it back, report sizes, then delete. Non-destructive: only our own
canary files."""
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
            name = f"_afcprobe2_{abs(hash(dest_dir)) % 10000}.bin"
            remote = dest_dir.rstrip("/") + "/" + name
            try:
                await afc.set_file_contents(remote, CANARY)
                results.append(f"[set  ] {remote}: OK ({len(CANARY)} bytes)")
            except Exception as exc:  # noqa: BLE001
                results.append(f"[set  ] {remote}: FAIL {type(exc).__name__}: {exc}")
                continue
            try:
                back = await afc.get_file_contents(remote)
                ok = back == CANARY
                results.append(f"[get  ] {remote}: {len(back)} bytes match={ok}")
            except Exception as exc:  # noqa: BLE001
                results.append(f"[get  ] {remote}: FAIL {type(exc).__name__}: {exc}")
            try:
                st = await afc.stat(remote)
                results.append(f"[stat ] {remote}: size={st.get('st_size')}")
            except Exception as exc:  # noqa: BLE001
                results.append(f"[stat ] {remote}: FAIL {type(exc).__name__}: {exc}")
            try:
                ents = await afc.listdir(dest_dir)
                results.append(f"[list ] {dest_dir}: canary_present={name in ents}")
            except Exception as exc:  # noqa: BLE001
                results.append(f"[list ] {dest_dir}: FAIL {type(exc).__name__}: {exc}")
            try:
                await afc.remove(remote)
                results.append(f"[rm   ] {remote}: OK")
            except Exception as exc:  # noqa: BLE001
                results.append(f"[rm   ] {remote}: FAIL {type(exc).__name__}: {exc}")

        # Existing probe files from earlier sessions: do they have content?
        for probe in ("/.ma_afc_probe_24b156.txt", "/.ma_afc_diag1.txt", "/lab-gate-trav.bin"):
            try:
                data = await afc.get_file_contents(probe)
                results.append(f"[old  ] {probe}: {len(data)} bytes head={data[:40]!r}")
            except Exception as exc:  # noqa: BLE001
                results.append(f"[old  ] {probe}: FAIL {type(exc).__name__}: {exc}")

        # push() API test (local temp -> remote)
        tmp = pathlib.Path("_afc_push_tmp.bin")
        tmp.write_bytes(CANARY + b"-PUSH")
        try:
            await afc.push(str(tmp), "/_afcprobe_push.bin")
            back = await afc.get_file_contents("/_afcprobe_push.bin")
            results.append(f"[push ] /_afcprobe_push.bin: {len(back)} bytes match={back == CANARY + b'-PUSH'}")
            await afc.remove("/_afcprobe_push.bin")
        except Exception as exc:  # noqa: BLE001
            results.append(f"[push ] FAIL {type(exc).__name__}: {exc}")
        finally:
            tmp.unlink(missing_ok=True)
    finally:
        try:
            await lockdown.close()
        except Exception:  # noqa: BLE001
            pass

    out = C.LOGS / "afc-write-retest2.txt"
    out.write_text("\n".join(results) + "\n", encoding="utf-8")
    print("\n".join(results))
    print(f"[+] -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
