"""server_variants.py: measure Apple's deviceActivation response to request
variants that have never been POSTed from this device:

  V4 ctrl  fresh Tunnel1 envelope            -> deviceActivation   (baseline, expect buddyml)
  V1 fact  fresh FactoryActivation envelope   -> deviceActivation   (FMiPAccountExists=false)
  V2 factX factory inner ActivationInfoXML    -> deviceActivation   (ActivationInfoXML field)
  V3 leg   fresh FactoryActivation envelope   -> devicesActivation  (legacy URL)

Non-destructive: POSTs only. If any variant returns a real activation record
(text/xml), it is fed back to the device via HandleActivationInfoWithSession
(retry on nonce with a fresh session), then ActivationState is re-read.

Evidence: lab/snapshots/server-variants-<stamp>.json
Non-buddyml bodies: lab/pulled/sv-<variant>-<stamp>.bin
"""
from __future__ import annotations

import datetime as dt
import json
import pathlib
import plistlib
import sys

import requests

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))

import activation as act  # noqa: E402

ACT_URL = "https://albert.apple.com/deviceservices/deviceActivation"
ACT_LEGACY_URL = "https://albert.apple.com/deviceservices/devicesActivation"
UA = "iOS Device Activation (MobileActivation-592.103.2)"
HDRS = {"Accept": "application/xml", "User-Agent": UA, "Expect": "100-continue"}


def stamp() -> str:
    return dt.datetime.now().strftime("%Y%m%d-%H%M%S")


def summarize(resp: requests.Response) -> dict:
    body = resp.content
    ct = resp.headers.get("Content-Type", "")
    head = body[:64].decode("utf-8", "replace").replace("\n", " ")
    return {
        "status": resp.status_code,
        "content_type": ct,
        "bytes": len(body),
        "first_bytes": body[:16].hex(),
        "head_text": head,
        "is_buddyml": "buddyml" in ct or body[:5] == b"<xmlu",
        "is_record": ct.startswith("text/xml") or b"activation-record" in body[:2000],
    }


async def feed_record(content: bytes, headers: dict, report: dict) -> None:
    """Feed a server-activation-record back to the device; retry on nonce."""
    for attempt in range(3):
        ld = await act.connect()
        try:
            # fresh session sets a fresh activation nonce (rec_live2 proven)
            sess = await act.open_session(ld, post_activation=False)
            res = await act.send(ld, {
                "Command": "HandleActivationInfoWithSessionRequest",
                "Value": content,
                "ActivationResponseHeaders": {k: v for k, v in headers.items()},
            })
            report["handle"] = {"attempt": attempt, "session": sess is not None,
                                "result_keys": sorted(res)}
            if "Error" in res:
                report["handle"]["error"] = act.innermost(res)
                if "nonce" in str(res).lower():
                    continue
            return
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass


async def state(ld) -> str:
    res = await act.command(ld, "GetActivationStateRequest")
    return str(res.get("Value"))


async def main() -> int:
    report: dict = {"generated": dt.datetime.now().isoformat(timespec="seconds"),
                    "variants": {}}
    ld = await act.connect()
    report["state_before"] = await state(ld)

    def record(name: str, resp: requests.Response, save_body: bool = True) -> dict:
        info = summarize(resp)
        report["variants"][name] = info
        print(f"{name}: HTTP {info['status']} {info['bytes']} B "
              f"ct={info['content_type']} buddyml={info['is_buddyml']} record={info['is_record']}")
        print(f"    head: {info['head_text'][:70]}")
        if save_body and not info["is_buddyml"]:
            out = ROOT / "lab" / "pulled" / f"sv-{name}-{STAMP}.bin"
            out.write_bytes(resp.content)
            info["saved_body"] = str(out.relative_to(ROOT))
        return info

    # ---- V4 control: fresh Tunnel1 flow (no auto-POST; we capture response)
    try:
        sresp = await act.command(ld, "CreateTunnel1SessionInfoRequest")
        sval = sresp.get("Value")
        if not isinstance(sval, dict):
            raise RuntimeError(act.innermost(sresp))
        hs = requests.post("https://albert.apple.com/deviceservices/drmHandshake",
                           data=plistlib.dumps(sval),
                           headers={"Content-Type": "application/x-apple-plist", **HDRS},
                           timeout=30)
        if hs.status_code != 200 or not hs.content:
            raise RuntimeError(f"drmHandshake HTTP {hs.status_code}")
        iresp = await act.command(ld, "CreateTunnel1ActivationInfoRequest", hs.content)
        if "Error" in iresp:
            raise RuntimeError(act.innermost(iresp))
        ival = iresp["Value"]
        r = requests.post(ACT_URL, data={"activation-info": plistlib.dumps(ival)},
                          headers=HDRS, timeout=30)
        info = record("V4_ctrl_tunnel1", r)
        report["variants"]["V4_ctrl_tunnel1"]["drm_status"] = hs.status_code
        if info["is_record"]:
            await feed_record(r.content, dict(r.headers), report)
    except Exception as exc:  # noqa: BLE001
        report["variants"]["V4_ctrl_tunnel1"] = {"error": str(exc)}
        print("V4 failed:", exc)

    # ---- V1: factory envelope -> deviceActivation
    for name, url, formkey in (
        ("V1_fact_env", ACT_URL, "activation-info"),
        ("V2_fact_xml", ACT_URL, "ActivationInfoXML"),
        ("V3_fact_legacy", ACT_LEGACY_URL, "activation-info"),
    ):
        try:
            cres = await act.send(ld, {"Command": "CreateActivationInfoRequest",
                                       "Options": {"FactoryActivation": True}})
            if "Error" in cres:
                raise RuntimeError(act.innermost(cres))
            cval = cres["Value"]
            if formkey == "ActivationInfoXML":
                payload = {formkey: cval["ActivationInfoXML"]}
            else:
                payload = {formkey: plistlib.dumps(cval)}
            r = requests.post(url, data=payload, headers=HDRS, timeout=30)
            info = record(name, r)
            if info["is_record"]:
                await feed_record(r.content, dict(r.headers), report)
        except Exception as exc:  # noqa: BLE001
            report["variants"][name] = {"error": str(exc)}
            print(f"{name} failed:", exc)

    report["state_after"] = await state(ld)
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass

    out = ROOT / "lab" / "snapshots" / f"server-variants-{STAMP}.json"
    out.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print("state:", report["state_before"], "->", report["state_after"])
    print("evidence:", out)
    return 0


STAMP = stamp()

if __name__ == "__main__":
    raise SystemExit(act.run(main()))
