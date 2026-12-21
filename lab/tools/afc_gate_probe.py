"""Probe the unactivated AFC content-write gate with every distinct write path.

The 27.2.1 device exposes two AFC servers while Unactivated:
    com.apple.afc                    root = /var/mobile/Media
    com.apple.crashreportcopymobile  root = CrashReporter directory

The known gate is __AFCActivationStateAllowsOperationOnPath (0xE800400A),
reported from AFCProcessFileRefWrite. This tool asks a narrower question:
does *every* write opcode go through that one check?

It never touches a file it did not create. Each test opens a fresh
connection, because a denied write kills the service connection.
"""
from __future__ import annotations

import argparse
import asyncio
import json
import pathlib
import struct
import sys
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

AFCMAGIC = b"CFA6LPAA"

OP = {
    "STATUS": 1,
    "DATA": 2,
    "READ_DIR": 3,
    "READ_FILE": 4,
    "WRITE_FILE": 5,
    "WRITE_PART": 6,
    "TRUNCATE": 7,
    "REMOVE_PATH": 8,
    "MAKE_DIR": 9,
    "GET_FILE_INFO": 0x0A,
    "GET_DEVINFO": 0x0B,
    "WRITE_FILE_ATOM": 0x0C,
    "FILE_OPEN": 0x0D,
    "FILE_OPEN_RES": 0x0E,
    "READ": 0x0F,
    "WRITE": 0x10,
    "FILE_SEEK": 0x11,
    "FILE_TELL": 0x12,
    "FILE_CLOSE": 0x14,
    "FILE_SET_SIZE": 0x15,
    "GET_CON_INFO": 0x16,
    "RENAME_PATH": 0x18,
    "FILE_LOCK": 0x1B,
    "MAKE_LINK": 0x1C,
    "SET_FILE_TIME": 0x1E,
    "FILE_WRITE_OFFSET": 0x28,
}

MODE = {"r": 1, "r+": 2, "w": 3, "w+": 4, "a": 5, "a+": 6}


def cstr(text: str) -> bytes:
    return text.encode("utf-8") + b"\x00"


class RawAfc:
    """Minimal AFC client over a lockdown service, no demux, one request at a time."""

    def __init__(self, service) -> None:
        self.service = service
        self.packet_num = 0

    async def op(self, opcode: int, payload: bytes = b"", this_length: int | None = None):
        header_len = 40
        entire = header_len + len(payload)
        this = this_length if this_length is not None else entire
        header = AFCMAGIC + struct.pack("<QQQQ", entire, this, self.packet_num, opcode)
        assert len(header) == header_len
        self.packet_num += 1
        await self.service.sendall(header + payload)
        return await self.read_packet()

    async def read_packet(self):
        head = await self.service.recvall(40)
        if len(head) < 40:
            raise EOFError(f"short AFC header: {head!r}")
        magic, entire, this, pkt, operation = struct.unpack("<8sQQQQ", head)
        if magic != AFCMAGIC:
            raise ValueError(f"bad AFC magic: {magic!r}")
        body_len = entire - 40
        body = await self.service.recvall(body_len) if body_len else b""
        if operation == OP["STATUS"]:
            status = struct.unpack("<Q", body)[0] if len(body) >= 8 else -1
            return {"op": "STATUS", "status": status, "data": b""}
        return {"op": operation, "status": 0, "data": body}


async def fresh(service_name: str, fn, timeout: float = 20.0):
    from pymobiledevice3.lockdown import create_using_usbmux

    ld = await create_using_usbmux()
    svc = None
    try:
        svc = await ld.start_lockdown_service(service_name)
        raw = RawAfc(svc)
        return await asyncio.wait_for(fn(raw), timeout=timeout)
    finally:
        for obj in (svc, ld):
            try:
                if obj is not None:
                    await obj.close()
            except Exception:
                pass


def result(name: str, ok: bool, detail) -> dict:
    out = {"test": name, "ok": ok, "detail": detail}
    print(("PASS " if ok else "FAIL ") + name + " :: " + str(detail))
    return out


async def probe_media(raw: RawAfc):
    out = []

    info = await raw.op(OP["GET_CON_INFO"])
    out.append(result("afc.get_connection_info", info["status"] == 0,
                      info["data"].split(b"\x00")[:8]))

    # Open one writable handle and drive every legacy write opcode at it.
    h = await raw.op(OP["FILE_OPEN"], struct.pack("<Q", MODE["w"]) + cstr("/Downloads/lab-gate-legacy.bin"))
    handle = struct.unpack("<Q", h["data"][:8])[0] if h["status"] == 0 and len(h["data"]) >= 8 else None
    out.append(result("open.w", h["status"] == 0, {"status": h["status"], "handle": handle}))
    if handle is not None:
        for label, opcode, payload, this_len in (
            ("WRITE_FILE handle+data", OP["WRITE_FILE"], struct.pack("<Q", handle) + b"LEGACY", 48),
            ("WRITE_FILE cstr+data", OP["WRITE_FILE"], cstr("/Downloads/lab-gate-legacy.bin") + b"LEGACY", None),
            ("WRITE_PART handle+data", OP["WRITE_PART"], struct.pack("<Q", handle) + b"PART", 48),
            ("WRITE_FILE_ATOM u64+cstr+data", OP["WRITE_FILE_ATOM"],
             struct.pack("<Q", 0) + cstr("/Downloads/lab-gate-atom.bin") + b"ATOM", None),
            ("WRITE_FILE_ATOM cstr+data", OP["WRITE_FILE_ATOM"],
             cstr("/Downloads/lab-gate-atom.bin") + b"ATOM", None),
        ):
            try:
                r = await raw.op(opcode, payload, this_len)
                out.append(result(label, r["status"] == 0, r["status"]))
            except Exception as e:  # noqa: BLE001
                out.append(result(label, False, f"{type(e).__name__}: {e}"))
        try:
            await raw.op(OP["FILE_CLOSE"], struct.pack("<Q", handle))
        except Exception:
            pass

    return out


async def probe_traversal(raw: RawAfc):
    """Can the Media AFC resolve paths above its root, and how far?"""
    out = []
    for label, path in (
        ("stat /Downloads/..", "/Downloads/.."),
        ("stat /Downloads/../..", "/Downloads/../.."),
        ("stat to /private/var/mobile", "/Downloads/../../../../private/var/mobile"),
        ("stat to /private/var", "/Downloads/../../../../../private/var"),
        ("stat to /", "/Downloads/../../../../../../.."),
    ):
        try:
            r = await raw.op(OP["GET_FILE_INFO"], cstr(path))
            out.append(result("trav:" + label, r["status"] == 0, {"status": r["status"], "n": len(r["data"])}))
        except Exception as e:  # noqa: BLE001
            out.append(result("trav:" + label, False, f"{type(e).__name__}: {e}"))
    # READ_DIR through the traversal.
    for label, path in (
        ("ls /Downloads/..", "/Downloads/.."),
        ("ls /private/var/mobile", "/Downloads/../../../../private/var/mobile"),
    ):
        try:
            r = await raw.op(OP["READ_DIR"], cstr(path))
            names = [x.decode("utf-8", "replace") for x in r["data"].split(b"\x00") if x]
            out.append(result("trav:" + label, r["status"] == 0,
                              {"status": r["status"], "n": len(names), "head": names[:10]}))
        except Exception as e:  # noqa: BLE001
            out.append(result("trav:" + label, False, f"{type(e).__name__}: {e}"))
    # Legacy READ_FILE at a path, no open handle.
    try:
        r = await raw.op(OP["READ_FILE"], cstr("/Downloads/downloads.28.sqlitedb"))
        out.append(result("legacy READ_FILE db", r["status"] == 0,
                          {"status": r["status"], "n": len(r["data"])}))
    except Exception as e:  # noqa: BLE001
        out.append(result("legacy READ_FILE db", False, f"{type(e).__name__}: {e}"))
    return out


async def probe_one(service_name: str, path_root: str) -> list[dict]:
    out: list[dict] = []
    p = path_root.rstrip("/")

    def target(name: str) -> str:
        return f"{p}/{name}" if p else f"/{name}"

    async def run_test(name, coro_factory):
        try:
            detail = await fresh(service_name, coro_factory)
            out.append(result(f"{service_name}:{name}", True, detail))
        except Exception as e:  # noqa: BLE001
            out.append(result(f"{service_name}:{name}", False, f"{type(e).__name__}: {e}"))

    async def op_info(raw):
        r = await raw.op(OP["GET_CON_INFO"])
        return {"status": r["status"], "kv": r["data"].split(b"\x00")[:8]}

    async def op_ls(raw):
        r = await raw.op(OP["READ_DIR"], cstr(p or "/"))
        names = [x.decode("utf-8", "replace") for x in r["data"].split(b"\x00") if x]
        return {"status": r["status"], "n": len(names), "head": names[:12]}

    async def op_create0(raw):
        r = await raw.op(OP["FILE_OPEN"], struct.pack("<Q", MODE["w"]) + cstr(target("lab-gate-zero.bin")))
        if r["status"] != 0:
            return {"open_status": r["status"]}
        h = struct.unpack("<Q", r["data"][:8])[0]
        c = await raw.op(OP["FILE_CLOSE"], struct.pack("<Q", h))
        return {"open_status": 0, "handle": h, "close_status": c["status"]}

    async def op_write_w(raw):
        r = await raw.op(OP["FILE_OPEN"], struct.pack("<Q", MODE["w"]) + cstr(target("lab-gate-w.bin")))
        if r["status"] != 0:
            return {"open_status": r["status"]}
        h = struct.unpack("<Q", r["data"][:8])[0]
        w = await raw.op(OP["WRITE"], struct.pack("<Q", h) + b"W", 48)
        try:
            await raw.op(OP["FILE_CLOSE"], struct.pack("<Q", h))
        except Exception:
            pass
        return {"open_status": 0, "write_status": w["status"]}

    async def op_write_rplus(raw):
        # Open without O_TRUNC, then write at offset 0.
        r = await raw.op(OP["FILE_OPEN"], struct.pack("<Q", MODE["r+"]) + cstr(target("lab-gate-zero.bin")))
        if r["status"] != 0:
            return {"open_status": r["status"]}
        h = struct.unpack("<Q", r["data"][:8])[0]
        w = await raw.op(OP["WRITE"], struct.pack("<Q", h) + b"RPLUS", 48)
        try:
            await raw.op(OP["FILE_CLOSE"], struct.pack("<Q", h))
        except Exception:
            pass
        return {"open_status": 0, "write_status": w["status"]}

    async def op_pwrite(raw):
        r = await raw.op(OP["FILE_OPEN"], struct.pack("<Q", MODE["r+"]) + cstr(target("lab-gate-zero.bin")))
        if r["status"] != 0:
            return {"open_status": r["status"]}
        h = struct.unpack("<Q", r["data"][:8])[0]
        w = await raw.op(OP["FILE_WRITE_OFFSET"],
                         struct.pack("<QQ", h, 0) + b"PWRITE", 56)
        try:
            await raw.op(OP["FILE_CLOSE"], struct.pack("<Q", h))
        except Exception:
            pass
        return {"open_status": 0, "pwrite_status": w["status"]}

    async def op_ftruncate(raw):
        r = await raw.op(OP["FILE_OPEN"], struct.pack("<Q", MODE["r+"]) + cstr(target("lab-gate-zero.bin")))
        if r["status"] != 0:
            return {"open_status": r["status"]}
        h = struct.unpack("<Q", r["data"][:8])[0]
        t = await raw.op(OP["FILE_SET_SIZE"], struct.pack("<QQ", h, 4))
        try:
            await raw.op(OP["FILE_CLOSE"], struct.pack("<Q", h))
        except Exception:
            pass
        return {"open_status": 0, "ftruncate_status": t["status"]}

    async def op_truncate(raw):
        r = await raw.op(OP["TRUNCATE"], struct.pack("<Q", 4) + cstr(target("lab-gate-zero.bin")))
        return {"truncate_status": r["status"]}

    async def op_symlink(raw):
        r = await raw.op(OP["MAKE_LINK"],
                         struct.pack("<Q", 2) + cstr("/private/var/mobile/Library/Preferences") +
                         cstr(target("lab-gate-link")))
        return {"symlink_status": r["status"]}

    async def op_hardlink(raw):
        r = await raw.op(OP["MAKE_LINK"],
                         struct.pack("<Q", 1) + cstr(target("lab-gate-zero.bin")) +
                         cstr(target("lab-gate-hard")))
        return {"hardlink_status": r["status"]}

    async def op_rename(raw):
        r = await raw.op(OP["RENAME_PATH"], cstr(target("lab-gate-zero.bin")) + cstr(target("lab-gate-renamed.bin")))
        return {"rename_status": r["status"]}

    async def op_mkdir(raw):
        r = await raw.op(OP["MAKE_DIR"], cstr(target("lab-gate-dir")))
        return {"mkdir_status": r["status"]}

    async def op_settime(raw):
        r = await raw.op(OP["SET_FILE_TIME"], struct.pack("<Q", 1700000000_000_000_000) + cstr(target("lab-gate-zero.bin")))
        return {"settime_status": r["status"]}

    async def op_traversal_open(raw):
        r = await raw.op(OP["FILE_OPEN"], struct.pack("<Q", MODE["w"]) +
                         cstr(f"{p}/../lab-gate-trav.bin"))
        if r["status"] != 0:
            return {"open_status": r["status"]}
        h = struct.unpack("<Q", r["data"][:8])[0]
        w = await raw.op(OP["WRITE"], struct.pack("<Q", h) + b"TRAV", 48)
        try:
            await raw.op(OP["FILE_CLOSE"], struct.pack("<Q", h))
        except Exception:
            pass
        return {"open_status": 0, "write_status": w["status"]}

    async def op_dotdot_stat(raw):
        r = await raw.op(OP["GET_FILE_INFO"], cstr(f"{p}/.."))
        return {"stat_status": r["status"], "n": len(r["data"])}

    tests = [
        ("get_connection_info", op_info),
        ("read_dir", op_ls),
        ("create_zero", op_create0),
        ("write_w", op_write_w),
        ("write_rplus", op_write_rplus),
        ("pwrite_offset", op_pwrite),
        ("ftruncate_handle", op_ftruncate),
        ("truncate_path", op_truncate),
        ("symlink_out", op_symlink),
        ("hardlink_own", op_hardlink),
        ("rename_own", op_rename),
        ("mkdir_own", op_mkdir),
        ("set_file_time_own", op_settime),
        ("traversal_write", op_traversal_open),
        ("dotdot_stat", op_dotdot_stat),
    ]
    for name, factory in tests:
        await run_test(name, factory)

    # Legacy/atom opcode family and root traversal, separate connections.
    extra = (("legacy_write_file", probe_media), ("root_traversal", probe_traversal))
    if service_name != "com.apple.afc":
        extra = extra[:0]
    for name, factory in extra:
        try:
            detail = await fresh(service_name, factory)
            out.extend(detail)
        except Exception as e:  # noqa: BLE001
            out.append(result(f"{service_name}:{name}", False, f"{type(e).__name__}: {e}"))

    return out


async def amain(args) -> int:
    C.ensure_dirs()
    rows: list[dict] = []
    for service_name, root in (
        ("com.apple.afc", "/Downloads"),
        ("com.apple.crashreportcopymobile", ""),
    ):
        try:
            rows.extend(await probe_one(service_name, root))
        except Exception as e:  # noqa: BLE001
            traceback.print_exc()
            rows.append(result(service_name, False, f"{type(e).__name__}: {e}"))

    out = C.SNAPSHOTS / f"afc-gate-{C.stamp()}.json"
    out.write_text(json.dumps(rows, indent=2, default=str), encoding="utf-8")
    print(f"\n[*] {sum(1 for r in rows if r['ok'])}/{len(rows)} passed; evidence: {out}")
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Raw AFC activation-gate probe")
    ap.add_argument("--timeout", type=float, default=20.0)
    args = ap.parse_args()
    return asyncio.run(amain(args))


if __name__ == "__main__":
    raise SystemExit(main())
