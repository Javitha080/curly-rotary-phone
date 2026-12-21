"""Check whether the libusb backend can see Apple USB devices on this host.

Read-only. This determines whether a raw-USB recovery test (serial setenv) is
possible without changing any driver binding.
"""
from pymobiledevice3.usb import list_devices


def main() -> None:
    devices = list_devices()
    print(f"libusb devices: {len(devices)}")
    apple = 0
    for dev in devices:
        try:
            vid = dev.idVendor
            pid = dev.idProduct
            if vid == 0x05AC:
                apple += 1
                print(f"  Apple vid=0x{vid:04x} pid=0x{pid:04x} serial={dev.serial_number!r}")
            else:
                print(f"  other vid=0x{vid:04x} pid=0x{pid:04x}")
        except Exception as exc:  # noqa: BLE001
            print(f"  device read error: {type(exc).__name__}: {exc}")
        finally:
            dev.close()
    print(f"apple devices visible to libusb: {apple}")


if __name__ == "__main__":
    main()
