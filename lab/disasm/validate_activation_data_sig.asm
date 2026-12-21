# -MobileActivationDaemon_validateActivationDataSignature:activationSignature:withError:  0x100329f34..0x10032a164  (0x230 bytes, 140 insns)
0x100329f34: pacibsp  
0x100329f38: sub      sp, sp, #0xe0
0x100329f3c: stp      x24, x23, [sp, #0xa0]
0x100329f40: stp      x22, x21, [sp, #0xb0]
0x100329f44: stp      x20, x19, [sp, #0xc0]
0x100329f48: stp      x29, x30, [sp, #0xd0]
0x100329f4c: add      x29, sp, #0xd0
0x100329f50: mov      x21, x4
0x100329f54: mov      x20, x3
0x100329f58: mov      x22, x0
0x100329f5c: mov      x0, x2
0x100329f60: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100329f64: mov      x19, x0
0x100329f68: mov      x0, x20
0x100329f6c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100329f70: mov      x20, x0
0x100329f74: sub      x8, x29, #0x60
0x100329f78: stp      xzr, x8, [x29, #-0x60]
0x100329f7c: adrp     x9, #0x100353000
0x100329f80: ldr      d0, [x9, #0x8c8]
0x100329f84: stur     d0, [x29, #-0x50]
0x100329f88: add      x9, x8, #0x18
0x100329f8c: adrp     x16, #0x100329000
0x100329f90: add      x16, x16, #0xa6c
0x100329f94: pacia    x16, x9
0x100329f98: stur     x16, [x29, #-0x48]
0x100329f9c: add      x8, x8, #0x20
0x100329fa0: adrp     x16, #0x100006000
0x100329fa4: add      x16, x16, #0x578
0x100329fa8: pacia    x16, x8
0x100329fac: stp      x16, xzr, [x29, #-0x40]
0x100329fb0: add      x8, sp, #0x50
0x100329fb4: stp      xzr, x8, [sp, #0x50]
0x100329fb8: adrp     x8, #0x100353000
0x100329fbc: ldr      d0, [x8, #0xf40]
0x100329fc0: str      d0, [sp, #0x60]
0x100329fc4: str      wzr, [sp, #0x68]
0x100329fc8: cbz      x19, #0x10032a090
0x100329fcc: cbz      x20, #0x10032a090
0x100329fd0: mov      x0, x22
0x100329fd4: bl       #0x100351a60  ; -> _objc_msgSend$sessionQueue
0x100329fd8: mov      x29, x29
0x100329fdc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100329fe0: mov      x23, x0
0x100329fe4: add      x8, sp, #8
0x100329fe8: adrp     x16, #0x1003fb000
0x100329fec: ldr      x16, [x16, #0x498]
0x100329ff0: mov      x17, x8
0x100329ff4: movk     x17, #0x6ae1, lsl #48
0x100329ff8: pacda    x16, x17
0x100329ffc: str      x16, [sp, #8]
0x10032a000: adrp     x9, #0x100353000
0x10032a004: ldr      d0, [x9, #0x8a0]
0x10032a008: str      d0, [sp, #0x10]
0x10032a00c: add      x8, x8, #0x10
0x10032a010: adrp     x16, #0x10032a000
0x10032a014: add      x16, x16, #0x164
0x10032a018: pacia    x16, x8
0x10032a01c: adrp     x8, #0x1003d2000
0x10032a020: add      x8, x8, #0x248
0x10032a024: stp      x16, x8, [sp, #0x18]
0x10032a028: sub      x8, x29, #0x60
0x10032a02c: str      x22, [sp, #0x28]
0x10032a030: str      x8, [sp, #0x40]
0x10032a034: add      x8, sp, #0x50
0x10032a038: str      x8, [sp, #0x48]
0x10032a03c: mov      x0, x19
0x10032a040: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032a044: str      x0, [sp, #0x30]
0x10032a048: mov      x0, x20
0x10032a04c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032a050: str      x0, [sp, #0x38]
0x10032a054: add      x1, sp, #8
0x10032a058: mov      x0, x23
0x10032a05c: bl       #0x10034ed4c  ; -> IMPORT _dispatch_sync
0x10032a060: mov      x0, x23
0x10032a064: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a068: ldr      x0, [sp, #0x38]
0x10032a06c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a070: ldr      x0, [sp, #0x30]
0x10032a074: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a078: ldur     x8, [x29, #-0x58]
0x10032a07c: ldr      x8, [x8, #0x28]
0x10032a080: cmp      x8, #0
0x10032a084: cset     w22, eq
0x10032a088: cbnz     x21, #0x10032a0e0
0x10032a08c: b        #0x10032a0f4  ; -> -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x1c0
0x10032a090: adrp     x8, #0x1003d1000
0x10032a094: add      x8, x8, #0x120
0x10032a098: ldr      x2, [x8]
0x10032a09c: adrp     x0, #0x1003c0000
0x10032a0a0: add      x0, x0, #0x21d
0x10032a0a4: adrp     x5, #0x1003ec000
0x10032a0a8: add      x5, x5, #0xea8  ; STR 'Invalid input(s).'
0x10032a0ac: mov      w1, #0x1d5
0x10032a0b0: mov      x3, #-2
0x10032a0b4: mov      x4, #0
0x10032a0b8: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10032a0bc: mov      x29, x29
0x10032a0c0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a0c4: ldur     x9, [x29, #-0x58]
0x10032a0c8: ldr      x8, [x9, #0x28]
0x10032a0cc: str      x0, [x9, #0x28]
0x10032a0d0: mov      x0, x8
0x10032a0d4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a0d8: mov      w22, #0
0x10032a0dc: cbz      x21, #0x10032a0f4
0x10032a0e0: tbnz     w22, #0, #0x10032a0f4
0x10032a0e4: ldur     x8, [x29, #-0x58]
0x10032a0e8: ldr      x0, [x8, #0x28]
0x10032a0ec: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x10032a0f0: str      x0, [x21]
0x10032a0f4: add      x0, sp, #0x50
0x10032a0f8: mov      w1, #8
0x10032a0fc: bl       #0x10034e75c  ; -> IMPORT __Block_object_dispose
0x10032a100: sub      x0, x29, #0x60
0x10032a104: mov      w1, #8
0x10032a108: bl       #0x10034e75c  ; -> IMPORT __Block_object_dispose
0x10032a10c: ldur     x0, [x29, #-0x38]
0x10032a110: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a114: mov      x0, x20
0x10032a118: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a11c: mov      x0, x19
0x10032a120: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a124: mov      x0, x22
0x10032a128: ldp      x29, x30, [sp, #0xd0]
0x10032a12c: ldp      x20, x19, [sp, #0xc0]
0x10032a130: ldp      x22, x21, [sp, #0xb0]
0x10032a134: ldp      x24, x23, [sp, #0xa0]
0x10032a138: add      sp, sp, #0xe0
0x10032a13c: retab    
0x10032a140: mov      x19, x0
0x10032a144: add      x0, sp, #0x50
0x10032a148: mov      w1, #8
0x10032a14c: bl       #0x10034e75c  ; -> IMPORT __Block_object_dispose
0x10032a150: sub      x0, x29, #0x60
0x10032a154: mov      w1, #8
0x10032a158: bl       #0x10034e75c  ; -> IMPORT __Block_object_dispose
0x10032a15c: mov      x0, x19
0x10032a160: bl       #0x10034e7cc  ; -> IMPORT __Unwind_Resume

# --- string refs ---
0x10032a0a8 STR 'Invalid input(s).'

# --- calls ---
0x100329f60 bl IMPORT _objc_retain
0x100329f6c bl IMPORT _objc_retain
0x100329fd4 bl _objc_msgSend$sessionQueue
0x100329fdc bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032a040 bl IMPORT _objc_retain
0x10032a04c bl IMPORT _objc_retain
0x10032a05c bl IMPORT _dispatch_sync
0x10032a064 bl IMPORT _objc_release
0x10032a06c bl IMPORT _objc_release
0x10032a074 bl IMPORT _objc_release
0x10032a08c b -[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]+0x1c0
0x10032a0b8 bl _createMobileActivationError
0x10032a0c0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032a0d4 bl IMPORT _objc_release
0x10032a0ec bl IMPORT _objc_retainAutorelease
0x10032a0fc bl IMPORT __Block_object_dispose
0x10032a108 bl IMPORT __Block_object_dispose
0x10032a110 bl IMPORT _objc_release
0x10032a118 bl IMPORT _objc_release
0x10032a120 bl IMPORT _objc_release
0x10032a14c bl IMPORT __Block_object_dispose
0x10032a158 bl IMPORT __Block_object_dispose
0x10032a160 bl IMPORT __Unwind_Resume
