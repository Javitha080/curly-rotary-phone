# range_1002fee00_1002ff260  0x1002fee00..0x1002ff260  (0x460 bytes, 280 insns)
0x1002fee00: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fee04: mov      x29, x29
0x1002fee08: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fee0c: mov      x25, x0
0x1002fee10: b        #0x1002fee58  ; -> _store_activation_record+0x214
0x1002fee14: adrp     x8, #0x1003d1000
0x1002fee18: add      x8, x8, #0x120
0x1002fee1c: ldr      x2, [x8]
0x1002fee20: str      x21, [sp]
0x1002fee24: adrp     x0, #0x1003ba000
0x1002fee28: add      x0, x0, #0x234
0x1002fee2c: adrp     x5, #0x1003ec000
0x1002fee30: add      x5, x5, #0xa48  ; STR 'Failed to create %@.'
0x1002fee34: mov      w1, #0x148
0x1002fee38: mov      x3, #-1
0x1002fee3c: mov      x4, x24
0x1002fee40: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fee44: mov      x29, x29
0x1002fee48: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fee4c: mov      x25, x0
0x1002fee50: mov      x0, x24
0x1002fee54: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fee58: mov      x22, #0
0x1002fee5c: mov      x0, x25
0x1002fee60: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002fee64: mov      w24, #0
0x1002fee68: str      x25, [x20]
0x1002fee6c: mov      x23, x21
0x1002fee70: mov      x0, x25
0x1002fee74: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fee78: mov      x0, x22
0x1002fee7c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fee80: mov      x0, x23
0x1002fee84: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fee88: mov      x0, x19
0x1002fee8c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fee90: ldr      x8, [sp, #0x28]
0x1002fee94: adrp     x9, #0x1003fb000
0x1002fee98: ldr      x9, [x9, #0x4a8]
0x1002fee9c: ldr      x9, [x9]
0x1002feea0: cmp      x9, x8
0x1002feea4: b.ne     #0x1002fef18
0x1002feea8: mov      x0, x24
0x1002feeac: ldp      x29, x30, [sp, #0x70]
0x1002feeb0: ldp      x20, x19, [sp, #0x60]
0x1002feeb4: ldp      x22, x21, [sp, #0x50]
0x1002feeb8: ldp      x24, x23, [sp, #0x40]
0x1002feebc: ldp      x26, x25, [sp, #0x30]
0x1002feec0: add      sp, sp, #0x80
0x1002feec4: retab    
0x1002feec8: adrp     x8, #0x1003d1000
0x1002feecc: add      x8, x8, #0x120
0x1002feed0: ldr      x2, [x8]
0x1002feed4: str      x23, [sp]
0x1002feed8: adrp     x0, #0x1003ba000
0x1002feedc: add      x0, x0, #0x234
0x1002feee0: adrp     x5, #0x1003f1000
0x1002feee4: add      x5, x5, #0x1a8  ; STR 'Failed to write activation record to %@.'
0x1002feee8: mov      w1, #0x152
0x1002feeec: mov      x3, #-1
0x1002feef0: mov      x4, x25
0x1002feef4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002feef8: mov      x29, x29
0x1002feefc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fef00: mov      x24, x0
0x1002fef04: mov      x0, x25
0x1002fef08: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fef0c: mov      x21, x23
0x1002fef10: mov      x25, x24
0x1002fef14: b        #0x1002fee5c  ; -> _store_activation_record+0x218
0x1002fef18: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail
0x1002fef1c: pacibsp  
0x1002fef20: sub      sp, sp, #0x30
0x1002fef24: stp      x20, x19, [sp, #0x10]
0x1002fef28: stp      x29, x30, [sp, #0x20]
0x1002fef2c: add      x29, sp, #0x20
0x1002fef30: mov      x19, x1
0x1002fef34: str      xzr, [sp, #8]
0x1002fef38: add      x1, sp, #8
0x1002fef3c: bl       #0x1002f401c  ; -> _dealwith_activation
0x1002fef40: mov      x20, x0
0x1002fef44: ldr      x0, [sp, #8]
0x1002fef48: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fef4c: cbz      x19, #0x1002fef5c
0x1002fef50: tbnz     w20, #0, #0x1002fef5c
0x1002fef54: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002fef58: str      x0, [x19]
0x1002fef5c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fef60: mov      x0, x20
0x1002fef64: ldp      x29, x30, [sp, #0x20]
0x1002fef68: ldp      x20, x19, [sp, #0x10]
0x1002fef6c: add      sp, sp, #0x30
0x1002fef70: retab    
0x1002fef74: pacibsp  
0x1002fef78: sub      sp, sp, #0x120
0x1002fef7c: stp      x28, x27, [sp, #0xc0]
0x1002fef80: stp      x26, x25, [sp, #0xd0]
0x1002fef84: stp      x24, x23, [sp, #0xe0]
0x1002fef88: stp      x22, x21, [sp, #0xf0]
0x1002fef8c: stp      x20, x19, [sp, #0x100]
0x1002fef90: stp      x29, x30, [sp, #0x110]
0x1002fef94: add      x29, sp, #0x110
0x1002fef98: str      x3, [sp, #0x48]
0x1002fef9c: mov      x19, x2
0x1002fefa0: mov      x20, x1
0x1002fefa4: adrp     x8, #0x1003fb000
0x1002fefa8: ldr      x8, [x8, #0x4a8]
0x1002fefac: ldr      x8, [x8]
0x1002fefb0: stur     x8, [x29, #-0x60]
0x1002fefb4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fefb8: mov      x26, x0
0x1002fefbc: mov      x0, x20
0x1002fefc0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fefc4: mov      x20, x0
0x1002fefc8: mov      x0, x19
0x1002fefcc: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fefd0: stp      x0, x26, [sp, #0x60]
0x1002fefd4: cbz      x20, #0x1002ff380
0x1002fefd8: mov      x22, x0
0x1002fefdc: adrp     x8, #0x1003fb000
0x1002fefe0: ldr      x0, [x8, #0x160]
0x1002fefe4: bl       #0x10034ef1c  ; -> IMPORT _objc_alloc_init
0x1002fefe8: mov      x23, x0
0x1002fefec: cbz      x0, #0x1002ff3d8
0x1002feff0: cbz      x22, #0x1002ff000
0x1002feff4: mov      x0, x23
0x1002feff8: mov      x2, x22
0x1002feffc: bl       #0x10034f780  ; -> _objc_msgSend$addEntriesFromDictionary:
0x1002ff000: adrp     x8, #0x1003d1000
0x1002ff004: add      x8, x8, #0x6a8
0x1002ff008: ldr      x3, [x8]
0x1002ff00c: adrp     x25, #0x1003fb000
0x1002ff010: ldr      x25, [x25, #0x198]
0x1002ff014: mov      x0, x23
0x1002ff018: mov      x2, x25
0x1002ff01c: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002ff020: adrp     x8, #0x1003d1000
0x1002ff024: add      x8, x8, #0x6c0
0x1002ff028: ldr      x3, [x8]
0x1002ff02c: mov      x0, x23
0x1002ff030: mov      x2, x25
0x1002ff034: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002ff038: adrp     x8, #0x1003d1000
0x1002ff03c: add      x8, x8, #0x628
0x1002ff040: ldr      x2, [x8]
0x1002ff044: mov      x0, x20
0x1002ff048: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002ff04c: mov      x29, x29
0x1002ff050: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff054: mov      x19, x0
0x1002ff058: bl       #0x10033a108  ; -> _isNSDictionary
0x1002ff05c: mov      x29, x29
0x1002ff060: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff064: mov      x24, x0
0x1002ff068: mov      x0, x19
0x1002ff06c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ff070: cbz      x24, #0x1002ff414
0x1002ff074: str      xzr, [sp, #0x88]
0x1002ff078: add      x1, sp, #0x88
0x1002ff07c: mov      x0, x24
0x1002ff080: bl       #0x100323e34  ; -> _extract_account_token
0x1002ff084: mov      x29, x29
0x1002ff088: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff08c: mov      x21, x0
0x1002ff090: ldr      x0, [sp, #0x88]
0x1002ff094: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ff098: mov      x19, x0
0x1002ff09c: str      x21, [sp, #0x38]
0x1002ff0a0: cbz      x21, #0x1002ff44c
0x1002ff0a4: adrp     x8, #0x1003d1000
0x1002ff0a8: add      x8, x8, #0x990
0x1002ff0ac: ldr      x27, [x8]
0x1002ff0b0: mov      x0, x22
0x1002ff0b4: mov      x2, x27
0x1002ff0b8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002ff0bc: mov      x29, x29
0x1002ff0c0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff0c4: mov      x28, x0
0x1002ff0c8: bl       #0x100002480  ; -> _isNSString
0x1002ff0cc: mov      x29, x29
0x1002ff0d0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff0d4: mov      x22, x0
0x1002ff0d8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ff0dc: cbz      x22, #0x1002ff5c8
0x1002ff0e0: adrp     x8, #0x1003d1000
0x1002ff0e4: add      x8, x8, #0x9b0
0x1002ff0e8: ldr      x2, [x8]
0x1002ff0ec: ldr      x0, [sp, #0x38]
0x1002ff0f0: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002ff0f4: mov      x29, x29
0x1002ff0f8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff0fc: mov      x21, x0
0x1002ff100: bl       #0x100002480  ; -> _isNSString
0x1002ff104: mov      x29, x29
0x1002ff108: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff10c: mov      x22, x0
0x1002ff110: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ff114: cbz      x22, #0x1002ff614
0x1002ff118: mov      x0, x28
0x1002ff11c: str      x21, [sp, #0x30]
0x1002ff120: mov      x2, x21
0x1002ff124: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002ff128: tbz      w0, #0, #0x1002ff674
0x1002ff12c: mov      x0, x26
0x1002ff130: mov      x1, #0
0x1002ff134: mov      x2, x27
0x1002ff138: bl       #0x1002e1d78  ; -> _data_ark_remove
0x1002ff13c: str      x19, [sp, #0x80]
0x1002ff140: add      x3, sp, #0x80
0x1002ff144: mov      x0, x26
0x1002ff148: mov      x1, x24
0x1002ff14c: mov      x2, x23
0x1002ff150: bl       #0x100324014  ; -> _verify_activation_record_certificates
0x1002ff154: mov      x21, x0
0x1002ff158: ldr      x0, [sp, #0x80]
0x1002ff15c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ff160: mov      x22, x0
0x1002ff164: mov      x0, x19
0x1002ff168: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ff16c: cmp      x21, #1
0x1002ff170: b.ne     #0x1002ff6bc
0x1002ff174: adrp     x8, #0x1003d1000
0x1002ff178: add      x8, x8, #0xa20
0x1002ff17c: ldr      x2, [x8]
0x1002ff180: mov      x0, x24
0x1002ff184: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002ff188: mov      x29, x29
0x1002ff18c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff190: mov      x27, x0
0x1002ff194: bl       #0x10033a1f0  ; -> _isNSData
0x1002ff198: mov      x29, x29
0x1002ff19c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff1a0: mov      x19, x0
0x1002ff1a4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ff1a8: cbz      x19, #0x1002ff71c
0x1002ff1ac: str      x22, [sp, #0x58]
0x1002ff1b0: adrp     x8, #0x1003d1000
0x1002ff1b4: add      x8, x8, #0x668
0x1002ff1b8: ldr      x2, [x8]
0x1002ff1bc: mov      x0, x26
0x1002ff1c0: mov      x1, #0
0x1002ff1c4: bl       #0x1000020e0  ; -> _data_ark_copy
0x1002ff1c8: mov      x29, x29
0x1002ff1cc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff1d0: mov      x22, x0
0x1002ff1d4: bl       #0x100002480  ; -> _isNSString
0x1002ff1d8: mov      x29, x29
0x1002ff1dc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ff1e0: mov      x21, x0
0x1002ff1e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ff1e8: cbnz     x21, #0x1002ff20c
0x1002ff1ec: adrp     x8, #0x1003d1000
0x1002ff1f0: add      x8, x8, #0x340
0x1002ff1f4: ldr      x0, [x8]
0x1002ff1f8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ff1fc: mov      x21, x0
0x1002ff200: mov      x0, x22
0x1002ff204: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ff208: mov      x22, x21
0x1002ff20c: adrp     x8, #0x1003d1000
0x1002ff210: add      x8, x8, #0x348
0x1002ff214: ldr      x2, [x8]
0x1002ff218: mov      x0, x22
0x1002ff21c: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002ff220: ldp      x21, x19, [sp, #0x30]
0x1002ff224: tbz      w0, #0, #0x1002ff76c
0x1002ff228: str      x22, [sp, #0x18]
0x1002ff22c: str      x27, [sp, #0x28]
0x1002ff230: adrp     x8, #0x1003d1000
0x1002ff234: add      x8, x8, #0x540
0x1002ff238: ldr      x22, [x8]
0x1002ff23c: stp      x22, x25, [x29, #-0x70]
0x1002ff240: adrp     x8, #0x1003fb000
0x1002ff244: ldr      x0, [x8, #0x138]
0x1002ff248: sub      x2, x29, #0x68
0x1002ff24c: sub      x3, x29, #0x70
0x1002ff250: mov      w4, #1
0x1002ff254: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002ff258: mov      x29, x29
0x1002ff25c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
