"""Named-key probe of the buddy/setup preference domains, with a control.

`SetupDone` read back as `False` while a whole-domain dump of
`com.apple.purplebuddy` returned zero keys.  Two readings fit that: either the
key genuinely exists (enumeration is just sandboxed), or lockdownd returns
`False` for any unknown key in a domain it does not manage.

A deliberately fake key separates them:

  SetupDone        -> False      and   FakeKey999 -> MissingValueError
      => the key is real and currently FALSE.

Everything else here is read-only.

Evidence: lab/snapshots/buddy-keys-<stamp>.json
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import sys
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack

DOMAINS = [
    "com.apple.purplebuddy",
    "com.apple.springboard",
    "com.apple.Setup",
    "com.apple.mobile.buddy",
    "com.apple.mobileactivationd",
]

KEYS = [
    # the control -- must raise MissingValueError everywhere
    "FakeKey999NoSuchKey",
    # already observed
    "SetupDone",
    # plausible Setup / Buddy state
    "SetupFinishedAllSteps", "SetupWizardEnabled", "SetupCompleted",
    "BuddyComplete", "LastSetupStep", "SetupFinished", "IsSetupComplete",
    "SetupAssistantDone", "ForcedSetup", "SetupSkipSteps", "SetupSkipped",
    "SetupComplete", "SetupFinishedAllSteps", "DidCompleteSetup",
    "SetupWasCompleted", "BuddyDone", "ProximitySetupEnabled",
    "SetupExperience", "OnboardingComplete", "OnboardingDone",
    # plausible SpringBoard state
    "IconState", "LockState", "UnlockState", "HasHomeScreen",
    "SBDeviceSetupDone", "SpringBoardDidFinishLaunching",
    "LockScreenEnabled", "PasscodeSet", "PlaceholderIconState",
    "AllowedStorefront", "SuppressActivationAlert", "ActivationAlertShown",
    # activation-adjacent
    "ActivationState", "BrickState", "IsActivated", "DeviceBrickState",
    "ActivationInfo", "MobileActivation", "LastActivationDate",
]


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    out: dict = {}
    try:
        for dom in DOMAINS:
            got: dict[str, str] = {}
            out[dom] = got
            print(f"\n== {dom} ==", flush=True)
            for k in KEYS:
                try:
                    v = await ld.get_value(key=k, domain=dom)
                    got[k] = repr(v)
                    print(f"   REAL  {k:<34} = {str(v)[:80]}", flush=True)
                except Exception as exc:  # noqa: BLE001
                    got[k] = f"<{type(exc).__name__}>"
            real = [k for k, v in got.items() if not v.startswith("<")]
            print(f"   -> {len(real)} real keys: {real}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"buddy-keys-{C.stamp()}.json"
        p.write_text(json.dumps(out, indent=2, default=str, sort_keys=True),
                     encoding="utf-8")
        print("\nsaved", p)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(amain()))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
