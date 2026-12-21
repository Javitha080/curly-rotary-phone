"""One-command teardown + re-verification for the captive-portal harness (§10).

Idempotent.  Does all of it:

  1. flushes the ARP entries we poisoned (``arp -d``),
  2. Mode A: reminds you to restore the adapter / confirm the phone
     re-associated to the real AP and got a lease back,
  3. re-measures the phone's address (never assumes it kept ``.102``),
  4. re-verifies via usbmux that ``ProductVersion``, ``BuildVersion``,
     ``ActivationState`` and ``BrickState`` are unchanged vs the baseline,
  5. confirms lockdown ``62078`` and ``57498`` are reachable again.

    python lab/tools/portal/revert.py --gateway 192.168.8.1 --phone 192.168.8.108
    python lab/tools/portal/revert.py --flush-all --phone 192.168.8.108
"""
from __future__ import annotations

import argparse
import json
import pathlib
import socket
import subprocess
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))          # portal/
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))      # lab/tools
import _common as C  # noqa: E402

BASELINE = C.LAB / "device-info.json"
FOUR = ("ProductVersion", "BuildVersion", "ActivationState", "BrickState")


def find_key(obj, key: str):
    """Recursively find `key` anywhere in a nested dict/list."""
    if isinstance(obj, dict):
        if key in obj:
            return obj[key]
        for v in obj.values():
            r = find_key(v, key)
            if r is not None:
                return r
    elif isinstance(obj, list):
        for v in obj:
            r = find_key(v, key)
            if r is not None:
                return r
    return None


def load_baseline() -> dict:
    if not BASELINE.is_file():
        return {}
    try:
        data = json.loads(BASELINE.read_text(encoding="utf-8"))
    except Exception:  # noqa: BLE001
        return {}
    return {k: find_key(data, k) for k in FOUR}


def flush_arp(ips: list[str], flush_all: bool) -> None:
    if flush_all:
        cmds = [["arp", "-d", "*"]]
    else:
        cmds = [["arp", "-d", ip] for ip in ips if ip]
    for cmd in cmds:
        try:
            r = subprocess.run(cmd, capture_output=True, text=True, timeout=15)
            out = ((r.stdout or "") + (r.stderr or "")).strip()
            print(f"[arp] {' '.join(cmd)} -> rc={r.returncode} {out[:120]}")
        except Exception as exc:  # noqa: BLE001
            print(f"[arp] {' '.join(cmd)} failed: {exc}")


def ping(ip: str, timeout_ms: int = 1500) -> bool:
    try:
        r = subprocess.run(["ping", "-n", "1", "-w", str(timeout_ms), ip],
                           capture_output=True, text=True, timeout=10)
        return r.returncode == 0
    except Exception:  # noqa: BLE001
        return False


def port_open(ip: str, port: int, timeout: float = 2.0) -> bool:
    try:
        with socket.create_connection((ip, port), timeout=timeout):
            return True
    except OSError:
        return False


def current_device_fields() -> dict:
    import asyncio

    async def q() -> dict:
        from pymobiledevice3.lockdown import create_using_usbmux
        ld = await create_using_usbmux()
        try:
            vals = ld.all_values
            return {k: vals.get(k) for k in FOUR}
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass

    try:
        return asyncio.run(q())
    except Exception as exc:  # noqa: BLE001
        print(f"[!] usbmux query failed: {type(exc).__name__}: {exc}")
        return {}


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Portal harness teardown + re-verify")
    ap.add_argument("--gateway", default="192.168.8.1")
    ap.add_argument("--resolver", default=None)
    ap.add_argument("--phone", default=None)
    ap.add_argument("--flush-all", action="store_true")
    ap.add_argument("--skip-arp", action="store_true")
    args = ap.parse_args()

    print("=== revert: teardown ===")
    # listeners are in other processes; nothing to stop here beyond ARP
    if not args.skip_arp:
        ips = [args.gateway, args.resolver]
        flush_arp([i for i in ips if i], args.flush_all)
    if args.phone:
        print(f"[check] phone {args.phone} reachable={ping(args.phone)}")

    print("\n=== revert: Mode A note ===")
    print("  if you hosted an AP: restore the adapter to its previous role and")
    print("  confirm the phone re-associated to the real AP and got a lease.")
    print("  (the harness never changes adapter role itself; netsh/ICS is manual)")

    print("\n=== revert: re-measure phone address ===")
    if args.phone:
        ok = ping(args.phone)
        print(f"  {args.phone} -> {'reachable' if ok else 'NO REPLY'} "
              "(do NOT assume the old address survived DHCP)")
    else:
        print("  pass --phone to re-measure; a new lease may hand a different IP")

    print("\n=== revert: device state (usbmux) ===")
    cur = current_device_fields()
    base = load_baseline()
    if not cur:
        print("  could not read the device; verify manually")
        changed = True
    else:
        changed = False
        for k in FOUR:
            b, c = base.get(k), cur.get(k)
            if b is None:
                tag = f"current={c!r} (no baseline)"
                verdict = "INFO"
            elif b == c:
                tag = f"{c!r} (baseline {b!r})"
                verdict = "UNCHANGED"
            else:
                tag = f"{c!r} (baseline {b!r})"
                verdict = "CHANGED"
                changed = True
            print(f"  {k:<18} {verdict:<10} {tag}")

    print("\n=== revert: service reachability ===")
    if args.phone:
        for port in (62078, 57498):
            print(f"  {args.phone}:{port} -> {'open' if port_open(args.phone, port) else 'CLOSED'}")
    else:
        print("  pass --phone to probe 62078 / 57498")

    print("\n[done] revert is idempotent; re-run any time.")
    return 1 if changed else 0


if __name__ == "__main__":
    raise SystemExit(main())
