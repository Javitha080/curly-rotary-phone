"""Inspect the mad startup window in mini-1B JSONL: every record between
03:07:20.4 and 03:07:30, plus all records with library_uuid 445A283D...
(the one failing uuidtext lookup), to see if mad's maLog startup lines were
dropped, emptied, or mangled."""
from __future__ import annotations

import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

SRC = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\mini-1B.jsonl")

# window: 2026-12-12T03:07:20.4Z .. 03:07:30Z  (nanosecond epoch)
import datetime as dt  # noqa: E402

T0 = dt.datetime(2026, 12, 12, 3, 7, 20, 400000, tzinfo=dt.timezone.utc).timestamp() * 1e9
T1 = dt.datetime(2026, 12, 12, 3, 7, 30, tzinfo=dt.timezone.utc).timestamp() * 1e9
BAD_LIB = "445A283D5F1B34B88419EE655DDAA526"


def main() -> int:
    window: list[dict] = []
    badlib: list[dict] = []
    empty_msg = 0
    with SRC.open("r", encoding="utf-8", errors="replace") as f:
        for line in f:
            try:
                rec = json.loads(line)
            except Exception:  # noqa: BLE001
                continue
            t = float(rec.get("time", 0))
            msg = str(rec.get("message", ""))
            raw = str(rec.get("raw_message", ""))
            if T0 <= t <= T1:
                window.append(rec)
                if not msg.strip():
                    empty_msg += 1
            if str(rec.get("library_uuid", "")) == BAD_LIB:
                badlib.append(rec)

    print(f"[+] window records: {len(window)} (empty message: {empty_msg})")
    print(f"[+] library {BAD_LIB} records: {len(badlib)}")
    print("\n=== all window records ===")
    for r in sorted(window, key=lambda x: x.get("time", 0)):
        ts = str(r.get("timestamp", ""))[11:23]
        pid = r.get("pid")
        proc = str(r.get("process", ""))[:60]
        subs = str(r.get("subsystem", ""))
        msg = str(r.get("message", ""))[:130].replace("\n", "\\n")
        raw = str(r.get("raw_message", ""))[:80].replace("\n", "\\n")
        print(f"{ts} pid={pid} [{subs}] proc={proc!r}")
        print(f"    msg={msg!r}")
        if raw and raw != msg:
            print(f"    raw={raw!r}")

    print("\n=== bad-lib sample (first 15) ===")
    for r in badlib[:15]:
        ts = str(r.get("timestamp", ""))[11:23]
        print(f"{ts} pid={r.get('pid')} msg={str(r.get('message'))[:120]!r}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
