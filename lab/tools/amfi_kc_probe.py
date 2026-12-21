"""Probe com.apple.amfi.lockdown availability at Hello + decode 24C69 kernelcache payload.
Read-only: reveal action (0) only creates AMFIShowOverridePath (empty file, benign).
Evidence: lab/logs/amfi_kc_probe.txt
"""
import sys
import pathlib

sys.path.insert(0, r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\ios-activation-protocol-notes-main\ios-activation-protocol-notes-main\scripts\lib")
import activation as act  # noqa: E402

OUT = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\amfi_kc_probe.txt")
lines = []


def log(s: str) -> None:
    print(s)
    lines.append(s)


async def main() -> int:
    ld = await act.connect()
    try:
        for name in ("com.apple.amfi.lockdown", "com.apple.amfi.lockdown.shim.remote"):
            try:
                svc = await ld.start_lockdown_service(name)
                log(f"{name}: STARTED OK")
                if name.endswith("lockdown"):
                    resp = await svc.send_recv_plist({"action": 0})
                    log(f"  reveal(0) resp: {resp!r}")
                await svc.close()
            except Exception as e:
                log(f"{name}: FAIL {type(e).__name__}: {e}")
    finally:
        try:
            await ld.close()
        except Exception:
            pass

    # kernelcache payload decode
    try:
        from pyimg4 import IM4P
        p = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.release.iphone13")
        im4p = IM4P(p.read_bytes())
        log(f"fourcc: {im4p.fourcc!r}")
        d = im4p.payload.data
        log(f"payload len={len(d)} magic={d[:4].hex()} head={d[:16].hex()}")
        if d[:4] in (b"\xcf\xfa\xed\xfe", b"\xce\xfa\xed\xfe", b"\xca\xfe\xba\xbe"):
            out = p.with_suffix(".macho")
            out.write_bytes(d)
            log(f"raw mach-o saved: {out} ({out.stat().st_size})")
        else:
            # compressed krn payload: try im4p.output / payload decompression paths
            for meth in ("output",):
                if hasattr(im4p, meth):
                    try:
                        res = getattr(im4p, meth)()
                        log(f"output() -> {type(res).__name__} {len(res) if hasattr(res, '__len__') else '?'}")
                    except Exception as e:
                        log(f"output() fail: {type(e).__name__}: {e}")
            if hasattr(im4p.payload, "decompress"):
                try:
                    im4p.payload.decompress()
                    d2 = im4p.payload.data
                    log(f"after decompress: len={len(d2)} magic={d2[:4].hex()}")
                except Exception as e:
                    log(f"decompress fail: {type(e).__name__}: {e}")
    except Exception as e:
        log(f"img4 fail: {type(e).__name__}: {e}")

    # existing raw kernelcache comparison
    for q in (r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.raw",
              r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\analysis\kernelcache_dec.bin"):
        pq = pathlib.Path(q)
        if pq.exists():
            head = pq.read_bytes()[:4]
            log(f"{pq.name}: {pq.stat().st_size} bytes magic={head.hex()}")

    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(act.run(main()))
