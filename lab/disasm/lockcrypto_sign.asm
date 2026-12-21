# _lockcrypto_sign  0x1002e8ae4..0x1002e8d58  (0x274 bytes, 157 insns)
0x1002e8ae4: pacibsp  
0x1002e8ae8: sub      sp, sp, #0x70
0x1002e8aec: stp      x26, x25, [sp, #0x20]
0x1002e8af0: stp      x24, x23, [sp, #0x30]
0x1002e8af4: stp      x22, x21, [sp, #0x40]
0x1002e8af8: stp      x20, x19, [sp, #0x50]
0x1002e8afc: stp      x29, x30, [sp, #0x60]
0x1002e8b00: add      x29, sp, #0x60
0x1002e8b04: mov      x20, x2
0x1002e8b08: mov      x24, x0
0x1002e8b0c: mov      x0, x1
0x1002e8b10: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e8b14: mov      x19, x0
0x1002e8b18: str      xzr, [sp, #0x18]
0x1002e8b1c: cbz      x24, #0x1002e8bd4
0x1002e8b20: cbz      x19, #0x1002e8bd4
0x1002e8b24: str      xzr, [sp, #0x10]
0x1002e8b28: add      x1, sp, #0x10
0x1002e8b2c: mov      x0, x19
0x1002e8b30: bl       #0x1002e8d58  ; -> _lockcrypto_digest_data
0x1002e8b34: mov      x29, x29
0x1002e8b38: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e8b3c: mov      x21, x0
0x1002e8b40: ldr      x0, [sp, #0x10]
0x1002e8b44: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002e8b48: mov      x22, x0
0x1002e8b4c: cbz      x21, #0x1002e8c7c
0x1002e8b50: mov      x0, x24
0x1002e8b54: bl       #0x10034e61c  ; -> IMPORT _SecKeyGetBlockSize
0x1002e8b58: str      x0, [sp, #0x18]
0x1002e8b5c: mov      w1, #0x6c16
0x1002e8b60: movk     w1, #0xa76c, lsl #16
0x1002e8b64: bl       #0x10034ee7c  ; -> IMPORT _malloc_type_malloc
0x1002e8b68: mov      x23, x0
0x1002e8b6c: cbz      x0, #0x1002e8cc4
0x1002e8b70: mov      x0, x21
0x1002e8b74: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002e8b78: bl       #0x10034fae0  ; -> _objc_msgSend$bytes
0x1002e8b7c: mov      x25, x0
0x1002e8b80: mov      x0, x21
0x1002e8b84: bl       #0x1003511c0  ; -> _objc_msgSend$length
0x1002e8b88: mov      x3, x0
0x1002e8b8c: add      x5, sp, #0x18
0x1002e8b90: mov      x0, x24
0x1002e8b94: mov      w1, #0x8002
0x1002e8b98: mov      x2, x25
0x1002e8b9c: mov      x4, x23
0x1002e8ba0: bl       #0x10034e62c  ; -> IMPORT _SecKeyRawSign
0x1002e8ba4: cbz      w0, #0x1002e8d10
0x1002e8ba8: adrp     x8, #0x1003d1000
0x1002e8bac: add      x8, x8, #0x120
0x1002e8bb0: ldr      x2, [x8]
0x1002e8bb4: sxtw     x8, w0
0x1002e8bb8: str      x8, [sp]
0x1002e8bbc: adrp     x0, #0x1003b6000
0x1002e8bc0: add      x0, x0, #0x904
0x1002e8bc4: adrp     x5, #0x1003ee000
0x1002e8bc8: add      x5, x5, #0x548  ; STR 'Failed to sign data: %ld'
0x1002e8bcc: mov      w1, #0x391
0x1002e8bd0: b        #0x1002e8ce4  ; -> _lockcrypto_sign+0x200
0x1002e8bd4: adrp     x8, #0x1003d1000
0x1002e8bd8: add      x8, x8, #0x120
0x1002e8bdc: ldr      x2, [x8]
0x1002e8be0: adrp     x0, #0x1003b6000
0x1002e8be4: add      x0, x0, #0x904
0x1002e8be8: adrp     x5, #0x1003ec000
0x1002e8bec: add      x5, x5, #0xea8  ; STR 'Invalid input(s).'
0x1002e8bf0: mov      w1, #0x374
0x1002e8bf4: mov      x3, #-2
0x1002e8bf8: mov      x4, #0
0x1002e8bfc: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002e8c00: mov      x29, x29
0x1002e8c04: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e8c08: mov      x22, x0
0x1002e8c0c: mov      x21, #0
0x1002e8c10: mov      x23, #0
0x1002e8c14: cbz      x20, #0x1002e8c24
0x1002e8c18: mov      x0, x22
0x1002e8c1c: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002e8c20: str      x22, [x20]
0x1002e8c24: cbz      x23, #0x1002e8c30
0x1002e8c28: mov      x0, x23
0x1002e8c2c: bl       #0x10034edac  ; -> IMPORT _free
0x1002e8c30: mov      x24, #0
0x1002e8c34: mov      x0, x22
0x1002e8c38: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e8c3c: mov      x0, x21
0x1002e8c40: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e8c44: mov      x0, x19
0x1002e8c48: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e8c4c: mov      x0, x24
0x1002e8c50: ldp      x29, x30, [sp, #0x60]
0x1002e8c54: ldp      x20, x19, [sp, #0x50]
0x1002e8c58: ldp      x22, x21, [sp, #0x40]
0x1002e8c5c: ldp      x24, x23, [sp, #0x30]
0x1002e8c60: ldp      x26, x25, [sp, #0x20]
0x1002e8c64: add      sp, sp, #0x70
0x1002e8c68: autibsp  
0x1002e8c6c: eor      x16, x30, x30, lsl #1
0x1002e8c70: tbz      x16, #0x3e, #0x1002e8c78
0x1002e8c74: brk      #0xc471
0x1002e8c78: b        #0x10034ef5c  ; -> IMPORT _objc_autoreleaseReturnValue
0x1002e8c7c: adrp     x8, #0x1003d1000
0x1002e8c80: add      x8, x8, #0x120
0x1002e8c84: ldr      x2, [x8]
0x1002e8c88: adrp     x0, #0x1003b6000
0x1002e8c8c: add      x0, x0, #0x904
0x1002e8c90: adrp     x5, #0x1003ed000
0x1002e8c94: add      x5, x5, #0x128  ; STR 'Failed to digest data.'
0x1002e8c98: mov      w1, #0x37c
0x1002e8c9c: mov      x3, #-1
0x1002e8ca0: mov      x4, x22
0x1002e8ca4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002e8ca8: mov      x29, x29
0x1002e8cac: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e8cb0: mov      x24, x0
0x1002e8cb4: mov      x0, x22
0x1002e8cb8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e8cbc: mov      x23, #0
0x1002e8cc0: b        #0x1002e8d04  ; -> _lockcrypto_sign+0x220
0x1002e8cc4: adrp     x8, #0x1003d1000
0x1002e8cc8: add      x8, x8, #0x120
0x1002e8ccc: ldr      x2, [x8]
0x1002e8cd0: adrp     x0, #0x1003b6000
0x1002e8cd4: add      x0, x0, #0x904
0x1002e8cd8: adrp     x5, #0x1003ee000
0x1002e8cdc: add      x5, x5, #0x528  ; STR 'Failed to allocate memory.'
0x1002e8ce0: mov      w1, #0x386
0x1002e8ce4: mov      x3, #-1
0x1002e8ce8: mov      x4, #0
0x1002e8cec: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002e8cf0: mov      x29, x29
0x1002e8cf4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002e8cf8: mov      x24, x0
0x1002e8cfc: mov      x0, x22
0x1002e8d00: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002e8d04: mov      x22, x24
0x1002e8d08: cbnz     x20, #0x1002e8c18
0x1002e8d0c: b        #0x1002e8c24  ; -> _lockcrypto_sign+0x140
0x1002e8d10: adrp     x8, #0x1003fb000
0x1002e8d14: ldr      x0, [x8, #0x128]
0x1002e8d18: bl       #0x10034ef0c  ; -> IMPORT _objc_alloc
0x1002e8d1c: ldr      x3, [sp, #0x18]
0x1002e8d20: mov      x2, x23
0x1002e8d24: bl       #0x100350ac0  ; -> _objc_msgSend$initWithBytesNoCopy:length:
0x1002e8d28: cbz      x0, #0x1002e8d34
0x1002e8d2c: mov      x24, x0
0x1002e8d30: b        #0x1002e8c34  ; -> _lockcrypto_sign+0x150
0x1002e8d34: adrp     x8, #0x1003d1000
0x1002e8d38: add      x8, x8, #0x120
0x1002e8d3c: ldr      x2, [x8]
0x1002e8d40: adrp     x0, #0x1003b6000
0x1002e8d44: add      x0, x0, #0x904
0x1002e8d48: adrp     x5, #0x1003ee000
0x1002e8d4c: add      x5, x5, #0x568  ; STR 'Failed to encode signature.'
0x1002e8d50: mov      w1, #0x399
0x1002e8d54: b        #0x1002e8ce4  ; -> _lockcrypto_sign+0x200

# --- string refs ---
0x1002e8bc8 STR 'Failed to sign data: %ld'
0x1002e8bec STR 'Invalid input(s).'
0x1002e8c94 STR 'Failed to digest data.'
0x1002e8cdc STR 'Failed to allocate memory.'
0x1002e8d4c STR 'Failed to encode signature.'

# --- calls ---
0x1002e8b10 bl IMPORT _objc_retain
0x1002e8b30 bl _lockcrypto_digest_data
0x1002e8b38 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002e8b44 bl IMPORT _objc_retain
0x1002e8b54 bl IMPORT _SecKeyGetBlockSize
0x1002e8b64 bl IMPORT _malloc_type_malloc
0x1002e8b74 bl IMPORT _objc_retainAutorelease
0x1002e8b78 bl _objc_msgSend$bytes
0x1002e8b84 bl _objc_msgSend$length
0x1002e8ba0 bl IMPORT _SecKeyRawSign
0x1002e8bd0 b _lockcrypto_sign+0x200
0x1002e8bfc bl _createMobileActivationError
0x1002e8c04 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002e8c1c bl IMPORT _objc_retainAutorelease
0x1002e8c2c bl IMPORT _free
0x1002e8c38 bl IMPORT _objc_release
0x1002e8c40 bl IMPORT _objc_release
0x1002e8c48 bl IMPORT _objc_release
0x1002e8c78 b IMPORT _objc_autoreleaseReturnValue
0x1002e8ca4 bl _createMobileActivationError
0x1002e8cac bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002e8cb8 bl IMPORT _objc_release
0x1002e8cc0 b _lockcrypto_sign+0x220
0x1002e8cec bl _createMobileActivationError
0x1002e8cf4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002e8d00 bl IMPORT _objc_release
0x1002e8d0c b _lockcrypto_sign+0x140
0x1002e8d18 bl IMPORT _objc_alloc
0x1002e8d24 bl _objc_msgSend$initWithBytesNoCopy:length:
0x1002e8d30 b _lockcrypto_sign+0x150
0x1002e8d54 b _lockcrypto_sign+0x200
