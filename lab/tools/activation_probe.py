"""Run the ios-activation-protocol-notes probes with device identity filled in.

Reads UDID/serial/IMEI from the live device (fallback: lab/device-info.json),
sets TARGET_UDID / TARGET_SERIAL / TARGET_IMEI, runs the selected script, and
tees the output to lab/logs/.

    python lab/tools/activation_probe.py --list
    python lab/tools/activation_probe.py                       # extract_randomness.py
    python lab/tools/activation_probe.py --script service_surface.py
    python lab/tools/activation_probe.py --script record_matrix.py -- structure

The notes scripts are read-only aside from the five allowed mobileactivationd
commands; the device stays Unactivated.
"""
from __future__ import annotations

import argparse
import json
import os
import pathlib
import subprocess
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = (
    C.ROOT
    / "ios-activation-protocol-notes-main"
    / "ios-activation-protocol-notes-main"
    / "scripts"
)


def resolve_device() -> dict[str, str]:
    values: dict[str, str] = {}
    try:
        import asyncio

        from pymobiledevice3.lockdown import create_using_usbmux

        async def fetch():
            ld = await create_using_usbmux()
            try:
                return {
                    "udid": await ld.get_value(key="UniqueDeviceID"),
                    "serial": await ld.get_value(key="SerialNumber"),
                    "imei": await ld.get_value(key="InternationalMobileEquipmentIdentity"),
                }
            finally:
                try:
                    await ld.close()
                except Exception:
                    pass

        values.update(asyncio.run(fetch()))
    except Exception as exc:  # noqa: BLE001
        print(f"[!] live identity unavailable ({type(exc).__name__}: {exc}); using snapshot")

    if not values.get("udid") or not values.get("serial"):
        snap = C.LAB / "device-info.json"
        if snap.exists():
            data = json.loads(snap.read_text(encoding="utf-8"))
            values.setdefault("udid", data.get("UniqueDeviceID"))
            values.setdefault("serial", data.get("SerialNumber"))
            values.setdefault("imei", data.get("InternationalMobileEquipmentIdentity"))

    return {k: v for k, v in values.items() if v}


def list_scripts() -> int:
    if not NOTES.exists():
        print(f"notes dir not found: {NOTES}")
        return 1
    for path in sorted(NOTES.glob("*.py")):
        first = ""
        for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
            if line.strip().startswith('"""') and line.strip() != '"""':
                first = line.strip().strip('"')
                break
            if line.strip() == '"""':
                continue
        print(f"  {path.name:<28} {first}")
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Run an activation-protocol probe")
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--script", default="extract_randomness.py")
    ap.add_argument("--timeout", type=float, default=300.0)
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("rest", nargs=argparse.REMAINDER, help="arguments passed to the script")
    args = ap.parse_args()

    if args.list:
        return list_scripts()

    script = NOTES / args.script
    if not script.exists():
        print(f"script not found: {script}")
        return 1

    ids = resolve_device()
    if not ids.get("udid") or not ids.get("serial"):
        print("missing UDID/serial; cannot run")
        return 1
    env = os.environ.copy()
    env["TARGET_UDID"] = ids["udid"]
    env["TARGET_SERIAL"] = ids["serial"]
    if ids.get("imei"):
        env["TARGET_IMEI"] = ids["imei"]

    print(f"[*] script : {script.name}")
    print(f"[*] device : {ids['udid']} / {ids['serial']} / IMEI {'set' if ids.get('imei') else 'missing'}")
    cmd = [sys.executable, str(script)]
    if args.rest:
        rest = list(args.rest)
        if rest and rest[0] == "--":
            rest = rest[1:]
        cmd.extend(rest)
    print(f"[*] command: {' '.join(cmd)}")
    if args.dry_run:
        return 0

    log = C.log_file(f"activation-{script.stem}")
    with log.open("w", encoding="utf-8") as handle:
        proc = subprocess.Popen(
            cmd,
            cwd=str(NOTES),
            env=env,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            encoding="utf-8",
            errors="replace",
        )
        try:
            assert proc.stdout is not None
            for line in proc.stdout:
                print(line, end="")
                handle.write(line)
            proc.wait(timeout=args.timeout)
        except subprocess.TimeoutExpired:
            proc.kill()
            print(f"[!] timed out after {args.timeout}s")
        except KeyboardInterrupt:
            proc.kill()
            print("[!] interrupted")
        finally:
            if proc.poll() is None:
                proc.kill()

    print(f"[*] exit={proc.returncode}  log={log}")
    return proc.returncode or 0


if __name__ == "__main__":
    raise SystemExit(main())
