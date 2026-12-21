"""opt_matrix_search.py: search ma-options snapshots for specific option keys'
live results (EnforceValidActivationRecord, SkipUCRTValidation, UseCommittedUIK,
UseQACertificates) - print matching case entries."""
import json
import pathlib
import sys

SNAP = pathlib.Path(__file__).resolve().parent.parent / "snapshots"
KEYS = ("EnforceValid", "SkipUCRT", "UseCommittedUIK", "UseQA",
        "EnforceValidActivationRecord")

for f in sorted(SNAP.glob("ma-options-*.json")):
    try:
        doc = json.loads(f.read_text(encoding="utf-8"))
    except Exception as e:  # noqa: BLE001
        print(f"{f.name}: <{e}>")
        continue
    print(f"\n=== {f.name} ===")
    text = json.dumps(doc)
    if not any(k in text for k in KEYS):
        print("  (no target keys present)")
        continue
    # find case entries containing the keys
    def walk(node, path=""):
        if isinstance(node, dict):
            s = json.dumps(node)
            if any(k in s for k in KEYS) and len(s) < 4000:
                # only print leaf-ish case dicts
                if any(k in node for k in ("label", "case", "option", "key", "name", "result", "inner", "error")):
                    print(f"  {path}: {s[:600]}")
                    return
            for k, v in node.items():
                walk(v, f"{path}.{k}")
        elif isinstance(node, list):
            for i, v in enumerate(node):
                walk(v, f"{path}[{i}]")
    walk(doc)
