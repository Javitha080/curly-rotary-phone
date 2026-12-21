"""apps_at_hello.py - enumerate processes/apps running while the device sits
at the activation/Hello state (user directive), and capture any device-side
activation attempts now that the device is online.

Method: syslog_relay capture for N seconds, parse (process, pid) pairs from
line headers, tally, plus keyword scan for activation/Setup/budd/albert lines.
Also observe insecure notifications during the window (registered observers
may catch device-side state transitions).

Read-only. Evidence: lab/snapshots/apps-at-hello-<stamp>.json +
lab/logs/apps-at-hello-<stamp>.log
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import re
import struct
import sys
from collections import Counter

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

DURATION = 90

HDR = re.compile(
    r"^(?P<mon>\w{3}) (?P<day>\d+) (?P<time>\S+) \S+ "
    r"(?P<proc>[A-Za-z0-9_\-\.]+?)(?:\((?P<lib>[^)]*)\))?\[(?P<pid>\d+)\]"
)


async def amain() -> int:
    C.ensure_dirs()
    snap: dict = {"started": C.now_iso(), "duration_s": DURATION}
    log_lines: list[str] = []

    def log(s: str) -> None:
        log_lines.append(s)
        print(s, flush=True)

    ld = await act.connect()
    buf = {"raw": b"", "stop": False}
    try:
        # register insecure notification observers for state transitions
        try:
            nconn = await ld.start_lockdown_service(
                "com.apple.mobile.insecure_notification_proxy")
            for note in (
                "com.apple.mobile.lockdown.activation_state",
                "com.apple.purplebuddy.setupdone",
                "com.apple.purplebuddy.setupexited",
                "com.apple.springboard.lockstate",
                "com.apple.mobileactivationd.activation_state",
                "com.apple.springboard.hasBlankedScreen",
            ):
                await nconn.send_plist({"Command": "ObserveNotification",
                                        "Name": note})
            snap["notify_registered"] = True

            async def note_reader():
                got = []
                try:
                    while not buf["stop"]:
                        try:
                            r = await asyncio.wait_for(nconn.recv_plist(), timeout=1.0)
                        except asyncio.TimeoutError:
                            continue
                        except Exception:  # noqa: BLE001
                            break
                        if r is None:
                            break
                        got.append(r)
                finally:
                    snap["notifications"] = got

                asyncio.create_task(note_reader())
        except Exception as e:  # noqa: BLE001
            snap["notify_registered"] = f"<{type(e).__name__}: {e}>"
            nconn = None

        # syslog capture
        sconn = await ld.start_lockdown_service("com.apple.syslog_relay")

        async def cap():
            try:
                while not buf["stop"]:
                    try:
                        data = await asyncio.wait_for(sconn.recv_any(4096), timeout=1.0)
                    except asyncio.TimeoutError:
                        continue
                    if not data:
                        break
                    buf["raw"] += data
            finally:
                try:
                    await sconn.close()
                except Exception:  # noqa: BLE001
                    pass

        task = asyncio.create_task(cap())
        log(f"capturing syslog for {DURATION}s ...")
        await asyncio.sleep(DURATION)
        buf["stop"] = True
        try:
            await asyncio.wait_for(task, timeout=5)
        except Exception:  # noqa: BLE001
            task.cancel()
        if nconn is not None:
            try:
                await nconn.close()
            except Exception:  # noqa: BLE001
                pass
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    # parse
    raw = buf["raw"]
    msgs, off = [], 0
    while off + 4 <= len(raw):
        ln = struct.unpack(">I", raw[off:off + 4])[0]
        if ln == 0 or ln > (1 << 20) or off + 4 + ln > len(raw):
            msgs = [p.decode("utf-8", "replace").strip()
                    for p in raw.split(b"\x00") if p.strip()]
            break
        msgs.append(raw[off + 4:off + 4 + ln].rstrip(b"\x00").decode("utf-8", "replace"))
        off += 4 + ln

    procs: Counter = Counter()
    pids: dict = {}
    for m in msgs:
        h = HDR.match(m)
        if h:
            p = h.group("proc")
            procs[p] += 1
            pids.setdefault(p, h.group("pid"))

    kw = ("albert", "activation", "activate", "budd", "setup", "purplebuddy",
          "hello", "lockdown", "mobileactivationd", "https", "url",
          "postponement", "wireless", "wifi", "captive", "fairplay", "icloud",
          "appleid", "account")
    matches = [m for m in msgs if any(k in m.lower() for k in kw)]

    snap["total_msgs"] = len(msgs)
    snap["processes"] = [
        {"name": n, "pid": pids.get(n), "lines": c}
        for n, c in procs.most_common()
    ]
    snap["keyword_matches"] = matches[-200:]

    log(f"\ntotal msgs: {len(msgs)}  unique processes: {len(procs)}")
    log("\n== running processes (name, pid, lines) ==")
    for n, c in procs.most_common():
        log(f"  {n:40s} pid={pids.get(n,'?'):>6s}  lines={c}")
    log(f"\n== keyword matches: {len(matches)} (last 60) ==")
    for m in matches[-60:]:
        log("  " + m[:300])

    (C.LOGS / f"apps-at-hello-{C.stamp()}.log").write_text(
        "\n".join(log_lines), encoding="utf-8")
    path = C.SNAPSHOTS / f"apps-at-hello-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
