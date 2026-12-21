"""Diff the two Albert runs and the two activation-ladder runs."""
import json
import pathlib

root = pathlib.Path(__file__).resolve().parents[1]


def load(name):
    return json.loads((root / "snapshots" / name).read_text(encoding="utf-8"))


a = load("albert-probe-20261207-111942.json")
b = load("albert-probe-20261207-112006.json")
print("albert run A stage1 CollectionBlob", a["stages"]["1_session_info"]["lengths"]["CollectionBlob"],
      "handshake", a["stages"]["2_drm_handshake"]["bytes"], "stage3 xml", a["stages"]["3_activation_info"].get("xml_bytes"))
print("albert run B stage1 CollectionBlob", b["stages"]["1_session_info"]["lengths"]["CollectionBlob"],
      "handshake", b["stages"]["2_drm_handshake"]["bytes"], "stage3 xml", b["stages"]["3_activation_info"].get("xml_bytes"))

ladder = sorted((root / "snapshots").glob("ma-ladder-*.json"))[-1]
c = load(ladder.name)
print("\nladder", ladder.name)
print("stage1", c["stage1_value_shape"])
print("handshake", c["handshake"])
print("stage3", c["stage3_shape"])
print("baseband", {k: c["baseband"][k] for k in
                   ("ActivationRequiresActivationTicket", "BasebandActivationTicketVersion",
                    "SIMStatus", "SupportsPostponement", "kCTPostponementInfoServiceProvisioningState")})
for cmd in ("HandleActivationInfoRequest", "HandleActivationInfoWithSessionRequest"):
    row = c.get(cmd, {})
    print(cmd, "->", row.get("innermost"), f"({row.get('ms')} ms)")
