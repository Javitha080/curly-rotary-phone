"""Does the legacy AFC READ_FILE opcode bypass the activation read gate?

The 27.2.1 AFC layer denies content writes via
__AFCActivationStateAllowsOperationOnPath. Reads of protected .ips files fail
through AfcService.get_file_contents (FILE_OPEN + READ). This probes the legacy
READ_FILE opcode, the modern FILE_OPEN/READ pair, and directory listings on
both reachable AFC servers, recording exact statuses. Read-only.

Evidence:
    lab/snapshots/afc-read-gate-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402
from afc_gate_probe import MODE, OP, RawAfc, cstr, fresh  # noqa: E402

IPS = "/mobile_diagnostics_relay-2026-12-07-110552.ips"


def brief(resp: dict, head: int = 24) -> dict:
    return {
        "status": resp["status"],
        "bytes": len(resp["data"]),
        "head_hex": resp["data"][:head].hex(),
        "head_txt": resp["data"][:head].decode("utf-8", "replace"),
    }


async def read_file(raw: RawAfc, path: str) -> dict:
    return brief(await raw.op(OP["READ_FILE"], cstr(path)))


async def open_read(raw: RawAfc, path: str, n: int = 64) -> dict:
    r = await raw.op(OP["FILE_OPEN"], struct.pack("<Q", MODE["r"]) + cstr(path))
    if r["status"] != 0:
        return {"open_status": r["status"]}
    handle = struct.unpack("<Q", r["data"][:8])[0]
    try:
        d = await raw.op(OP["READ"], struct.pack("<QQ", handle, n))
        return {"open_status": 0, "handle": handle, "read": brief(d)}
    finally:
        try:
            await raw.op(OP["FILE_CLOSE"], struct.pack("<Q", handle))
        except Exception:  # noqa: BLE001
            pass


async def listdir(raw: RawAfc, path: str) -> dict:
    r = await raw.op(OP["READ_DIR"], cstr(path))
    names = [x.decode("utf-8", "replace") for x in r["data"].split(b"\x00") if x]
    return {"status": r["status"], "n": len(names), "names": names[:60]}


async def stat(raw: RawAfc, path: str) -> dict:
    r = await raw.op(OP["GET_FILE_INFO"], cstr(path))
    return {"status": r["status"], "bytes": len(r["data"])}


def wire(fn, *args, **kwargs):
    async def run(raw):
        return await fn(raw, *args, **kwargs)

    return run


async def amain() -> int:
    C.ensure_dirs()
    rows: list[dict] = []
    cases = [
        ("afc", "com.apple.afc", "/lab-gate-zero.bin"),
        ("afc", "com.apple.afc", "/downloads.28.sqlitedb"),
        ("crash", "com.apple.crashreportcopymobile", "/lab-gate-zero.bin"),
        ("crash", "com.apple.crashreportcopymobile", "/afc_probe_crash.bin"),
        ("crash", "com.apple.crashreportcopymobile", IPS),
        ("crash", "com.apple.crashreportcopymobile", "/../" + IPS.lstrip("/")),
    ]
    for label, service, path in cases:
        row = {"service": label, "path": path}
        for name, fn in (("stat", stat), ("read_file", read_file), ("open_read", open_read)):
            try:
                row[name] = await fresh(service, wire(fn, path))
            except Exception as exc:  # noqa: BLE001
                row[name] = f"{type(exc).__name__}: {exc}"
        rows.append(row)
        print(json.dumps(row, default=str))

    for label, service, path in (
        ("crash", "com.apple.crashreportcopymobile", "/"),
        ("crash", "com.apple.crashreportcopymobile", "/DiagnosticLogs"),
        ("crash", "com.apple.crashreportcopymobile", "/DiagnosticLogs/CrashReporter"),
    ):
        try:
            detail = await fresh(service, wire(listdir, path))
        except Exception as exc:  # noqa: BLE001
            detail = f"{type(exc).__name__}: {exc}"
        rows.append({"service": label, "dir": path, "listing": detail})
        print(f"DIR {path}: {json.dumps(detail, default=str)[:900]}")

    out = C.SNAPSHOTS / f"afc-read-gate-{C.stamp()}.json"
    out.write_text(json.dumps(rows, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
