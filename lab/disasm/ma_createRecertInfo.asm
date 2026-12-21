# -MobileRecertifyEngine_createRecertInfoWithDataArk:alcoholBlob:options:error:  0x100319c54..0x10031a8b0  (0xc5c bytes, 791 insns)
0x100319c54: pacibsp  
0x100319c58: stp      x28, x27, [sp, #-0x60]!
0x100319c5c: stp      x26, x25, [sp, #0x10]
0x100319c60: stp      x24, x23, [sp, #0x20]
0x100319c64: stp      x22, x21, [sp, #0x30]
0x100319c68: stp      x20, x19, [sp, #0x40]
0x100319c6c: stp      x29, x30, [sp, #0x50]
0x100319c70: add      x29, sp, #0x50
0x100319c74: mov      w9, #0x1250
0x100319c78: adrp     x17, #0x1003fb000
0x100319c7c: add      x17, x17, #0x520
0x100319c80: ldr      x16, [x17]
0x100319c84: blraa    x16, x17
0x100319c88: sub      sp, sp, #1, lsl #12
0x100319c8c: sub      sp, sp, #0x250
0x100319c90: str      x5, [sp, #0x58]
0x100319c94: mov      x19, x4
0x100319c98: mov      x20, x3
0x100319c9c: mov      x0, x2
0x100319ca0: sub      x24, x29, #0xb0
0x100319ca4: adrp     x8, #0x1003fb000
0x100319ca8: ldr      x8, [x8, #0x4a8]
0x100319cac: ldr      x8, [x8]
0x100319cb0: stur     x8, [x29, #-0x68]
0x100319cb4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100319cb8: mov      x26, x0
0x100319cbc: mov      x0, x19
0x100319cc0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100319cc4: mov      x28, x0
0x100319cc8: stp      xzr, xzr, [x29, #-0x80]
0x100319ccc: stur     wzr, [x29, #-0x70]
0x100319cd0: stur     wzr, [x24, #0x1f]
0x100319cd4: movi     v0.2d, #0000000000000000
0x100319cd8: stp      q0, q0, [x29, #-0xb0]
0x100319cdc: str      q0, [sp, #0x11e0]
0x100319ce0: str      q0, [sp, #0x11d0]
0x100319ce4: str      q0, [sp, #0x11c0]
0x100319ce8: str      q0, [sp, #0x11b0]
0x100319cec: str      q0, [sp, #0x11a0]
0x100319cf0: str      q0, [sp, #0x1190]
0x100319cf4: str      q0, [sp, #0x1180]
0x100319cf8: str      q0, [sp, #0x1170]
0x100319cfc: str      q0, [sp, #0x1160]
0x100319d00: str      q0, [sp, #0x1150]
0x100319d04: str      q0, [sp, #0x1140]
0x100319d08: str      q0, [sp, #0x1130]
0x100319d0c: str      q0, [sp, #0x1120]
0x100319d10: str      q0, [sp, #0x1110]
0x100319d14: str      q0, [sp, #0x1100]
0x100319d18: str      q0, [sp, #0x10f0]
0x100319d1c: mov      w8, #0x100
0x100319d20: str      w8, [sp, #0xac]
0x100319d24: mov      w19, #0x1000
0x100319d28: add      x0, sp, #0xf0
0x100319d2c: mov      w1, #0x1000
0x100319d30: bl       #0x10034e8ac  ; -> IMPORT _bzero
0x100319d34: str      w19, [sp, #0xa8]
0x100319d38: stp      xzr, xzr, [sp, #0x98]
0x100319d3c: str      xzr, [sp, #0x90]
0x100319d40: str      wzr, [sp, #0x8c]
0x100319d44: stp      x28, x26, [sp, #0x48]
0x100319d48: cbz      x26, #0x100319e00
0x100319d4c: cbz      x20, #0x100319e00
0x100319d50: adrp     x27, #0x1003fb000
0x100319d54: ldr      x0, [x27, #0x160]
0x100319d58: bl       #0x10034ef1c  ; -> IMPORT _objc_alloc_init
0x100319d5c: mov      x22, x0
0x100319d60: cbz      x0, #0x100319e40
0x100319d64: adrp     x8, #0x1003fb000
0x100319d68: ldr      x0, [x8, #0x40]
0x100319d6c: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x100319d70: mov      x29, x29
0x100319d74: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100319d78: str      xzr, [sp, #0x80]
0x100319d7c: add      x3, sp, #0x80
0x100319d80: str      x0, [sp, #0x40]
0x100319d84: mov      x2, x22
0x100319d88: bl       #0x1003525e0  ; -> _objc_msgSend$updateRecertInfo:errors:
0x100319d8c: ldr      x0, [sp, #0x80]
0x100319d90: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100319d94: mov      x19, x0
0x100319d98: bl       #0x100350020  ; -> _objc_msgSend$count
0x100319d9c: str      x19, [sp, #0x38]
0x100319da0: cbz      x0, #0x100319fe8
0x100319da4: adrp     x8, #0x1003d1000
0x100319da8: add      x8, x8, #0x120
0x100319dac: ldr      x2, [x8]
0x100319db0: str      x19, [sp]
0x100319db4: adrp     x0, #0x1003bb000
0x100319db8: add      x0, x0, #0x6a1
0x100319dbc: adrp     x5, #0x1003f2000
0x100319dc0: add      x5, x5, #0x308  ; STR 'Failed to retrieve gestalt values: %@'
0x100319dc4: mov      w1, #0x77
0x100319dc8: mov      x3, #-1
0x100319dcc: mov      x4, #0
0x100319dd0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100319dd4: mov      x29, x29
0x100319dd8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100319ddc: mov      x27, x0
0x100319de0: stp      xzr, xzr, [sp, #0x20]
0x100319de4: str      xzr, [sp, #0x18]
0x100319de8: mov      x23, #0
0x100319dec: str      xzr, [sp, #0x30]
0x100319df0: mov      x24, #0
0x100319df4: mov      x20, #0
0x100319df8: mov      x19, #0
0x100319dfc: b        #0x100319e98  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x244
0x100319e00: adrp     x8, #0x1003d1000
0x100319e04: add      x8, x8, #0x120
0x100319e08: ldr      x2, [x8]
0x100319e0c: adrp     x0, #0x1003bb000
0x100319e10: add      x0, x0, #0x6a1
0x100319e14: adrp     x5, #0x1003ec000
0x100319e18: add      x5, x5, #0xea8  ; STR 'Invalid input(s).'
0x100319e1c: mov      w1, #0x68
0x100319e20: mov      x3, #-2
0x100319e24: mov      x4, #0
0x100319e28: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100319e2c: mov      x29, x29
0x100319e30: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100319e34: mov      x27, x0
0x100319e38: mov      x22, #0
0x100319e3c: b        #0x100319e78  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x224
0x100319e40: adrp     x8, #0x1003d1000
0x100319e44: add      x8, x8, #0x120
0x100319e48: ldr      x2, [x8]
0x100319e4c: adrp     x0, #0x1003bb000
0x100319e50: add      x0, x0, #0x6a1
0x100319e54: adrp     x5, #0x1003f2000
0x100319e58: add      x5, x5, #0x2e8  ; STR 'Could not create dictionary.'
0x100319e5c: mov      w1, #0x6e
0x100319e60: mov      x3, #-1
0x100319e64: mov      x4, #0
0x100319e68: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100319e6c: mov      x29, x29
0x100319e70: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100319e74: mov      x27, x0
0x100319e78: stp      xzr, xzr, [sp, #0x20]
0x100319e7c: str      xzr, [sp, #0x18]
0x100319e80: mov      x23, #0
0x100319e84: stp      xzr, xzr, [sp, #0x30]
0x100319e88: mov      x24, #0
0x100319e8c: mov      x20, #0
0x100319e90: mov      x19, #0
0x100319e94: str      xzr, [sp, #0x40]
0x100319e98: mov      x25, #0
0x100319e9c: mov      x21, #0
0x100319ea0: mov      x28, #0
0x100319ea4: mov      x26, #0
0x100319ea8: str      xzr, [sp, #0x10]
0x100319eac: ldr      x8, [sp, #0x58]
0x100319eb0: cbz      x8, #0x100319ec8
0x100319eb4: cbnz     x19, #0x100319ec8
0x100319eb8: mov      x0, x27
0x100319ebc: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x100319ec0: ldr      x8, [sp, #0x58]
0x100319ec4: str      x27, [x8]
0x100319ec8: ldr      x0, [sp, #0x98]
0x100319ecc: cbz      x0, #0x100319ed4
0x100319ed0: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x100319ed4: str      xzr, [sp, #0x98]
0x100319ed8: ldr      x0, [sp, #0xa0]
0x100319edc: cbz      x0, #0x100319ee4
0x100319ee0: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x100319ee4: str      xzr, [sp, #0xa0]
0x100319ee8: ldr      x0, [sp, #0x90]
0x100319eec: cbz      x0, #0x100319ef4
0x100319ef0: bl       #0x100340090  ; -> _Be81a395Bf0
0x100319ef4: mov      x0, x19
0x100319ef8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100319efc: mov      x19, x0
0x100319f00: ldr      x0, [sp, #0x10]
0x100319f04: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f08: mov      x0, x26
0x100319f0c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f10: mov      x0, x28
0x100319f14: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f18: mov      x0, x21
0x100319f1c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f20: mov      x0, x25
0x100319f24: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f28: ldr      x0, [sp, #0x38]
0x100319f2c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f30: mov      x0, x27
0x100319f34: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f38: ldr      x0, [sp, #0x40]
0x100319f3c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f40: mov      x0, x19
0x100319f44: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f48: mov      x0, x20
0x100319f4c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f50: mov      x0, x24
0x100319f54: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f58: ldr      x0, [sp, #0x30]
0x100319f5c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f60: mov      x0, x23
0x100319f64: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f68: ldr      x0, [sp, #0x18]
0x100319f6c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f70: ldr      x0, [sp, #0x20]
0x100319f74: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f78: ldr      x0, [sp, #0x28]
0x100319f7c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f80: mov      x0, x22
0x100319f84: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f88: ldr      x0, [sp, #0x48]
0x100319f8c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f90: ldr      x0, [sp, #0x50]
0x100319f94: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100319f98: ldur     x8, [x29, #-0x68]
0x100319f9c: adrp     x9, #0x1003fb000
0x100319fa0: ldr      x9, [x9, #0x4a8]
0x100319fa4: ldr      x9, [x9]
0x100319fa8: cmp      x9, x8
0x100319fac: b.ne     #0x10031a8ac
0x100319fb0: mov      x0, x19
0x100319fb4: add      sp, sp, #1, lsl #12
0x100319fb8: add      sp, sp, #0x250
0x100319fbc: ldp      x29, x30, [sp, #0x50]
0x100319fc0: ldp      x20, x19, [sp, #0x40]
0x100319fc4: ldp      x22, x21, [sp, #0x30]
0x100319fc8: ldp      x24, x23, [sp, #0x20]
0x100319fcc: ldp      x26, x25, [sp, #0x10]
0x100319fd0: ldp      x28, x27, [sp], #0x60
0x100319fd4: autibsp  
0x100319fd8: eor      x16, x30, x30, lsl #1
0x100319fdc: tbz      x16, #0x3e, #0x100319fe4
0x100319fe0: brk      #0xc471
0x100319fe4: b        #0x10034ef5c  ; -> IMPORT _objc_autoreleaseReturnValue
0x100319fe8: bl       #0x1002efd74  ; -> _copy_device_certificate
0x100319fec: mov      x29, x29
0x100319ff0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100319ff4: mov      x19, x0
0x100319ff8: cbz      x0, #0x10031a014
0x100319ffc: adrp     x8, #0x1003d1000
0x10031a000: add      x8, x8, #0x988
0x10031a004: ldr      x3, [x8]
0x10031a008: mov      x0, x22
0x10031a00c: mov      x2, x19
0x10031a010: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x10031a014: str      x19, [sp, #0x30]
0x10031a018: str      xzr, [sp, #0x78]
0x10031a01c: add      x1, sp, #0x78
0x10031a020: mov      x0, x26
0x10031a024: bl       #0x1002dd2e8  ; -> _create_cert_request
0x10031a028: mov      x29, x29
0x10031a02c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a030: mov      x23, x0
0x10031a034: ldr      x0, [sp, #0x78]
0x10031a038: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10031a03c: mov      x19, x0
0x10031a040: cbz      x23, #0x10031a1ac
0x10031a044: adrp     x8, #0x1003d1000
0x10031a048: add      x8, x8, #0xa18
0x10031a04c: ldr      x3, [x8]
0x10031a050: mov      x0, x22
0x10031a054: mov      x2, x23
0x10031a058: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x10031a05c: adrp     x8, #0x1003fb000
0x10031a060: ldr      x0, [x8, #0x260]
0x10031a064: bl       #0x10034f5e0  ; -> _objc_msgSend$UUID
0x10031a068: mov      x29, x29
0x10031a06c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a070: str      x23, [sp, #0x28]
0x10031a074: cbz      x0, #0x10031a1f8
0x10031a078: str      x0, [sp, #0x20]
0x10031a07c: adrp     x8, #0x1003d1000
0x10031a080: add      x8, x8, #0x990
0x10031a084: ldr      x2, [x8]
0x10031a088: mov      x0, x28
0x10031a08c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x10031a090: mov      x29, x29
0x10031a094: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a098: mov      x25, x0
0x10031a09c: bl       #0x100002480  ; -> _isNSString
0x10031a0a0: mov      x29, x29
0x10031a0a4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a0a8: mov      x21, x0
0x10031a0ac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a0b0: str      x25, [sp, #0x18]
0x10031a0b4: cbz      x21, #0x10031a244
0x10031a0b8: adrp     x8, #0x1003d1000
0x10031a0bc: add      x8, x8, #0x9b0
0x10031a0c0: ldr      x3, [x8]
0x10031a0c4: mov      x0, x22
0x10031a0c8: mov      x2, x25
0x10031a0cc: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x10031a0d0: adrp     x8, #0x1003d1000
0x10031a0d4: add      x8, x8, #0x540
0x10031a0d8: ldr      x8, [x8]
0x10031a0dc: str      x8, [sp, #0xe0]
0x10031a0e0: adrp     x8, #0x1003fb000
0x10031a0e4: ldr      x8, [x8, #0x198]
0x10031a0e8: str      x8, [sp, #0xe8]
0x10031a0ec: adrp     x8, #0x1003fb000
0x10031a0f0: ldr      x0, [x8, #0x138]
0x10031a0f4: add      x2, sp, #0xe8
0x10031a0f8: add      x3, sp, #0xe0
0x10031a0fc: mov      w4, #1
0x10031a100: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x10031a104: mov      x29, x29
0x10031a108: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a10c: mov      x3, x0
0x10031a110: adrp     x8, #0x1003d1000
0x10031a114: add      x8, x8, #0x140
0x10031a118: ldr      x1, [x8]
0x10031a11c: adrp     x8, #0x1003d1000
0x10031a120: add      x8, x8, #0x148
0x10031a124: ldr      x2, [x8]
0x10031a128: add      x0, sp, #0xa0
0x10031a12c: str      x3, [sp, #0x10]
0x10031a130: mov      x4, #0
0x10031a134: mov      x5, #0
0x10031a138: bl       #0x1003128a8  ; -> _load_identity
0x10031a13c: cbz      w0, #0x10031a29c
0x10031a140: ldr      x0, [sp, #0xa0]
0x10031a144: add      x1, sp, #0x98
0x10031a148: bl       #0x10034e51c  ; -> IMPORT _SecIdentityCopyPrivateKey
0x10031a14c: cbnz     w0, #0x10031a34c
0x10031a150: ldr      x8, [sp, #0x98]
0x10031a154: cbz      x8, #0x10031a34c
0x10031a158: str      x19, [sp, #0x70]
0x10031a15c: add      x2, sp, #0x70
0x10031a160: mov      x0, x8
0x10031a164: mov      x1, x23
0x10031a168: bl       #0x1002e8ae4  ; -> _lockcrypto_sign
0x10031a16c: mov      x29, x29
0x10031a170: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a174: mov      x25, x0
0x10031a178: ldr      x0, [sp, #0x70]
0x10031a17c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10031a180: mov      x21, x0
0x10031a184: mov      x0, x19
0x10031a188: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a18c: cbz      x25, #0x10031a548
0x10031a190: adrp     x8, #0x1003d1000
0x10031a194: add      x8, x8, #0xa98
0x10031a198: ldr      x3, [x8]
0x10031a19c: mov      x0, x22
0x10031a1a0: mov      x2, x25
0x10031a1a4: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x10031a1a8: b        #0x10031a2a4  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x650
0x10031a1ac: adrp     x8, #0x1003d1000
0x10031a1b0: add      x8, x8, #0x120
0x10031a1b4: ldr      x2, [x8]
0x10031a1b8: adrp     x0, #0x1003bb000
0x10031a1bc: add      x0, x0, #0x6a1
0x10031a1c0: adrp     x5, #0x1003ed000
0x10031a1c4: add      x5, x5, #0xe8  ; STR 'Failed to create certificate request.'
0x10031a1c8: mov      w1, #0x84
0x10031a1cc: mov      x3, #-1
0x10031a1d0: mov      x4, x19
0x10031a1d4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a1d8: mov      x29, x29
0x10031a1dc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a1e0: mov      x27, x0
0x10031a1e4: mov      x0, x19
0x10031a1e8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a1ec: stp      xzr, xzr, [sp, #0x20]
0x10031a1f0: str      xzr, [sp, #0x18]
0x10031a1f4: b        #0x100319df0  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x19c
0x10031a1f8: adrp     x8, #0x1003d1000
0x10031a1fc: add      x8, x8, #0x120
0x10031a200: ldr      x2, [x8]
0x10031a204: adrp     x0, #0x1003bb000
0x10031a208: add      x0, x0, #0x6a1
0x10031a20c: adrp     x5, #0x1003f2000
0x10031a210: add      x5, x5, #0x328  ; STR 'Could not create UUID.'
0x10031a214: mov      w1, #0x8e
0x10031a218: mov      x3, #-1
0x10031a21c: mov      x4, #0
0x10031a220: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a224: mov      x29, x29
0x10031a228: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a22c: mov      x27, x0
0x10031a230: mov      x0, x19
0x10031a234: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a238: stp      xzr, xzr, [sp, #0x18]
0x10031a23c: mov      x23, #0
0x10031a240: b        #0x100319df0  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x19c
0x10031a244: adrp     x8, #0x1003d1000
0x10031a248: add      x8, x8, #0x120
0x10031a24c: ldr      x2, [x8]
0x10031a250: adrp     x0, #0x1003bb000
0x10031a254: add      x0, x0, #0x6a1
0x10031a258: adrp     x5, #0x1003ed000
0x10031a25c: add      x5, x5, #0x8a8  ; STR 'Invalid nonce.'
0x10031a260: mov      w1, #0x94
0x10031a264: mov      x3, #-1
0x10031a268: mov      x4, #0
0x10031a26c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a270: mov      x29, x29
0x10031a274: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a278: mov      x27, x0
0x10031a27c: mov      x0, x19
0x10031a280: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a284: mov      x23, #0
0x10031a288: mov      x24, #0
0x10031a28c: mov      x20, #0
0x10031a290: mov      x19, #0
0x10031a294: mov      x25, #0
0x10031a298: b        #0x100319ea0  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x24c
0x10031a29c: mov      x25, #0
0x10031a2a0: mov      x21, x19
0x10031a2a4: adrp     x8, #0x1003fb000
0x10031a2a8: ldr      x0, [x8, #0x248]
0x10031a2ac: str      xzr, [sp, #0x68]
0x10031a2b0: add      x5, sp, #0x68
0x10031a2b4: mov      x2, x22
0x10031a2b8: mov      w3, #0x64
0x10031a2bc: mov      x4, #0
0x10031a2c0: bl       #0x100350300  ; -> _objc_msgSend$dataWithPropertyList:format:options:error:
0x10031a2c4: mov      x29, x29
0x10031a2c8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a2cc: mov      x23, x0
0x10031a2d0: ldr      x0, [sp, #0x68]
0x10031a2d4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10031a2d8: mov      x19, x0
0x10031a2dc: mov      x0, x21
0x10031a2e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a2e4: cbz      x23, #0x10031a3a8
0x10031a2e8: mov      x0, x23
0x10031a2ec: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x10031a2f0: bl       #0x10034fae0  ; -> _objc_msgSend$bytes
0x10031a2f4: mov      x21, x0
0x10031a2f8: mov      x0, x23
0x10031a2fc: bl       #0x1003511c0  ; -> _objc_msgSend$length
0x10031a300: mov      x2, x0
0x10031a304: add      x3, sp, #0x90
0x10031a308: add      x4, sp, #0x8c
0x10031a30c: mov      x0, x20
0x10031a310: mov      x1, x21
0x10031a314: bl       #0x100340944  ; -> _t1BoNctgaUu66
0x10031a318: cbz      w0, #0x10031a404
0x10031a31c: adrp     x8, #0x1003d1000
0x10031a320: add      x8, x8, #0x120
0x10031a324: ldr      x2, [x8]
0x10031a328: str      x0, [sp]
0x10031a32c: adrp     x0, #0x1003bb000
0x10031a330: add      x0, x0, #0x6a1
0x10031a334: adrp     x5, #0x1003f2000
0x10031a338: add      x5, x5, #0x388  ; STR 'Failed to sign data: %d'
0x10031a33c: mov      w1, #0xc0
0x10031a340: mov      x3, #-1
0x10031a344: mov      x4, #0
0x10031a348: b        #0x10031a3d0  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x77c
0x10031a34c: adrp     x8, #0x1003d1000
0x10031a350: add      x8, x8, #0x120
0x10031a354: ldr      x2, [x8]
0x10031a358: str      x0, [sp]
0x10031a35c: adrp     x0, #0x1003bb000
0x10031a360: add      x0, x0, #0x6a1
0x10031a364: adrp     x5, #0x1003f2000
0x10031a368: add      x5, x5, #0x348  ; STR 'Failed to copy private key: %d'
0x10031a36c: mov      w1, #0xa5
0x10031a370: mov      x3, #-1
0x10031a374: mov      x4, #0
0x10031a378: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a37c: mov      x29, x29
0x10031a380: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a384: mov      x27, x0
0x10031a388: mov      x0, x19
0x10031a38c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a390: mov      x23, #0
0x10031a394: mov      x24, #0
0x10031a398: mov      x20, #0
0x10031a39c: mov      x19, #0
0x10031a3a0: mov      x25, #0
0x10031a3a4: b        #0x10031a3f4  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x7a0
0x10031a3a8: adrp     x8, #0x1003d1000
0x10031a3ac: add      x8, x8, #0x120
0x10031a3b0: ldr      x2, [x8]
0x10031a3b4: adrp     x0, #0x1003bb000
0x10031a3b8: add      x0, x0, #0x6a1
0x10031a3bc: adrp     x5, #0x1003ec000
0x10031a3c0: add      x5, x5, #0xd88  ; STR 'Could not convert dictionary to xml data.'
0x10031a3c4: mov      w1, #0xb6
0x10031a3c8: mov      x3, #-1
0x10031a3cc: mov      x4, x19
0x10031a3d0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a3d4: mov      x29, x29
0x10031a3d8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a3dc: mov      x27, x0
0x10031a3e0: mov      x0, x19
0x10031a3e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a3e8: mov      x24, #0
0x10031a3ec: mov      x20, #0
0x10031a3f0: mov      x19, #0
0x10031a3f4: mov      x21, #0
0x10031a3f8: mov      x28, #0
0x10031a3fc: mov      x26, #0
0x10031a400: b        #0x100319eac  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x258
0x10031a404: adrp     x8, #0x1003fb000
0x10031a408: ldr      x0, [x8, #0x128]
0x10031a40c: bl       #0x10034ef0c  ; -> IMPORT _objc_alloc
0x10031a410: ldr      x2, [sp, #0x90]
0x10031a414: ldr      w3, [sp, #0x8c]
0x10031a418: bl       #0x100350a80  ; -> _objc_msgSend$initWithBytes:length:
0x10031a41c: mov      x28, x0
0x10031a420: cbz      x0, #0x10031a590
0x10031a424: mov      x0, x28
0x10031a428: mov      x2, #0
0x10031a42c: bl       #0x10034faa0  ; -> _objc_msgSend$base64EncodedStringWithOptions:
0x10031a430: mov      x29, x29
0x10031a434: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a438: mov      x26, x0
0x10031a43c: cbz      x0, #0x10031a5e4
0x10031a440: ldr      x0, [x27, #0x160]
0x10031a444: bl       #0x10034ef1c  ; -> IMPORT _objc_alloc_init
0x10031a448: mov      x21, x0
0x10031a44c: cbz      x0, #0x10031a638
0x10031a450: adrp     x8, #0x1003d1000
0x10031a454: add      x8, x8, #0xaa0
0x10031a458: ldr      x3, [x8]
0x10031a45c: mov      x0, x21
0x10031a460: mov      x2, x26
0x10031a464: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x10031a468: adrp     x8, #0x1003fb000
0x10031a46c: ldr      x0, [x8, #0x138]
0x10031a470: mov      x2, x22
0x10031a474: bl       #0x100350520  ; -> _objc_msgSend$dictionaryWithDictionary:
0x10031a478: mov      x29, x29
0x10031a47c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a480: mov      x20, x0
0x10031a484: adrp     x8, #0x1003d1000
0x10031a488: add      x8, x8, #0xaa8
0x10031a48c: ldr      x3, [x8]
0x10031a490: mov      x0, x21
0x10031a494: mov      x2, x20
0x10031a498: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x10031a49c: mov      x0, x20
0x10031a4a0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a4a4: adrp     x8, #0x1003fb000
0x10031a4a8: ldr      x0, [x8, #0x248]
0x10031a4ac: str      xzr, [sp, #0x60]
0x10031a4b0: add      x5, sp, #0x60
0x10031a4b4: mov      x2, x21
0x10031a4b8: mov      w3, #0x64
0x10031a4bc: mov      x4, #0
0x10031a4c0: bl       #0x100350300  ; -> _objc_msgSend$dataWithPropertyList:format:options:error:
0x10031a4c4: mov      x29, x29
0x10031a4c8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a4cc: mov      x20, x0
0x10031a4d0: ldr      x0, [sp, #0x60]
0x10031a4d4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10031a4d8: mov      x27, x0
0x10031a4dc: mov      x0, x19
0x10031a4e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a4e4: mov      x0, x23
0x10031a4e8: mov      x23, x20
0x10031a4ec: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a4f0: cbz      x20, #0x10031a688
0x10031a4f4: mov      x0, x23
0x10031a4f8: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x10031a4fc: bl       #0x10034fae0  ; -> _objc_msgSend$bytes
0x10031a500: mov      x19, x0
0x10031a504: mov      x0, x23
0x10031a508: bl       #0x1003511c0  ; -> _objc_msgSend$length
0x10031a50c: mov      x2, x0
0x10031a510: sub      x3, x29, #0x80
0x10031a514: mov      w0, #8
0x10031a518: mov      x1, x19
0x10031a51c: bl       #0x10034e1fc  ; -> IMPORT _CCDigest
0x10031a520: cbz      w0, #0x10031a6d0
0x10031a524: adrp     x8, #0x1003d1000
0x10031a528: add      x8, x8, #0x120
0x10031a52c: ldr      x2, [x8]
0x10031a530: adrp     x0, #0x1003bb000
0x10031a534: add      x0, x0, #0x6a1
0x10031a538: adrp     x5, #0x1003ed000
0x10031a53c: add      x5, x5, #0x128  ; STR 'Failed to digest data.'
0x10031a540: mov      w1, #0xe5
0x10031a544: b        #0x10031a754  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0xb00
0x10031a548: adrp     x8, #0x1003d1000
0x10031a54c: add      x8, x8, #0x120
0x10031a550: ldr      x2, [x8]
0x10031a554: adrp     x0, #0x1003bb000
0x10031a558: add      x0, x0, #0x6a1
0x10031a55c: adrp     x5, #0x1003f2000
0x10031a560: add      x5, x5, #0x368  ; STR 'Failed to sign data.'
0x10031a564: mov      w1, #0xab
0x10031a568: mov      x3, #-1
0x10031a56c: mov      x4, x21
0x10031a570: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a574: mov      x29, x29
0x10031a578: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a57c: mov      x27, x0
0x10031a580: mov      x0, x21
0x10031a584: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a588: mov      x23, #0
0x10031a58c: b        #0x10031a3e8  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x794
0x10031a590: adrp     x8, #0x1003d1000
0x10031a594: add      x8, x8, #0x120
0x10031a598: ldr      x2, [x8]
0x10031a59c: adrp     x0, #0x1003bb000
0x10031a5a0: add      x0, x0, #0x6a1
0x10031a5a4: adrp     x5, #0x1003f2000
0x10031a5a8: add      x5, x5, #0x3a8  ; STR 'Failed to convert signed data.'
0x10031a5ac: mov      w1, #0xc7
0x10031a5b0: mov      x3, #-1
0x10031a5b4: mov      x4, #0
0x10031a5b8: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a5bc: mov      x29, x29
0x10031a5c0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a5c4: mov      x27, x0
0x10031a5c8: mov      x0, x19
0x10031a5cc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a5d0: mov      x24, #0
0x10031a5d4: mov      x20, #0
0x10031a5d8: mov      x19, #0
0x10031a5dc: mov      x21, #0
0x10031a5e0: b        #0x10031a3fc  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x7a8
0x10031a5e4: adrp     x8, #0x1003d1000
0x10031a5e8: add      x8, x8, #0x120
0x10031a5ec: ldr      x2, [x8]
0x10031a5f0: adrp     x0, #0x1003bb000
0x10031a5f4: add      x0, x0, #0x6a1
0x10031a5f8: adrp     x5, #0x1003f2000
0x10031a5fc: add      x5, x5, #0x3c8  ; STR 'Failed to encode data as base64.'
0x10031a600: mov      w1, #0xcd
0x10031a604: mov      x3, #-1
0x10031a608: mov      x4, #0
0x10031a60c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a610: mov      x29, x29
0x10031a614: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a618: mov      x27, x0
0x10031a61c: mov      x0, x19
0x10031a620: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a624: mov      x24, #0
0x10031a628: mov      x20, #0
0x10031a62c: mov      x19, #0
0x10031a630: mov      x21, #0
0x10031a634: b        #0x100319eac  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x258
0x10031a638: adrp     x8, #0x1003d1000
0x10031a63c: add      x8, x8, #0x120
0x10031a640: ldr      x2, [x8]
0x10031a644: adrp     x0, #0x1003bb000
0x10031a648: add      x0, x0, #0x6a1
0x10031a64c: adrp     x5, #0x1003ed000
0x10031a650: add      x5, x5, #0x1a8  ; STR 'Failed to create dictionary.'
0x10031a654: mov      w1, #0xd3
0x10031a658: mov      x3, #-1
0x10031a65c: mov      x4, #0
0x10031a660: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a664: mov      x29, x29
0x10031a668: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a66c: mov      x27, x0
0x10031a670: mov      x0, x19
0x10031a674: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a678: mov      x24, #0
0x10031a67c: mov      x20, #0
0x10031a680: mov      x19, #0
0x10031a684: b        #0x100319eac  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x258
0x10031a688: adrp     x8, #0x1003d1000
0x10031a68c: add      x8, x8, #0x120
0x10031a690: ldr      x2, [x8]
0x10031a694: adrp     x0, #0x1003bb000
0x10031a698: add      x0, x0, #0x6a1
0x10031a69c: adrp     x5, #0x1003f2000
0x10031a6a0: add      x5, x5, #0x3e8  ; STR 'Failed to convert dictionary to xml data.'
0x10031a6a4: mov      w1, #0xdc
0x10031a6a8: mov      x3, #-1
0x10031a6ac: mov      x4, x27
0x10031a6b0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a6b4: mov      x29, x29
0x10031a6b8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a6bc: str      x0, [sp, #8]
0x10031a6c0: mov      x0, x27
0x10031a6c4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a6c8: mov      x24, #0
0x10031a6cc: b        #0x10031a77c  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0xb28
0x10031a6d0: adrp     x8, #0x100353000
0x10031a6d4: ldr      d0, [x8, #0x8d0]
0x10031a6d8: stur     d0, [x29, #-0xb0]
0x10031a6dc: adrp     x8, #0x100353000
0x10031a6e0: ldr      d0, [x8, #0x8d8]
0x10031a6e4: stur     s0, [x29, #-0xa8]
0x10031a6e8: mov      w8, #0x400
0x10031a6ec: sturh    w8, [x29, #-0xa4]
0x10031a6f0: mov      w8, #0x14
0x10031a6f4: strb     w8, [x24, #0xe]
0x10031a6f8: ldur     q0, [x29, #-0x80]
0x10031a6fc: stur     q0, [x24, #0xf]
0x10031a700: ldur     w8, [x29, #-0x70]
0x10031a704: stur     w8, [x24, #0x1f]
0x10031a708: sub      x0, x29, #0xb0
0x10031a70c: add      x2, sp, #1, lsl #12
0x10031a710: add      x2, x2, #0xf0
0x10031a714: add      x3, sp, #0xac
0x10031a718: add      x4, sp, #0xf0
0x10031a71c: add      x5, sp, #0xa8
0x10031a720: mov      w1, #0x23
0x10031a724: bl       #0x10000c564  ; -> _wyjYwk
0x10031a728: cbz      w0, #0x10031a788
0x10031a72c: adrp     x8, #0x1003d1000
0x10031a730: add      x8, x8, #0x120
0x10031a734: ldr      x2, [x8]
0x10031a738: sxtw     x8, w0
0x10031a73c: str      x8, [sp]
0x10031a740: adrp     x0, #0x1003bb000
0x10031a744: add      x0, x0, #0x6a1
0x10031a748: adrp     x5, #0x1003f2000
0x10031a74c: add      x5, x5, #0x408  ; STR 'Failed to compute fairplay activation signature: %ld'
0x10031a750: mov      w1, #0x107
0x10031a754: mov      x3, #-1
0x10031a758: mov      x4, #0
0x10031a75c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a760: mov      x29, x29
0x10031a764: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a768: str      x0, [sp, #8]
0x10031a76c: mov      x0, x27
0x10031a770: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a774: mov      x24, #0
0x10031a778: mov      x20, #0
0x10031a77c: mov      x19, #0
0x10031a780: ldr      x27, [sp, #8]
0x10031a784: b        #0x100319eac  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x258
0x10031a788: adrp     x19, #0x1003fb000
0x10031a78c: ldr      x0, [x19, #0x128]
0x10031a790: bl       #0x10034ef0c  ; -> IMPORT _objc_alloc
0x10031a794: ldr      w3, [sp, #0xac]
0x10031a798: add      x2, sp, #1, lsl #12
0x10031a79c: add      x2, x2, #0xf0
0x10031a7a0: bl       #0x100350a80  ; -> _objc_msgSend$initWithBytes:length:
0x10031a7a4: mov      x24, x0
0x10031a7a8: cbz      x0, #0x10031a824
0x10031a7ac: ldr      x0, [x19, #0x128]
0x10031a7b0: bl       #0x10034ef0c  ; -> IMPORT _objc_alloc
0x10031a7b4: ldr      w3, [sp, #0xa8]
0x10031a7b8: add      x2, sp, #0xf0
0x10031a7bc: bl       #0x100350a80  ; -> _objc_msgSend$initWithBytes:length:
0x10031a7c0: mov      x20, x0
0x10031a7c4: cbz      x0, #0x10031a868
0x10031a7c8: adrp     x8, #0x1003d1000
0x10031a7cc: add      x8, x8, #0x998
0x10031a7d0: adrp     x9, #0x1003d1000
0x10031a7d4: add      x9, x9, #0xa40
0x10031a7d8: ldr      x8, [x8]
0x10031a7dc: ldr      x9, [x9]
0x10031a7e0: stp      x8, x9, [sp, #0xb0]
0x10031a7e4: stp      x23, x24, [sp, #0xc8]
0x10031a7e8: adrp     x8, #0x1003d1000
0x10031a7ec: add      x8, x8, #0xa48
0x10031a7f0: ldr      x8, [x8]
0x10031a7f4: str      x8, [sp, #0xc0]
0x10031a7f8: str      x20, [sp, #0xd8]
0x10031a7fc: adrp     x8, #0x1003fb000
0x10031a800: ldr      x0, [x8, #0x138]
0x10031a804: add      x2, sp, #0xc8
0x10031a808: add      x3, sp, #0xb0
0x10031a80c: mov      w4, #3
0x10031a810: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x10031a814: mov      x29, x29
0x10031a818: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a81c: mov      x19, x0
0x10031a820: b        #0x100319eac  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0x258
0x10031a824: adrp     x8, #0x1003d1000
0x10031a828: add      x8, x8, #0x120
0x10031a82c: ldr      x2, [x8]
0x10031a830: adrp     x0, #0x1003bb000
0x10031a834: add      x0, x0, #0x6a1
0x10031a838: adrp     x5, #0x1003f2000
0x10031a83c: add      x5, x5, #0x428  ; STR 'Failed to serialize signature data.'
0x10031a840: mov      w1, #0x10d
0x10031a844: mov      x3, #-1
0x10031a848: mov      x4, #0
0x10031a84c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a850: mov      x29, x29
0x10031a854: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a858: str      x0, [sp, #8]
0x10031a85c: mov      x0, x27
0x10031a860: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a864: b        #0x10031a778  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0xb24
0x10031a868: adrp     x8, #0x1003d1000
0x10031a86c: add      x8, x8, #0x120
0x10031a870: ldr      x2, [x8]
0x10031a874: adrp     x0, #0x1003bb000
0x10031a878: add      x0, x0, #0x6a1
0x10031a87c: adrp     x5, #0x1003f2000
0x10031a880: add      x5, x5, #0x448  ; STR 'Failed to serialize cert chain.'
0x10031a884: mov      w1, #0x113
0x10031a888: mov      x3, #-1
0x10031a88c: mov      x4, #0
0x10031a890: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10031a894: mov      x29, x29
0x10031a898: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10031a89c: str      x0, [sp, #8]
0x10031a8a0: mov      x0, x27
0x10031a8a4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10031a8a8: b        #0x10031a77c  ; -> -[MobileRecertifyEngine createRecertInfoWithDataArk:alcoholBlob:options:error:]+0xb28
0x10031a8ac: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail
