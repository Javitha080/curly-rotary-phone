"""route_c_probe.py - live exercise of all recognized mobileactivationd
plist commands with a syslog channel open, watching for any path that
reaches _dealwith_activation / route C, and any state change.

Sequential (no concurrency), state re-read after every command.
Read-only: no records planted, no AFC writes, no payload pushes.
DeactivateRequest is issued on an Unactivated device (no-op by contract).

Evidence: lab/logs/route-c-probe-<stamp>.jsonl + syslog + summary json.
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

import bypass_driver as bd  # noqa: E402

STAMP = time.strftime("%Y%m%d-%H%M%S")
EV = bd.Evidence(C.ROOT / "lab" / "logs" / f"route-c-probe-{STAMP}.jsonl")
SYSLOG_PATH = C.ROOT / "lab" / "logs" / f"route-c-probe-syslog-{STAMP}.jsonl"

# interesting substrings in mobileactivationd logs -> route evidence
ROUTE_MARKERS = (
    "dealwith", "activation record", "hactivation", "host connection",
    "unbrick", "migration", "brick", "expired", "salvage", "reactivat",
    "factory certificate", "production certificate", "account token",
    "enforce", "skip activation",
)


def ring() -> list[str]:
    return bd.ring_snapshot(20)


def route_hits(lines: list[str]) -> list[str]:
    out = []
    for ln in lines:
        low = ln.lower()
        if any(m in low for m in ROUTE_MARKERS):
            out.append(ln)
    return out


async def cmd(ld, name: str, value=None) -> dict:
    try:
        return await asyncio.wait_for(act.command(ld, name, value), timeout=20)
    except Exception as exc:  # noqa: BLE001
        return {"Error": f"<{type(exc).__name__}: {exc}>"}


async def amain(timeout: float) -> int:
    syslog_task = asyncio.create_task(bd.syslog_worker(EV, SYSLOG_PATH))
    await asyncio.sleep(2.0)

    ld = await act.connect()
    base = await bd.snapshot(ld)
    EV.write("oracle", "baseline", state=base)

    sequence = [
        ("GetActivationStateRequest", None),
        ("CreateTunnel1SessionInfoRequest", None),
        ("CreateTunnel1ActivationInfoRequest", None),
        ("CreateActivationInfoRequest", None),
        ("CreateActivationInfoRequest", {"FactoryActivation": 1}),
        ("DeactivateRequest", None),
        ("HandleActivationInfoRequest", {}),
        ("HandleActivationInfoWithSessionRequest", {}),
        ("GetActivationStateRequest", None),
    ]

    final = dict(base)
    try:
        for name, value in sequence:
            if bd.STOP.is_set():
                break
            before_ring = len(bd.RING)
            res = await cmd(ld, name, value)
            await asyncio.sleep(1.2)  # let syslog lines land
            new_lines = list(bd.RING)[before_ring:]
            hits = route_hits(new_lines)
            inner = act.innermost(res)
            EV.write("cmd", name,
                     value_keys=(sorted(value) if isinstance(value, dict) else value),
                     result=inner[:220],
                     error_head=str(res.get("Error", ""))[:200],
                     route_log_hits=hits[:8],
                     syslog_tail=new_lines[-6:])
            cur = await bd.snapshot(ld)
            diff = bd.state_diff(base, cur)
            if diff:
                EV.write("oracle", "STATE-CHANGE", diff=diff, state=cur)
                final = cur
                bd.STOP.set()
                break
            final = cur
    except Exception:  # noqa: BLE001
        EV.write("probe", "crash", result=repr(sys.exc_info()[1]),
                 traceback=__import__("traceback").format_exc()[-1500:])
    finally:
        try:
            final = await bd.snapshot(ld)
        except Exception as exc:  # noqa: BLE001
            final = {"error": str(exc)}
        diff = bd.state_diff(base, final)
        EV.write("oracle", "final", state=final, diff=diff,
                 verdict="STATE-CHANGE" if diff else "no-state-change")
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        bd.STOP.set()
        try:
            await syslog_task
        except Exception:  # noqa: BLE001
            pass

    # aggregate: which route markers ever appeared?
    all_hits: list[str] = []
    if SYSLOG_PATH.exists():
        for line in SYSLOG_PATH.read_text(encoding="utf-8").splitlines():
            try:
                rec = json.loads(line)
            except Exception:  # noqa: BLE001
                continue
            msg = str(rec.get("message", ""))
            low = msg.lower()
            if any(m in low for m in ROUTE_MARKERS):
                all_hits.append(f"{rec.get('image')}: {msg[:240]}")

    summary = {"stamp": STAMP, "baseline": base, "final": final, "diff": diff,
               "route_marker_lines": all_hits[:60],
               "route_marker_count": len(all_hits),
               "rows": len(EV.rows), "log": EV.path.name}
    (C.ROOT / "lab" / "logs" / f"route-c-probe-{STAMP}.summary.json").write_text(
        json.dumps(summary, indent=2, default=str), encoding="utf-8")
    print(json.dumps({k: v for k, v in summary.items() if k != "route_marker_lines"},
                     indent=2, default=str))
    for ln in summary["route_marker_lines"][:30]:
        print("  |", ln)
    return 0 if not diff else 2


def main() -> int:
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--timeout", type=float, default=300.0)
    args = ap.parse_args()
    return asyncio.run(amain(args.timeout))


if __name__ == "__main__":
    raise SystemExit(main())
