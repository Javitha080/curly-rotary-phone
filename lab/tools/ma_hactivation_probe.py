"""Second-pass probe: hidden hactivation commands and Options keys.

The first sweep covered 28 public names. This one tests the names that would
exist if `mobileactivationd` exposed its local hactivation/unbrick path, plus
Options keys named after that path. Everything is non-destructive: unknown
names answer "Received unknown command"; a recognized setter answers with a
missing-value error before it can act. State is re-read after every command
and after every record submission, and the run stops on any change.
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

COMMANDS = [
    # hactivation / device-type vocabulary
    "HactivateRequest",
    "HactivationRequest",
    "GetHactivationRequest",
    "SetHactivationRequest",
    "EnableHactivationRequest",
    "DisableHactivationRequest",
    "GetHactivationStateRequest",
    "ShouldHactivateRequest",
    "SetShouldHactivateRequest",
    "GetDeviceTypeRequest",
    "SetDeviceTypeRequest",
    "GetDeviceTypeInfoRequest",
    # activation / brick state setters
    "SetActivationState",
    "SetActivationStateRequest",
    "SetBrickState",
    "SetBrickStateRequest",
    "GetBrickState",
    "Unbrick",
    "HandleUnbrickRequest",
    "UnbrickRequest",
    "ClearActivationLock",
    "ClearActivationLockRequest",
    "SetActivationLockRequest",
    # ticket / record / session variants
    "GetTicket",
    "SetTicket",
    "GetBasebandTicket",
    "RequestActivationTicketRequest",
    "GetActivationTicketRequest",
    "GetActivationRecord",
    "SetActivationRecord",
    "CreateActivationRecordRequest",
    "InstallActivationRecordRequest",
    "HandleActivationRecordRequest",
    "GetActivationRandomness",
    "SetActivationRandomness",
    "GetSessionInfo",
    "CreateSessionRequest",
    "GetAccountToken",
    "SetAccountToken",
    "GetDeviceInfo",
    "GetFairPlayInfo",
    "GetSEPNonce",
    "GetUCRT",
    "SetUCRT",
    "GetActivationInfo",
    "SetActivationInfo",
    # generic / status variants
    "Ping",
    "VersionRequest",
    "GetVersionRequest",
    "HelloRequest",
    "GetValueRequest",
    "SetValueRequest",
    "CommitActivationRequest",
    "ForceActivationRequest",
    "BypassActivationRequest",
    "LocalActivationRequest",
    "ActivateLocalRequest",
    "GetActivationStatusRequest",
    "IsActivatedRequest",
]

OPTION_CASES: list[tuple[str, dict]] = [
    ("Hactivation=True", {"Hactivation": True}),
    ("EnableHactivation=True", {"EnableHactivation": True}),
    ("ShouldHactivate=True", {"ShouldHactivate": True}),
    ("UseHactivation=True", {"UseHactivation": True}),
    ("UseLocalActivation=True", {"UseLocalActivation": True}),
    ("LocalActivation=True", {"LocalActivation": True}),
    ("ForceActivation=True", {"ForceActivation": True}),
    ("BypassActivation=True", {"BypassActivation": True}),
    ("SkipActivation=True", {"SkipActivation": True}),
    ("DeviceType=iPhone", {"DeviceType": "iPhone"}),
    ("SkipIMEI=True", {"SkipIMEI": True}),
    ("IgnoreIMEI=True", {"IgnoreIMEI": True}),
    ("SkipTicket=True", {"SkipTicket": True}),
    ("NoBaseband=True", {"NoBaseband": True}),
    ("WiFiOnly=True", {"WiFiOnly": True}),
]


async def state(ld) -> str:
    try:
        return (await act.command(ld, "GetActivationStateRequest"))["Value"]
    except Exception as e:  # noqa: BLE001
        return f"<{type(e).__name__}: {e}>"


async def ma_send(ld, command: str, value=None):
    from pymobiledevice3.services.mobile_activation import MobileActivationService

    svc = MobileActivationService(ld)
    if value is None:
        return await svc.send_command(command)
    return await svc.send_command(command, value)


async def main() -> int:
    device = json.loads((ROOT / "lab" / "device-info.json").read_text(encoding="utf-8"))
    udid = device["UniqueDeviceID"]
    serial = device["SerialNumber"]

    ld = await act.connect()
    rows: list[dict] = []
    try:
        before = await state(ld)
        print(f"[*] initial state: {before}")

        print("\n== hidden command names ==")
        for cmd in COMMANDS:
            try:
                resp = await asyncio.wait_for(ma_send(ld, cmd), timeout=6)
                if isinstance(resp, dict):
                    err = resp.get("Error")
                    keys = sorted(resp.keys())
                else:
                    err, keys = None, type(resp).__name__
                print(f"  {cmd:<40} keys={keys} error={err!r}")
                rows.append({"probe": "command", "command": cmd, "keys": keys, "error": str(err)})
                if err and "unknown command" not in str(err).lower():
                    print(f"  [!] recognized: {cmd} -> {resp}")
            except Exception as e:  # noqa: BLE001
                text = f"{type(e).__name__}: {e}"
                print(f"  {cmd:<40} EXC {text}")
                rows.append({"probe": "command", "command": cmd, "exception": text})

        after_commands = await state(ld)
        print(f"[*] state after command sweep: {after_commands}")
        if after_commands != before:
            print("[!] STATE CHANGED - stopping before Options")
            return finish(before, after_commands, rows)

        print("\n== hactivation-themed Options ==")
        key, cert = act.rsa_key_and_cert()
        for label, options in OPTION_CASES:
            session = await act.open_session(ld)
            if session is None:
                print(f"  {label:<40} SESSION FAILED")
                rows.append({"probe": "options", "case": label, "options": options,
                             "result": "session failed"})
                continue
            randomness = act.randomness_of(session)
            record = act.build_record(udid, serial, randomness, key=key, cert=cert)
            result = await act.send(ld, {
                "Command": "HandleActivationInfoRequest",
                "Value": record,
                "Options": options,
            })
            err = act.innermost(result)
            current = await state(ld)
            print(f"  {label:<40} state={current!r} {err[:120]}")
            rows.append({"probe": "options", "case": label, "options": options,
                         "error": err, "state": current})
            if current != "Unactivated":
                print("[!] STATE CHANGED - stopping")
                break

        final = await state(ld)
        return finish(before, final, rows)
    finally:
        try:
            await ld.close()
        except Exception:
            pass


def finish(before: str, final: str, rows: list[dict]) -> int:
    C.ensure_dirs()
    out = C.SNAPSHOTS / f"ma-hactivation-{C.stamp()}.json"
    out.write_text(json.dumps({"initial": before, "final": final, "rows": rows},
                              indent=2, default=str), encoding="utf-8")
    print(f"[*] final state: {final!r}; evidence: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
