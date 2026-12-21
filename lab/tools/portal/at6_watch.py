#!/usr/bin/env python3
"""AT6 overnight watcher.

Tails the newest lab/logs/portal-*.jsonl, mirrors new events into
at6-watch.log, and maintains at6-verdict.txt describing the state of the
CVE-2026-132515 crash chain:

    portal.html stage=crash-slot -> GET /crash/132515 -> stage=load
        -> stage=pre (depth-N) -> [stage=post | silence]

Verdicts written to at6-verdict.txt:
    IDLE             no phone activity yet
    PHONE-ACTIVE     phone requested something, no crash chain
    ARMED            portal.html injected the crash iframe
    DELIVERED        crash page fetched but no stage=load (JS blocked?)
    PARTIAL          pre/post pairs present but order unexpected
    SURVIVED         both depths survived -> raise DEPTHS in crash-132515.html
    AT6-CANDIDATE    stage=pre, no post, phone silent for the quiet window ->
                     WebContent likely died on the trigger.  Confirm with a
                     syslog WebContent/SIGSEGV line and operator observation.

Runs forever; safe to kill at any time.  Never writes outside lab/logs.
"""
from __future__ import annotations

import argparse
import json
import time
from pathlib import Path

LAB_LOGS = Path(__file__).resolve().parents[2] / "logs"
PHONE = "192.168.8.108"
QUIET_S = 20.0
POLL_S = 2.0


def newest_jsonl() -> Path | None:
    files = sorted(
        (p for p in LAB_LOGS.glob("portal-*.jsonl")),
        key=lambda p: p.stat().st_mtime,
    )
    return files[-1] if files else None


def verdict_of(s: dict) -> str:
    if s["pres"] and s["posts"]:
        if any("16000" in p for p in s["posts"]):
            return ("SURVIVED - both depths survived; raise DEPTHS "
                    "(and/or widen the font-cascade pattern) in "
                    "pages/crash-132515.html, then re-run")
        return (f"PARTIAL - pre={s['pres']} post={s['posts']}; inspect "
                "at6-watch.log for the full chain")
    if s["pres"] and not s["posts"] and s["chain_done"]:
        return ("AT6-CANDIDATE - stage=pre with no post and no further phone "
                f"traffic for {QUIET_S:.0f}s; WebContent likely crashed on "
                "the trigger.  Confirm: syslog WebContent/SIGEXC + operator "
                "saw the sheet die/reload")
    if s["crash_get"] and not s["load"]:
        return ("DELIVERED - /crash/132515 fetched but no stage=load; "
                "page JS may have been blocked or the process died first")
    if s["crash_slot"]:
        return "ARMED - portal.html injected the crash iframe; waiting for the crash page"
    if s["phone_lines"]:
        return (f"PHONE-ACTIVE - {s['phone_lines']} request(s) from the phone "
                f"(last {s['last_phone_ts']}), no crash chain yet")
    return "IDLE - waiting for phone activity"


def main() -> None:
    global PHONE
    ap = argparse.ArgumentParser(description="AT6 chain watcher")
    ap.add_argument("--phone", default=PHONE,
                    help="phone IP whose requests advance the chain "
                         "(default %(default)s; must match the live lease)")
    args = ap.parse_args()
    PHONE = args.phone

    watch = LAB_LOGS / "at6-watch.log"
    verdict = LAB_LOGS / "at6-verdict.txt"
    src: Path | None = None
    off = 0
    buf = b""  # incomplete tail of a straddled JSONL record
    s = {
        "crash_slot": False,
        "crash_get": False,
        "load": False,
        "pres": [],
        "posts": [],
        "phone_lines": 0,
        "last_phone_ts": None,
        "last_pre_wall": None,
        "chain_done": False,
    }

    def flush(v: str | None = None) -> None:
        text = (
            f"updated: {time.strftime('%Y-%m-%d %H:%M:%S')}\n"
            f"source:  {src.name if src else '(none)'}\n"
            f"verdict: {v or verdict_of(s)}\n"
            f"state:   crash-slot={s['crash_slot']} crash-get={s['crash_get']} "
            f"load={s['load']} pre={s['pres']} post={s['posts']}\n"
            f"phone:   lines={s['phone_lines']} last={s['last_phone_ts']}\n"
        )
        verdict.write_text(text, encoding="utf-8")

    flush()

    while True:
        try:
            cur = newest_jsonl()
            if cur is None:
                time.sleep(POLL_S)
                continue
            if cur != src:  # stack restarted with a new stamp
                src, off, buf = cur, 0, b""
            size = src.stat().st_size
            if size < off:
                off, buf = 0, b""
            if size > off:
                with src.open("rb") as f:
                    f.seek(off)
                    chunk = f.read(size - off)
                off = size
                # a record straddling the poll boundary would otherwise be
                # dropped as two unparseable fragments — keep the tail and
                # parse only complete lines
                parts = (buf + chunk).split(b"\n")
                buf = parts.pop()
                dirty = False
                for raw in parts:
                    raw = raw.strip()
                    if not raw:
                        continue
                    try:
                        ev = json.loads(raw)
                    except Exception:
                        continue
                    with watch.open("a", encoding="utf-8") as w:
                        w.write(json.dumps(ev) + "\n")
                    path = ev.get("path") or ""
                    stage = ev.get("stage") or ""
                    note = ev.get("note") or ""
                    # Only the phone's own requests advance the chain —
                    # localhost verification fetches must not pollute it.
                    is_phone = ev.get("src") == PHONE
                    if is_phone:
                        s["phone_lines"] += 1
                        s["last_phone_ts"] = ev.get("ts")
                    if is_phone and path.startswith("/crash/"):
                        s["crash_get"] = True
                    if is_phone and stage == "crash-slot":
                        s["crash_slot"] = True
                    if is_phone and stage == "load" and (ev.get("cve") or "") == "CVE-2026-132515":
                        s["load"] = True
                    if is_phone and stage == "pre":
                        s["pres"].append(note or "?")
                        s["last_pre_wall"] = time.time()
                        s["chain_done"] = False
                    if is_phone and stage == "post":
                        s["posts"].append(note or "?")
                    dirty = True
                if dirty:
                    flush()
            # quiet window: a pre-beacon with no post and a silent phone
            if (s["last_pre_wall"] and not s["posts"]
                    and not s["chain_done"]
                    and time.time() - s["last_pre_wall"] >= QUIET_S):
                s["chain_done"] = True
                flush()
        except Exception as e:  # never die; log and keep polling
            with watch.open("a", encoding="utf-8") as w:
                w.write(json.dumps({"watcher-error": repr(e)}) + "\n")
        time.sleep(POLL_S)


if __name__ == "__main__":
    main()
