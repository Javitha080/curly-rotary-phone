"""Shared paths and helpers for the lab tools."""
from __future__ import annotations

import datetime as _dt
import hashlib
import ipaddress
import json
import pathlib
import socket
import sys

LAB = pathlib.Path(__file__).resolve().parents[1]
ROOT = LAB.parent
TOOLS = LAB / "tools"
PAYLOADS = LAB / "payloads"
LOGS = LAB / "logs"
CAPTURES = LAB / "captures"
SNAPSHOTS = LAB / "snapshots"
PULLED = LAB / "pulled"


def ensure_dirs() -> None:
    for d in (PAYLOADS, LOGS, CAPTURES, SNAPSHOTS, PULLED):
        d.mkdir(parents=True, exist_ok=True)


def stamp() -> str:
    return _dt.datetime.now().strftime("%Y%m%d-%H%M%S")


def now_iso() -> str:
    return _dt.datetime.now().astimezone().isoformat(timespec="milliseconds")


def log_file(prefix: str, suffix: str = "log") -> pathlib.Path:
    ensure_dirs()
    return LOGS / f"{prefix}-{stamp()}.{suffix}"


def append_jsonl(handle, obj) -> None:
    handle.write(json.dumps(obj, default=str, ensure_ascii=False) + "\n")
    handle.flush()


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def local_ipv4() -> str:
    try:
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        try:
            s.connect(("8.8.8.8", 80))
            return s.getsockname()[0]
        finally:
            s.close()
    except OSError:
        return socket.gethostbyname(socket.gethostname())


def default_cidr() -> str:
    return str(ipaddress.ip_network(f"{local_ipv4()}/24", strict=False))


def fmt_bytes(n: int | None) -> str:
    if n is None:
        return "?"
    if n < 1024:
        return f"{n} B"
    if n < 1024 * 1024:
        return f"{n / 1024:.1f} KB"
    return f"{n / (1024 * 1024):.1f} MB"


def setup_console() -> None:
    for stream in (sys.stdout, sys.stderr):
        try:
            stream.reconfigure(encoding="utf-8", errors="replace")
        except (AttributeError, ValueError):
            pass


async def run_trigger(command: str, delay: float, label: str = "trigger", timeout: float = 300.0) -> None:
    """Run a shell command after `delay` seconds, from inside a capture task."""
    import asyncio
    import subprocess

    await asyncio.sleep(delay)
    print(f"[*] {label}: {command}", flush=True)
    try:
        r = await asyncio.to_thread(
            subprocess.run,
            command,
            shell=True,
            capture_output=True,
            text=True,
            timeout=timeout,
        )
        out = (r.stdout or "").strip()
        err = (r.stderr or "").strip()
        print(f"[*] {label} exit={r.returncode}", flush=True)
        if out:
            print(out, flush=True)
        if err:
            print(err, flush=True)
    except asyncio.TimeoutError:
        print(f"[!] {label} timed out after {timeout}s", flush=True)
    except Exception as exc:  # noqa: BLE001
        print(f"[!] {label} failed: {type(exc).__name__}: {exc}", flush=True)
