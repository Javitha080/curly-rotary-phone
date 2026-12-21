"""AFC console with explicit per-operation results and timeouts.

Examples:
    python lab/tools/afc_tool.py ls /
    python lab/tools/afc_tool.py ls /Downloads
    python lab/tools/afc_tool.py stat /Downloads/downloads.28.sqlitedb
    python lab/tools/afc_tool.py read /Books/MetadataStore
    python lab/tools/afc_tool.py write /Downloads/probe.bin "hello"
    python lab/tools/afc_tool.py push local.bin /Downloads/local.bin
    python lab/tools/afc_tool.py rm /Downloads/probe.bin

AFC on 27.2.1 creates files but content writes are terminated by the device;
read of the downloads DB returns an AFC error. The tool reports exactly what
happened and exits non-zero on failure.
"""
from __future__ import annotations

import argparse
import asyncio
import inspect
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402


async def _maybe(value):
    return await value if inspect.isawaitable(value) else value


async def _with_afc(fn, timeout: float):
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.afc import AfcService

    ld = await create_using_usbmux()
    afc = AfcService(ld)
    if hasattr(afc, "connect"):
        await _maybe(afc.connect())
    try:
        return await asyncio.wait_for(fn(afc), timeout=timeout)
    finally:
        try:
            await _maybe(afc.aclose())
        except Exception:
            pass
        try:
            await _maybe(ld.close())
        except Exception:
            pass


def _print_stat(path: str, st: dict) -> None:
    keys = ("st_size", "st_blocks", "st_mtime", "st_birthtime", "st_mode", "st_ifmt")
    shown = ", ".join(f"{k}={st.get(k)}" for k in keys if k in st)
    print(f"  {path}: {shown or st}")
    if st.get("st_ifmt") == "S_IFLNK" and st.get("st_link_target"):
        print(f"    -> {st['st_link_target']}")


async def run(args) -> int:
    timeout = args.timeout

    if args.op == "ls":
        async def op(afc):
            names = await _maybe(afc.listdir(args.path))
            rows = []
            for name in names:
                p = args.path.rstrip("/") + "/" + str(name)
                try:
                    st = await _maybe(afc.stat(p))
                except Exception:
                    st = {}
                rows.append((str(name), st))
            return rows

        try:
            rows = await _with_afc(op, timeout)
        except Exception as exc:  # noqa: BLE001
            print(f"ERR ls {args.path}: {type(exc).__name__}: {exc}")
            return 1
        print(f"{args.path} ({len(rows)} entries)")
        for name, st in sorted(rows, key=lambda r: r[0].lower()):
            size = st.get("st_size", "?")
            kind = {"S_IFDIR": "dir", "S_IFREG": "file", "S_IFLNK": "link"}.get(st.get("st_ifmt"), "")
            print(f"  {name:<40} {str(size):>12}  {kind}")
        return 0

    if args.op == "stat":
        async def op(afc):
            return await _maybe(afc.stat(args.path))

        try:
            st = await _with_afc(op, timeout)
        except Exception as exc:  # noqa: BLE001
            print(f"ERR stat {args.path}: {type(exc).__name__}: {exc}")
            return 1
        _print_stat(args.path, st)
        return 0

    if args.op == "read":
        async def op(afc):
            return await _maybe(afc.get_file_contents(args.path))

        try:
            data = await _with_afc(op, timeout)
        except Exception as exc:  # noqa: BLE001
            print(f"ERR read {args.path}: {type(exc).__name__}: {exc}")
            return 1
        C.ensure_dirs()
        name = args.path.rstrip("/").rsplit("/", 1)[-1] or "afc-read.bin"
        out = C.PULLED / f"{C.stamp()}-{name}"
        out.write_bytes(data)
        print(f"OK read {args.path}: {len(data)} B sha256={C.sha256(data)}")
        print(f"   saved {out}")
        return 0

    if args.op == "write":
        data = args.text.encode("utf-8")

        async def op(afc):
            await _maybe(afc.set_file_contents(args.path, data))
            return await _maybe(afc.stat(args.path))

        try:
            st = await _with_afc(op, timeout)
        except Exception as exc:  # noqa: BLE001
            print(f"ERR write {args.path}: {type(exc).__name__}: {exc}")
            return 1
        print(f"OK write {args.path}: requested={len(data)}B device_size={st.get('st_size')}")
        return 0

    if args.op == "push":
        local = pathlib.Path(args.local)
        if not local.exists():
            print(f"ERR push: local file not found: {local}")
            return 1

        async def op(afc):
            await _maybe(afc.push(str(local), args.path, progress_bar=False))
            return await _maybe(afc.stat(args.path))

        try:
            st = await _with_afc(op, timeout)
        except Exception as exc:  # noqa: BLE001
            print(f"ERR push {local} -> {args.path}: {type(exc).__name__}: {exc}")
            return 1
        print(f"OK push {local} ({local.stat().st_size}B) -> {args.path}: device_size={st.get('st_size')}")
        return 0

    if args.op == "rm":
        async def op(afc):
            return await _maybe(afc.rm(args.path))

        try:
            await _with_afc(op, timeout)
        except Exception as exc:  # noqa: BLE001
            print(f"ERR rm {args.path}: {type(exc).__name__}: {exc}")
            return 1
        print(f"OK rm {args.path}")
        return 0

    if args.op == "mkdir":
        async def op(afc):
            return await _maybe(afc.makedirs(args.path))

        try:
            await _with_afc(op, timeout)
        except Exception as exc:  # noqa: BLE001
            print(f"ERR mkdir {args.path}: {type(exc).__name__}: {exc}")
            return 1
        print(f"OK mkdir {args.path}")
        return 0

    if args.op == "rename":
        async def op(afc):
            return await _maybe(afc.rename(args.path, args.dest))

        try:
            await _with_afc(op, timeout)
        except Exception as exc:  # noqa: BLE001
            print(f"ERR rename {args.path} -> {args.dest}: {type(exc).__name__}: {exc}")
            return 1
        print(f"OK rename {args.path} -> {args.dest}")
        return 0

    print(f"unknown op {args.op}")
    return 2


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="AFC console (pymobiledevice3)")
    sub = ap.add_subparsers(dest="op", required=True)

    p = sub.add_parser("ls")
    p.add_argument("path", nargs="?", default="/")

    p = sub.add_parser("stat")
    p.add_argument("path")

    p = sub.add_parser("read")
    p.add_argument("path")

    p = sub.add_parser("write")
    p.add_argument("path")
    p.add_argument("text")

    p = sub.add_parser("push")
    p.add_argument("local")
    p.add_argument("path")

    p = sub.add_parser("rm")
    p.add_argument("path")

    p = sub.add_parser("mkdir")
    p.add_argument("path")

    p = sub.add_parser("rename")
    p.add_argument("path")
    p.add_argument("dest")

    for sp in sub.choices.values():
        sp.add_argument("--timeout", type=float, default=20.0)

    args = ap.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    raise SystemExit(main())
