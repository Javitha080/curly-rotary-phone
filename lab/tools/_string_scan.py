"""Find validation-related strings in the extracted ramdisk binaries."""
import pathlib
import sys

root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else r"lab/pulled/ramdisk")
needles = [
    b"Failed to verify account token signature",
    b"Invalid IMEI/MEID",
    b"Failed to validate activation record with factory certificates",
    b"load_and_validate_activation_record",
    b"verify_activation_record",
    b"AccountTokenSignature",
    b"AccountTokenCertificate",
    b"InternationalMobileEquipmentIdentity",
]
found: dict[bytes, list[tuple[str, int]]] = {n: [] for n in needles}
for path in root.rglob("*"):
    if not path.is_file():
        continue
    try:
        data = path.read_bytes()
    except OSError:
        continue
    for n in needles:
        start = 0
        hits = 0
        while hits < 4:
            i = data.find(n, start)
            if i < 0:
                break
            found[n].append((str(path.relative_to(root)), i))
            hits += 1
            start = i + 1
for n, hits in found.items():
    print(f"{n.decode()}:")
    if not hits:
        print("  (none)")
    for rel, off in hits:
        print(f"  {rel} @ {off:#x}")
