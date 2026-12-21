"""Spawn fresh mobileactivationd instances over lockdown while capturing the
live syslog relay, to catch the unconditional main() startup dump
(`should_hactivate: %s`) at a moment we control (no reboot race).

Also probes com.apple.mobileactivationd.lockdown as a direct service name.
Non-destructive: only connects/closes; no commands are sent.
"""
from __future__ import annotations

import os

import asyncio
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
NEEDLES = ("should_hactivate", "has_telephony", "dev board", "overriding hactivation",
           "hactivation override", "Mobile Activation Startup", "build_version")


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.syslog import SyslogService

    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    out = C.LOGS / "mad-spawn-syslog.txt"
    lines: list[str] = []
    stop = asyncio.Event()

    async def capture() -> None:
        svc = SyslogService(ld)
        n = 0
        try:
            async for line in svc.watch():
                if stop.is_set():
                    break
                if isinstance(line, bytes):
                    line = line.decode("utf-8", "replace")
                n += 1
                lines.append(line)
        except Exception as exc:  # noqa: BLE001
            lines.append(f"[capture ended: {type(exc).__name__}: {exc}]")

    cap_task = asyncio.create_task(capture())
    await asyncio.sleep(2.0)

    results: list[str] = []
    for i in range(3):
        for name in ("com.apple.mobileactivationd", "com.apple.mobileactivationd.lockdown"):
            try:
                conn = await ld.start_lockdown_service(name)
                results.append(f"[spawn {i}] {name}: STARTED conn={type(conn).__name__}")
                try:
                    conn.close()
                except Exception:  # noqa: BLE001
                    pass
            except Exception as exc:  # noqa: BLE001
                results.append(f"[spawn {i}] {name}: FAIL {type(exc).__name__}: {exc}")
        await asyncio.sleep(4.0)

    await asyncio.sleep(6.0)
    stop.set()
    try:
        await asyncio.wait_for(cap_task, timeout=5)
    except Exception:  # noqa: BLE001
        cap_task.cancel()

    # filter
    hits = [ln for ln in lines if any(nd in ln for nd in NEEDLES)]
    mad_lines = [ln for ln in lines if "mobileactivationd" in ln.lower() or "mad" in ln.lower()]
    out.write_text(
        "=== spawn results ===\n" + "\n".join(results) +
        f"\n\n=== captured {len(lines)} lines, mad-ish {len(mad_lines)}, hits {len(hits)} ===\n" +
        "\n".join(mad_lines[:120]) +
        "\n\n=== NEEDLE HITS ===\n" + "\n".join(hits) + "\n",
        encoding="utf-8",
    )
    print("\n".join(results))
    print(f"[+] captured {len(lines)} lines, mad-ish {len(mad_lines)}, hits {len(hits)}")
    for h in hits[:30]:
        print("  HIT:", h[:300])
    print(f"[+] -> {out}")
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
