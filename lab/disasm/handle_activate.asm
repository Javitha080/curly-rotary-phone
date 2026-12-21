# _handle_activate  0x1002fce30..0x1002feaa8  (0x1c78 bytes, 1822 insns)
0x1002fce30: pacibsp  
0x1002fce34: stp      x28, x27, [sp, #-0x60]!
0x1002fce38: stp      x26, x25, [sp, #0x10]
0x1002fce3c: stp      x24, x23, [sp, #0x20]
0x1002fce40: stp      x22, x21, [sp, #0x30]
0x1002fce44: stp      x20, x19, [sp, #0x40]
0x1002fce48: stp      x29, x30, [sp, #0x50]
0x1002fce4c: add      x29, sp, #0x50
0x1002fce50: sub      sp, sp, #0x1b0
0x1002fce54: str      x3, [sp, #0x40]
0x1002fce58: mov      x20, x2
0x1002fce5c: mov      x21, x1
0x1002fce60: adrp     x8, #0x1003fb000
0x1002fce64: ldr      x8, [x8, #0x4a8]
0x1002fce68: ldr      x8, [x8]
0x1002fce6c: stur     x8, [x29, #-0x60]
0x1002fce70: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fce74: mov      x19, x0
0x1002fce78: mov      x0, x21
0x1002fce7c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fce80: mov      x21, x0
0x1002fce84: mov      x0, x20
0x1002fce88: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fce8c: adrp     x25, #0x1003d1000
0x1002fce90: add      x25, x25, #0x668
0x1002fce94: stp      x0, x21, [sp, #0x70]
0x1002fce98: cbz      x19, #0x1002fcfb4
0x1002fce9c: cbz      x21, #0x1002fcfb4
0x1002fcea0: mov      x20, x0
0x1002fcea4: str      x19, [sp, #0x60]
0x1002fcea8: adrp     x8, #0x1003fb000
0x1002fceac: ldr      x0, [x8, #0x160]
0x1002fceb0: bl       #0x10034ef1c  ; -> IMPORT _objc_alloc_init
0x1002fceb4: mov      x27, x0
0x1002fceb8: cbz      x0, #0x1002fd028
0x1002fcebc: cbz      x20, #0x1002fcecc
0x1002fcec0: mov      x0, x27
0x1002fcec4: mov      x2, x20
0x1002fcec8: bl       #0x10034f780  ; -> _objc_msgSend$addEntriesFromDictionary:
0x1002fcecc: adrp     x8, #0x1003d1000
0x1002fced0: add      x8, x8, #0x618
0x1002fced4: ldr      x2, [x8]
0x1002fced8: mov      x0, x21
0x1002fcedc: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fcee0: mov      x29, x29
0x1002fcee4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcee8: mov      x24, x0
0x1002fceec: bl       #0x10033a108  ; -> _isNSDictionary
0x1002fcef0: mov      x29, x29
0x1002fcef4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcef8: mov      x20, x0
0x1002fcefc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fcf00: stp      x27, x24, [sp, #0xb0]
0x1002fcf04: cbz      x20, #0x1002fd084
0x1002fcf08: bl       #0x1002eca14  ; -> _is_internal_build
0x1002fcf0c: adrp     x26, #0x1003d1000
0x1002fcf10: add      x26, x26, #0x698
0x1002fcf14: cbz      w0, #0x1002fd0e4
0x1002fcf18: adrp     x8, #0x1003fb000
0x1002fcf1c: ldr      x0, [x8, #0x180]
0x1002fcf20: bl       #0x10034ef0c  ; -> IMPORT _objc_alloc
0x1002fcf24: mov      x20, x0
0x1002fcf28: adrp     x8, #0x1003d1000
0x1002fcf2c: add      x8, x8, #0xc68
0x1002fcf30: ldr      x2, [x8]
0x1002fcf34: bl       #0x100351620  ; -> _objc_msgSend$persistentDomainForName:
0x1002fcf38: mov      x29, x29
0x1002fcf3c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcf40: mov      x19, x0
0x1002fcf44: mov      x0, x20
0x1002fcf48: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fcf4c: ldr      x20, [x26]
0x1002fcf50: mov      x0, x19
0x1002fcf54: mov      x2, x20
0x1002fcf58: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fcf5c: mov      x29, x29
0x1002fcf60: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcf64: mov      x21, x0
0x1002fcf68: bl       #0x10000240c  ; -> _isNSNumber
0x1002fcf6c: mov      x29, x29
0x1002fcf70: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcf74: mov      x22, x0
0x1002fcf78: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fcf7c: mov      x0, x21
0x1002fcf80: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fcf84: cbz      x22, #0x1002fd0f4
0x1002fcf88: mov      x0, x19
0x1002fcf8c: mov      x2, x20
0x1002fcf90: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fcf94: mov      x29, x29
0x1002fcf98: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcf9c: mov      x21, x0
0x1002fcfa0: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002fcfa4: mov      x20, x0
0x1002fcfa8: mov      x0, x21
0x1002fcfac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fcfb0: b        #0x1002fd0f8  ; -> _handle_activate+0x2c8
0x1002fcfb4: adrp     x8, #0x1003d1000
0x1002fcfb8: add      x8, x8, #0x120
0x1002fcfbc: ldr      x2, [x8]
0x1002fcfc0: adrp     x0, #0x1003b8000
0x1002fcfc4: add      x0, x0, #0xdb2
0x1002fcfc8: adrp     x5, #0x1003ec000
0x1002fcfcc: add      x5, x5, #0xea8  ; STR 'Invalid input(s).'
0x1002fcfd0: mov      w1, #0xfb4
0x1002fcfd4: mov      x3, #-2
0x1002fcfd8: mov      x4, #0
0x1002fcfdc: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fcfe0: mov      x29, x29
0x1002fcfe4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcfe8: mov      x22, x0
0x1002fcfec: stp      xzr, xzr, [sp, #0xb0]
0x1002fcff0: stp      xzr, xzr, [sp, #0xa0]
0x1002fcff4: stp      xzr, xzr, [sp, #0x50]
0x1002fcff8: mov      x27, #0
0x1002fcffc: mov      x23, #0
0x1002fd000: mov      x28, #0
0x1002fd004: str      xzr, [sp, #0x68]
0x1002fd008: mov      x26, #0
0x1002fd00c: mov      x20, #0
0x1002fd010: mov      x24, #0
0x1002fd014: str      xzr, [sp, #0x98]
0x1002fd018: stp      xzr, xzr, [sp, #0x80]
0x1002fd01c: str      xzr, [sp, #0x90]
0x1002fd020: mov      x21, #0
0x1002fd024: b        #0x1002fd7b4  ; -> _handle_activate+0x984
0x1002fd028: adrp     x8, #0x1003d1000
0x1002fd02c: add      x8, x8, #0x120
0x1002fd030: ldr      x2, [x8]
0x1002fd034: adrp     x0, #0x1003b8000
0x1002fd038: add      x0, x0, #0xdb2
0x1002fd03c: adrp     x5, #0x1003ed000
0x1002fd040: add      x5, x5, #0x948  ; STR 'Failed to allocate dictionary.'
0x1002fd044: mov      w1, #0xfba
0x1002fd048: mov      x3, #-1
0x1002fd04c: mov      x4, #0
0x1002fd050: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd054: mov      x29, x29
0x1002fd058: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd05c: mov      x22, x0
0x1002fd060: stp      xzr, xzr, [sp, #0xb0]
0x1002fd064: stp      xzr, xzr, [sp, #0xa0]
0x1002fd068: stp      xzr, xzr, [sp, #0x50]
0x1002fd06c: mov      x23, #0
0x1002fd070: mov      x28, #0
0x1002fd074: str      xzr, [sp, #0x68]
0x1002fd078: mov      x26, #0
0x1002fd07c: mov      x20, #0
0x1002fd080: b        #0x1002fd0d8  ; -> _handle_activate+0x2a8
0x1002fd084: adrp     x8, #0x1003d1000
0x1002fd088: add      x8, x8, #0x120
0x1002fd08c: ldr      x2, [x8]
0x1002fd090: adrp     x0, #0x1003b8000
0x1002fd094: add      x0, x0, #0xdb2
0x1002fd098: adrp     x5, #0x1003f0000
0x1002fd09c: add      x5, x5, #0x248  ; STR 'Message does not contain a valid activation record.'
0x1002fd0a0: mov      w1, #0xfc4
0x1002fd0a4: mov      x3, #-2
0x1002fd0a8: mov      x4, #0
0x1002fd0ac: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd0b0: mov      x29, x29
0x1002fd0b4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd0b8: mov      x22, x0
0x1002fd0bc: stp      xzr, xzr, [sp, #0xa0]
0x1002fd0c0: stp      xzr, xzr, [sp, #0x50]
0x1002fd0c4: mov      x27, #0
0x1002fd0c8: mov      x23, #0
0x1002fd0cc: mov      x28, #0
0x1002fd0d0: str      xzr, [sp, #0x68]
0x1002fd0d4: mov      x26, #0
0x1002fd0d8: mov      x24, #0
0x1002fd0dc: str      xzr, [sp, #0x98]
0x1002fd0e0: b        #0x1002fd7a4  ; -> _handle_activate+0x974
0x1002fd0e4: str      xzr, [sp, #0x68]
0x1002fd0e8: str      xzr, [sp, #0x98]
0x1002fd0ec: mov      w20, #0
0x1002fd0f0: b        #0x1002fd160  ; -> _handle_activate+0x330
0x1002fd0f4: mov      w20, #0
0x1002fd0f8: adrp     x8, #0x1003d1000
0x1002fd0fc: add      x8, x8, #0x840
0x1002fd100: ldr      x21, [x8]
0x1002fd104: mov      x0, x19
0x1002fd108: mov      x2, x21
0x1002fd10c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fd110: mov      x29, x29
0x1002fd114: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd118: mov      x22, x0
0x1002fd11c: bl       #0x100002480  ; -> _isNSString
0x1002fd120: mov      x29, x29
0x1002fd124: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd128: mov      x23, x0
0x1002fd12c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd130: mov      x0, x22
0x1002fd134: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd138: str      x19, [sp, #0x68]
0x1002fd13c: cbz      x23, #0x1002fd15c
0x1002fd140: mov      x0, x19
0x1002fd144: mov      x2, x21
0x1002fd148: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fd14c: mov      x29, x29
0x1002fd150: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd154: str      x0, [sp, #0x98]
0x1002fd158: b        #0x1002fd160  ; -> _handle_activate+0x330
0x1002fd15c: str      xzr, [sp, #0x98]
0x1002fd160: adrp     x8, #0x1003d1000
0x1002fd164: add      x8, x8, #0x6a0
0x1002fd168: ldr      x21, [x8]
0x1002fd16c: mov      x0, x27
0x1002fd170: mov      x2, x21
0x1002fd174: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fd178: mov      x29, x29
0x1002fd17c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd180: mov      x22, x0
0x1002fd184: bl       #0x10000240c  ; -> _isNSNumber
0x1002fd188: mov      x29, x29
0x1002fd18c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd190: adrp     x28, #0x1003d1000
0x1002fd194: add      x28, x28, #0x6a8
0x1002fd198: adrp     x19, #0x1003d1000
0x1002fd19c: add      x19, x19, #0x6c0
0x1002fd1a0: cbz      x0, #0x1002fd348
0x1002fd1a4: mov      x23, x0
0x1002fd1a8: mov      x0, x27
0x1002fd1ac: mov      x2, x21
0x1002fd1b0: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fd1b4: mov      x29, x29
0x1002fd1b8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd1bc: mov      x24, x0
0x1002fd1c0: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002fd1c4: mov      x25, x0
0x1002fd1c8: mov      x0, x24
0x1002fd1cc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd1d0: mov      x0, x23
0x1002fd1d4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd1d8: mov      x0, x22
0x1002fd1dc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd1e0: ldr      x23, [x26]
0x1002fd1e4: cbz      w25, #0x1002fd358
0x1002fd1e8: adrp     x2, #0x1003fb000
0x1002fd1ec: ldr      x2, [x2, #0x190]
0x1002fd1f0: mov      x0, x27
0x1002fd1f4: mov      x3, x23
0x1002fd1f8: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd1fc: ldr      x3, [x28]
0x1002fd200: adrp     x22, #0x1003fb000
0x1002fd204: ldr      x22, [x22, #0x198]
0x1002fd208: mov      x0, x27
0x1002fd20c: mov      x2, x22
0x1002fd210: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd214: ldr      x3, [x19]
0x1002fd218: mov      x0, x27
0x1002fd21c: mov      x2, x22
0x1002fd220: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd224: stur     xzr, [x29, #-0x98]
0x1002fd228: sub      x3, x29, #0x98
0x1002fd22c: ldr      x0, [sp, #0x60]
0x1002fd230: ldr      x1, [sp, #0xb8]
0x1002fd234: mov      x2, x27
0x1002fd238: bl       #0x100325068  ; -> _verify_activation_record
0x1002fd23c: mov      x24, x0
0x1002fd240: ldur     x0, [x29, #-0x98]
0x1002fd244: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fd248: mov      x22, x0
0x1002fd24c: cmp      x24, #2
0x1002fd250: b.eq     #0x1002fd45c
0x1002fd254: adrp     x8, #0x1003d1000
0x1002fd258: add      x8, x8, #0x120
0x1002fd25c: ldr      x24, [x8]
0x1002fd260: adrp     x0, #0x1003b8000
0x1002fd264: add      x0, x0, #0xdb2
0x1002fd268: adrp     x5, #0x1003f0000
0x1002fd26c: add      x5, x5, #0x268  ; STR 'Failed to validate activation record with factory certificates.'
0x1002fd270: mov      w1, #0xfe0
0x1002fd274: mov      x2, x24
0x1002fd278: mov      x3, #-1
0x1002fd27c: mov      x4, x22
0x1002fd280: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd284: mov      x29, x29
0x1002fd288: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd28c: mov      x25, x0
0x1002fd290: mov      x0, x22
0x1002fd294: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd298: bl       #0x1002eca14  ; -> _is_internal_build
0x1002fd29c: cbz      w0, #0x1002fd458
0x1002fd2a0: bl       #0x100323940  ; -> _is_virtual_machine
0x1002fd2a4: cbz      w0, #0x1002fd458
0x1002fd2a8: adrp     x2, #0x1003fb000
0x1002fd2ac: ldr      x2, [x2, #0x190]
0x1002fd2b0: mov      x0, x27
0x1002fd2b4: mov      x3, x21
0x1002fd2b8: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd2bc: adrp     x8, #0x1003fb000
0x1002fd2c0: ldr      x0, [x8, #0x240]
0x1002fd2c4: mov      x2, x20
0x1002fd2c8: bl       #0x1003513e0  ; -> _objc_msgSend$numberWithBool:
0x1002fd2cc: mov      x29, x29
0x1002fd2d0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd2d4: mov      x20, x0
0x1002fd2d8: mov      x0, x27
0x1002fd2dc: mov      x2, x20
0x1002fd2e0: mov      x3, x23
0x1002fd2e4: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd2e8: mov      x0, x20
0x1002fd2ec: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd2f0: stur     x25, [x29, #-0xa0]
0x1002fd2f4: sub      x3, x29, #0xa0
0x1002fd2f8: ldr      x0, [sp, #0x60]
0x1002fd2fc: ldr      x1, [sp, #0xb8]
0x1002fd300: mov      x2, x27
0x1002fd304: bl       #0x100325068  ; -> _verify_activation_record
0x1002fd308: mov      x21, x0
0x1002fd30c: ldur     x0, [x29, #-0xa0]
0x1002fd310: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fd314: mov      x20, x0
0x1002fd318: mov      x0, x25
0x1002fd31c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd320: cmp      x21, #1
0x1002fd324: b.ne     #0x1002fe2c4
0x1002fd328: mov      x0, x20
0x1002fd32c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd330: mov      x21, #0
0x1002fd334: mov      w27, #0
0x1002fd338: ldr      x24, [sp, #0xb8]
0x1002fd33c: adrp     x25, #0x1003d1000
0x1002fd340: add      x25, x25, #0x668
0x1002fd344: b        #0x1002fd4a0  ; -> _handle_activate+0x670
0x1002fd348: mov      x0, x22
0x1002fd34c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd350: ldr      x23, [x26]
0x1002fd354: b        #0x1002fd364  ; -> _handle_activate+0x534
0x1002fd358: ldr      x24, [sp, #0xb8]
0x1002fd35c: adrp     x25, #0x1003d1000
0x1002fd360: add      x25, x25, #0x668
0x1002fd364: adrp     x2, #0x1003fb000
0x1002fd368: ldr      x2, [x2, #0x190]
0x1002fd36c: ldr      x22, [sp, #0xb0]
0x1002fd370: mov      x0, x22
0x1002fd374: mov      x3, x21
0x1002fd378: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd37c: adrp     x8, #0x1003fb000
0x1002fd380: ldr      x0, [x8, #0x240]
0x1002fd384: mov      x2, x20
0x1002fd388: bl       #0x1003513e0  ; -> _objc_msgSend$numberWithBool:
0x1002fd38c: mov      x29, x29
0x1002fd390: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd394: mov      x20, x0
0x1002fd398: mov      x0, x22
0x1002fd39c: mov      x2, x20
0x1002fd3a0: mov      x3, x23
0x1002fd3a4: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd3a8: mov      x0, x20
0x1002fd3ac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd3b0: ldr      x3, [x28]
0x1002fd3b4: adrp     x20, #0x1003fb000
0x1002fd3b8: ldr      x20, [x20, #0x198]
0x1002fd3bc: mov      x0, x22
0x1002fd3c0: mov      x2, x20
0x1002fd3c4: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd3c8: ldr      x3, [x19]
0x1002fd3cc: mov      x0, x22
0x1002fd3d0: mov      x2, x20
0x1002fd3d4: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd3d8: stur     xzr, [x29, #-0xa8]
0x1002fd3dc: sub      x3, x29, #0xa8
0x1002fd3e0: ldr      x0, [sp, #0x60]
0x1002fd3e4: mov      x1, x24
0x1002fd3e8: mov      x2, x22
0x1002fd3ec: bl       #0x100325068  ; -> _verify_activation_record
0x1002fd3f0: mov      x20, x0
0x1002fd3f4: ldur     x0, [x29, #-0xa8]
0x1002fd3f8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fd3fc: mov      x21, x0
0x1002fd400: sub      x8, x20, #1
0x1002fd404: cmp      x8, #2
0x1002fd408: b.hs     #0x1002fd418
0x1002fd40c: cmp      x20, #2
0x1002fd410: cset     w27, eq
0x1002fd414: b        #0x1002fd4a0  ; -> _handle_activate+0x670
0x1002fd418: adrp     x8, #0x1003d1000
0x1002fd41c: add      x8, x8, #0x120
0x1002fd420: ldr      x2, [x8]
0x1002fd424: adrp     x0, #0x1003b8000
0x1002fd428: add      x0, x0, #0xdb2
0x1002fd42c: adrp     x5, #0x1003f0000
0x1002fd430: add      x5, x5, #0x288  ; STR 'Failed to validate activation record with production certificates.'
0x1002fd434: mov      w1, #0x1001
0x1002fd438: mov      x3, #-1
0x1002fd43c: mov      x4, x21
0x1002fd440: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd444: mov      x29, x29
0x1002fd448: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd44c: mov      x22, x0
0x1002fd450: mov      x0, x21
0x1002fd454: b        #0x1002fd780  ; -> _handle_activate+0x950
0x1002fd458: mov      x22, x25
0x1002fd45c: mov      x21, #0
0x1002fd460: adrp     x25, #0x1003d1000
0x1002fd464: add      x25, x25, #0x668
0x1002fd468: cbz      x22, #0x1002fd498
0x1002fd46c: stp      x21, x21, [sp, #0x50]
0x1002fd470: stp      x21, x21, [sp, #0xa0]
0x1002fd474: mov      x27, x21
0x1002fd478: mov      x23, x21
0x1002fd47c: mov      x28, x21
0x1002fd480: mov      x26, x21
0x1002fd484: mov      x20, x21
0x1002fd488: mov      x24, x21
0x1002fd48c: stp      x21, x21, [sp, #0x80]
0x1002fd490: str      x21, [sp, #0x90]
0x1002fd494: b        #0x1002fd7b0  ; -> _handle_activate+0x980
0x1002fd498: mov      w27, #1
0x1002fd49c: ldr      x24, [sp, #0xb8]
0x1002fd4a0: stur     x21, [x29, #-0xb0]
0x1002fd4a4: sub      x1, x29, #0xb0
0x1002fd4a8: mov      x0, x24
0x1002fd4ac: bl       #0x100323e34  ; -> _extract_account_token
0x1002fd4b0: mov      x29, x29
0x1002fd4b4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd4b8: mov      x19, x0
0x1002fd4bc: ldur     x0, [x29, #-0xb0]
0x1002fd4c0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fd4c4: mov      x20, x0
0x1002fd4c8: mov      x0, x21
0x1002fd4cc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd4d0: cbz      x19, #0x1002fd744
0x1002fd4d4: ldr      x0, [sp, #0x60]
0x1002fd4d8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fd4dc: str      x0, [sp, #0x30]
0x1002fd4e0: mov      x0, x24
0x1002fd4e4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fd4e8: mov      x23, x0
0x1002fd4ec: str      x0, [sp, #0xb8]
0x1002fd4f0: str      x19, [sp, #0xa8]
0x1002fd4f4: str      w27, [sp, #0x4c]
0x1002fd4f8: cbz      x0, #0x1002fd958
0x1002fd4fc: adrp     x8, #0x1003d1000
0x1002fd500: add      x8, x8, #0xa78
0x1002fd504: ldr      x26, [x8]
0x1002fd508: mov      x0, x23
0x1002fd50c: mov      x2, x26
0x1002fd510: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fd514: mov      x29, x29
0x1002fd518: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd51c: mov      x22, x0
0x1002fd520: bl       #0x10033a17c  ; -> _isNSArray
0x1002fd524: mov      x29, x29
0x1002fd528: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd52c: mov      x21, x0
0x1002fd530: mov      x0, x22
0x1002fd534: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd538: adrp     x8, #0x1003d1000
0x1002fd53c: add      x8, x8, #0xc40
0x1002fd540: ldr      x28, [x8]
0x1002fd544: mov      x0, x23
0x1002fd548: mov      x2, x28
0x1002fd54c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fd550: mov      x29, x29
0x1002fd554: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd558: mov      x23, x0
0x1002fd55c: bl       #0x10033a1f0  ; -> _isNSData
0x1002fd560: mov      x29, x29
0x1002fd564: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd568: mov      x22, x0
0x1002fd56c: mov      x0, x23
0x1002fd570: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd574: orr      x8, x21, x22
0x1002fd578: cbz      x8, #0x1002fd9a0
0x1002fd57c: bl       #0x100311850  ; -> _copy_regulatory_images_directory_path
0x1002fd580: mov      x29, x29
0x1002fd584: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd588: mov      x27, x0
0x1002fd58c: cbz      x0, #0x1002fd9c4
0x1002fd590: adrp     x8, #0x1003fb000
0x1002fd594: ldr      x0, [x8, #0x220]
0x1002fd598: bl       #0x1003503e0  ; -> _objc_msgSend$defaultManager
0x1002fd59c: mov      x29, x29
0x1002fd5a0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd5a4: mov      x23, x0
0x1002fd5a8: adrp     x8, #0x1003fb000
0x1002fd5ac: ldr      x8, [x8, #0x1d0]
0x1002fd5b0: ldr      x9, [x8]
0x1002fd5b4: adrp     x8, #0x1003f9000
0x1002fd5b8: add      x8, x8, #0xe08
0x1002fd5bc: stp      x9, x8, [x29, #-0x70]
0x1002fd5c0: adrp     x8, #0x1003fb000
0x1002fd5c4: ldr      x0, [x8, #0x138]
0x1002fd5c8: sub      x2, x29, #0x68
0x1002fd5cc: sub      x3, x29, #0x70
0x1002fd5d0: mov      w4, #1
0x1002fd5d4: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002fd5d8: mov      x29, x29
0x1002fd5dc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd5e0: mov      x24, x0
0x1002fd5e4: stur     xzr, [x29, #-0x88]
0x1002fd5e8: sub      x5, x29, #0x88
0x1002fd5ec: mov      x0, x23
0x1002fd5f0: mov      x2, x27
0x1002fd5f4: mov      w3, #1
0x1002fd5f8: mov      x4, x24
0x1002fd5fc: bl       #0x100350080  ; -> _objc_msgSend$createDirectoryAtPath:withIntermediateDirectories:attributes:error:
0x1002fd600: mov      x25, x0
0x1002fd604: ldur     x0, [x29, #-0x88]
0x1002fd608: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fd60c: mov      x19, x0
0x1002fd610: mov      x0, x24
0x1002fd614: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd618: mov      x0, x23
0x1002fd61c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd620: tbz      w25, #0, #0x1002fda00
0x1002fd624: adrp     x2, #0x1003ef000
0x1002fd628: add      x2, x2, #0x7c8  ; STR 'regulatory_images.plist'
0x1002fd62c: mov      x0, x27
0x1002fd630: bl       #0x100352380  ; -> _objc_msgSend$stringByAppendingPathComponent:
0x1002fd634: mov      x29, x29
0x1002fd638: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd63c: mov      x24, x0
0x1002fd640: mov      x0, x27
0x1002fd644: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd648: adrp     x8, #0x1003fb000
0x1002fd64c: ldr      x0, [x8, #0x160]
0x1002fd650: bl       #0x10034ef1c  ; -> IMPORT _objc_alloc_init
0x1002fd654: mov      x23, x0
0x1002fd658: cbz      x0, #0x1002fe434
0x1002fd65c: adrp     x8, #0x1003fb000
0x1002fd660: ldr      x0, [x8, #0x40]
0x1002fd664: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002fd668: mov      x29, x29
0x1002fd66c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd670: mov      x27, x0
0x1002fd674: adrp     x2, #0x1003ed000
0x1002fd678: add      x2, x2, #0x748  ; STR 'ProductVersion'
0x1002fd67c: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002fd680: mov      x25, x0
0x1002fd684: mov      x0, x27
0x1002fd688: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd68c: cbz      x25, #0x1002fe47c
0x1002fd690: adrp     x3, #0x1003ed000
0x1002fd694: add      x3, x3, #0x748  ; STR 'ProductVersion'
0x1002fd698: mov      x0, x23
0x1002fd69c: mov      x2, x25
0x1002fd6a0: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd6a4: cbz      x21, #0x1002fd6b8
0x1002fd6a8: mov      x0, x23
0x1002fd6ac: mov      x2, x21
0x1002fd6b0: mov      x3, x26
0x1002fd6b4: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd6b8: ldr      w27, [sp, #0x4c]
0x1002fd6bc: cbz      x22, #0x1002fd6d0
0x1002fd6c0: mov      x0, x23
0x1002fd6c4: mov      x2, x22
0x1002fd6c8: mov      x3, x28
0x1002fd6cc: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd6d0: stur     x19, [x29, #-0x90]
0x1002fd6d4: sub      x2, x29, #0x90
0x1002fd6d8: mov      x0, x24
0x1002fd6dc: mov      x1, x23
0x1002fd6e0: bl       #0x10033a62c  ; -> _store_dict
0x1002fd6e4: mov      x26, x0
0x1002fd6e8: ldur     x0, [x29, #-0x90]
0x1002fd6ec: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fd6f0: mov      x28, x0
0x1002fd6f4: mov      x0, x19
0x1002fd6f8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd6fc: tbnz     w26, #0, #0x1002fd9b8
0x1002fd700: adrp     x8, #0x1003d1000
0x1002fd704: add      x8, x8, #0x120
0x1002fd708: ldr      x2, [x8]
0x1002fd70c: str      x24, [sp]
0x1002fd710: adrp     x0, #0x1003ba000
0x1002fd714: add      x0, x0, #0x148
0x1002fd718: adrp     x5, #0x1003f1000
0x1002fd71c: add      x5, x5, #0x148  ; STR 'Failed to store regulatory images at %@.'
0x1002fd720: mov      w1, #0x128
0x1002fd724: mov      x3, #-1
0x1002fd728: mov      x4, x28
0x1002fd72c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd730: mov      x29, x29
0x1002fd734: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd738: mov      x26, x0
0x1002fd73c: mov      x0, x28
0x1002fd740: b        #0x1002fe4b8  ; -> _handle_activate+0x1688
0x1002fd744: adrp     x8, #0x1003d1000
0x1002fd748: add      x8, x8, #0x120
0x1002fd74c: ldr      x2, [x8]
0x1002fd750: adrp     x0, #0x1003b8000
0x1002fd754: add      x0, x0, #0xdb2
0x1002fd758: adrp     x5, #0x1003f0000
0x1002fd75c: add      x5, x5, #0x2a8  ; STR 'Failed to retrieve account token.'
0x1002fd760: mov      w1, #0x100d
0x1002fd764: mov      x3, #-1
0x1002fd768: mov      x4, x20
0x1002fd76c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd770: mov      x29, x29
0x1002fd774: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd778: mov      x22, x0
0x1002fd77c: mov      x0, x20
0x1002fd780: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd784: stp      xzr, xzr, [sp, #0xa0]
0x1002fd788: stp      xzr, xzr, [sp, #0x50]
0x1002fd78c: mov      x27, #0
0x1002fd790: mov      x23, #0
0x1002fd794: mov      x28, #0
0x1002fd798: mov      x26, #0
0x1002fd79c: mov      x20, #0
0x1002fd7a0: mov      x24, #0
0x1002fd7a4: stp      xzr, xzr, [sp, #0x80]
0x1002fd7a8: str      xzr, [sp, #0x90]
0x1002fd7ac: mov      x21, #0
0x1002fd7b0: ldr      x19, [sp, #0x60]
0x1002fd7b4: mov      x0, x19
0x1002fd7b8: mov      w1, #1
0x1002fd7bc: bl       #0x1002fc178  ; -> _handle_deactivate
0x1002fd7c0: ldr      x8, [sp, #0x40]
0x1002fd7c4: str      x22, [sp, #0x60]
0x1002fd7c8: cbz      x8, #0x1002fd81c
0x1002fd7cc: mov      x0, x22
0x1002fd7d0: str      x24, [sp, #0x38]
0x1002fd7d4: mov      x24, x20
0x1002fd7d8: mov      x20, x23
0x1002fd7dc: mov      x23, x26
0x1002fd7e0: mov      x26, x28
0x1002fd7e4: mov      x28, x27
0x1002fd7e8: mov      x27, x25
0x1002fd7ec: mov      x25, x8
0x1002fd7f0: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002fd7f4: str      wzr, [sp, #0x4c]
0x1002fd7f8: str      x22, [x25]
0x1002fd7fc: mov      x25, x27
0x1002fd800: mov      x27, x28
0x1002fd804: mov      x28, x26
0x1002fd808: mov      x26, x23
0x1002fd80c: mov      x23, x20
0x1002fd810: mov      x20, x24
0x1002fd814: ldr      x24, [sp, #0x38]
0x1002fd818: b        #0x1002fd820  ; -> _handle_activate+0x9f0
0x1002fd81c: str      wzr, [sp, #0x4c]
0x1002fd820: ldr      x22, [sp, #0x50]
0x1002fd824: ldr      x2, [x25]
0x1002fd828: mov      x25, x19
0x1002fd82c: mov      x0, x19
0x1002fd830: mov      x1, #0
0x1002fd834: bl       #0x1000020e0  ; -> _data_ark_copy
0x1002fd838: mov      x29, x29
0x1002fd83c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd840: mov      x19, x0
0x1002fd844: adrp     x0, #0x1003b8000
0x1002fd848: add      x0, x0, #0xdb2
0x1002fd84c: str      x19, [sp]
0x1002fd850: adrp     x2, #0x1003f0000
0x1002fd854: add      x2, x2, #0x1e8  ; STR 'Activation State: %@'
0x1002fd858: mov      w1, #0
0x1002fd85c: bl       #0x1002d7aec  ; -> _maLog
0x1002fd860: mov      x0, x19
0x1002fd864: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd868: cbz      x21, #0x1002fd874
0x1002fd86c: mov      x0, x21
0x1002fd870: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002fd874: ldr      x0, [sp, #0x88]
0x1002fd878: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd87c: ldr      x0, [sp, #0x90]
0x1002fd880: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd884: ldr      x0, [sp, #0x80]
0x1002fd888: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd88c: ldr      x0, [sp, #0x98]
0x1002fd890: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd894: mov      x0, x24
0x1002fd898: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd89c: mov      x0, x20
0x1002fd8a0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8a4: ldr      x0, [sp, #0xb0]
0x1002fd8a8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8ac: mov      x0, x26
0x1002fd8b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8b4: ldr      x0, [sp, #0x68]
0x1002fd8b8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8bc: ldr      x0, [sp, #0x60]
0x1002fd8c0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8c4: mov      x0, x28
0x1002fd8c8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8cc: mov      x0, x23
0x1002fd8d0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8d4: mov      x0, x27
0x1002fd8d8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8dc: mov      x0, x22
0x1002fd8e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8e4: ldr      x0, [sp, #0xa0]
0x1002fd8e8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8ec: ldr      x0, [sp, #0x58]
0x1002fd8f0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8f4: ldr      x0, [sp, #0xa8]
0x1002fd8f8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8fc: ldr      x0, [sp, #0xb8]
0x1002fd900: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd904: ldr      x0, [sp, #0x70]
0x1002fd908: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd90c: ldr      x0, [sp, #0x78]
0x1002fd910: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd914: mov      x0, x25
0x1002fd918: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd91c: ldur     x8, [x29, #-0x60]
0x1002fd920: adrp     x9, #0x1003fb000
0x1002fd924: ldr      x9, [x9, #0x4a8]
0x1002fd928: ldr      x9, [x9]
0x1002fd92c: cmp      x9, x8
0x1002fd930: b.ne     #0x1002feaa4
0x1002fd934: ldr      w0, [sp, #0x4c]
0x1002fd938: add      sp, sp, #0x1b0
0x1002fd93c: ldp      x29, x30, [sp, #0x50]
0x1002fd940: ldp      x20, x19, [sp, #0x40]
0x1002fd944: ldp      x22, x21, [sp, #0x30]
0x1002fd948: ldp      x24, x23, [sp, #0x20]
0x1002fd94c: ldp      x26, x25, [sp, #0x10]
0x1002fd950: ldp      x28, x27, [sp], #0x60
0x1002fd954: retab    
0x1002fd958: adrp     x8, #0x1003d1000
0x1002fd95c: add      x8, x8, #0x120
0x1002fd960: ldr      x2, [x8]
0x1002fd964: adrp     x0, #0x1003ba000
0x1002fd968: add      x0, x0, #0x148
0x1002fd96c: adrp     x5, #0x1003ec000
0x1002fd970: add      x5, x5, #0x608  ; STR 'Invalid input.'
0x1002fd974: mov      w1, #0xfc
0x1002fd978: mov      x3, #-1
0x1002fd97c: mov      x4, #0
0x1002fd980: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd984: mov      x29, x29
0x1002fd988: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd98c: mov      x26, x0
0x1002fd990: mov      x27, #0
0x1002fd994: mov      x21, #0
0x1002fd998: mov      x22, #0
0x1002fd99c: b        #0x1002fda48  ; -> _handle_activate+0xc18
0x1002fd9a0: mov      x28, #0
0x1002fd9a4: mov      x25, #0
0x1002fd9a8: mov      x22, #0
0x1002fd9ac: mov      x21, #0
0x1002fd9b0: mov      x23, #0
0x1002fd9b4: mov      x24, #0
0x1002fd9b8: mov      w19, #1
0x1002fd9bc: mov      x26, x20
0x1002fd9c0: b        #0x1002fda64  ; -> _handle_activate+0xc34
0x1002fd9c4: adrp     x8, #0x1003d1000
0x1002fd9c8: add      x8, x8, #0x120
0x1002fd9cc: ldr      x2, [x8]
0x1002fd9d0: adrp     x0, #0x1003ba000
0x1002fd9d4: add      x0, x0, #0x148
0x1002fd9d8: adrp     x5, #0x1003f1000
0x1002fd9dc: add      x5, x5, #0x128  ; STR 'Failed to retrieve regulatory images path.'
0x1002fd9e0: mov      w1, #0x106
0x1002fd9e4: mov      x3, #-1
0x1002fd9e8: mov      x4, #0
0x1002fd9ec: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd9f0: mov      x29, x29
0x1002fd9f4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd9f8: mov      x26, x0
0x1002fd9fc: b        #0x1002fda44  ; -> _handle_activate+0xc14
0x1002fda00: adrp     x8, #0x1003d1000
0x1002fda04: add      x8, x8, #0x120
0x1002fda08: ldr      x2, [x8]
0x1002fda0c: str      x27, [sp]
0x1002fda10: adrp     x0, #0x1003ba000
0x1002fda14: add      x0, x0, #0x148
0x1002fda18: adrp     x5, #0x1003ec000
0x1002fda1c: add      x5, x5, #0xa48  ; STR 'Failed to create %@.'
0x1002fda20: mov      w1, #0x10b
0x1002fda24: mov      x3, #-1
0x1002fda28: mov      x4, x19
0x1002fda2c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fda30: mov      x29, x29
0x1002fda34: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fda38: mov      x26, x0
0x1002fda3c: mov      x0, x19
0x1002fda40: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda44: mov      x23, #0
0x1002fda48: mov      x25, #0
0x1002fda4c: mov      x0, x26
0x1002fda50: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002fda54: mov      w19, #0
0x1002fda58: mov      x28, x26
0x1002fda5c: mov      x24, x27
0x1002fda60: ldr      w27, [sp, #0x4c]
0x1002fda64: mov      x0, x28
0x1002fda68: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda6c: mov      x0, x25
0x1002fda70: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda74: mov      x0, x22
0x1002fda78: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda7c: mov      x0, x21
0x1002fda80: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda84: mov      x0, x23
0x1002fda88: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda8c: mov      x0, x24
0x1002fda90: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda94: ldr      x24, [sp, #0xb8]
0x1002fda98: mov      x0, x24
0x1002fda9c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdaa0: ldr      x23, [sp, #0x30]
0x1002fdaa4: mov      x0, x23
0x1002fdaa8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdaac: mov      x0, x26
0x1002fdab0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdab4: mov      x22, x0
0x1002fdab8: mov      x0, x20
0x1002fdabc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdac0: tbz      w19, #0, #0x1002fdb6c
0x1002fdac4: adrp     x8, #0x1003d1000
0x1002fdac8: add      x8, x8, #0x350
0x1002fdacc: ldr      x20, [x8]
0x1002fdad0: adrp     x8, #0x1003d1000
0x1002fdad4: add      x8, x8, #0x348
0x1002fdad8: ldr      x8, [x8]
0x1002fdadc: cmp      w27, #0
0x1002fdae0: csel     x0, x20, x8, ne
0x1002fdae4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdae8: mov      x26, x0
0x1002fdaec: mov      x2, x20
0x1002fdaf0: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002fdaf4: str      x26, [sp, #0xa0]
0x1002fdaf8: cbz      w0, #0x1002fdbdc
0x1002fdafc: bl       #0x1002ec93c  ; -> _is_product_cellular
0x1002fdb00: cbz      w0, #0x1002fdfbc
0x1002fdb04: adrp     x8, #0x1003d1000
0x1002fdb08: add      x8, x8, #0xa68
0x1002fdb0c: ldr      x2, [x8]
0x1002fdb10: mov      x0, x23
0x1002fdb14: mov      x1, #0
0x1002fdb18: mov      x3, x24
0x1002fdb1c: mov      w4, #0
0x1002fdb20: bl       #0x1002e1788  ; -> _data_ark_set
0x1002fdb24: stur     x22, [x29, #-0xb8]
0x1002fdb28: sub      x3, x29, #0xb8
0x1002fdb2c: mov      x0, x23
0x1002fdb30: ldr      x1, [sp, #0xa8]
0x1002fdb34: mov      x2, x26
0x1002fdb38: bl       #0x1002dd9e0  ; -> _deliver_baseband_ticket
0x1002fdb3c: mov      x21, x0
0x1002fdb40: ldur     x0, [x29, #-0xb8]
0x1002fdb44: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdb48: mov      x20, x0
0x1002fdb4c: mov      x0, x22
0x1002fdb50: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdb54: ldr      x19, [sp, #0x60]
0x1002fdb58: adrp     x25, #0x1003d1000
0x1002fdb5c: add      x25, x25, #0x668
0x1002fdb60: tbz      w21, #0, #0x1002fe33c
0x1002fdb64: mov      x22, x20
0x1002fdb68: b        #0x1002fdfc8  ; -> _handle_activate+0x1198
0x1002fdb6c: adrp     x8, #0x1003d1000
0x1002fdb70: add      x8, x8, #0x120
0x1002fdb74: ldr      x2, [x8]
0x1002fdb78: adrp     x0, #0x1003b8000
0x1002fdb7c: add      x0, x0, #0xdb2
0x1002fdb80: adrp     x5, #0x1003f0000
0x1002fdb84: add      x5, x5, #0x2c8  ; STR 'Failed to store regulatory images.'
0x1002fdb88: mov      w1, #0x1013
0x1002fdb8c: mov      x3, #-1
0x1002fdb90: mov      x4, x22
0x1002fdb94: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fdb98: mov      x29, x29
0x1002fdb9c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdba0: mov      x21, x0
0x1002fdba4: mov      x0, x22
0x1002fdba8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdbac: stp      xzr, xzr, [sp, #0x50]
0x1002fdbb0: str      xzr, [sp, #0xa0]
0x1002fdbb4: mov      x27, #0
0x1002fdbb8: mov      x23, #0
0x1002fdbbc: mov      x28, #0
0x1002fdbc0: mov      x26, #0
0x1002fdbc4: mov      x20, #0
0x1002fdbc8: mov      x24, #0
0x1002fdbcc: stp      xzr, xzr, [sp, #0x80]
0x1002fdbd0: str      xzr, [sp, #0x90]
0x1002fdbd4: mov      x22, x21
0x1002fdbd8: b        #0x1002fe328  ; -> _handle_activate+0x14f8
0x1002fdbdc: stur     x22, [x29, #-0xe8]
0x1002fdbe0: sub      x1, x29, #0xe8
0x1002fdbe4: mov      x0, x24
0x1002fdbe8: bl       #0x1002f0120  ; -> _send_activation_record_to_mc
0x1002fdbec: mov      x20, x0
0x1002fdbf0: ldur     x0, [x29, #-0xe8]
0x1002fdbf4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdbf8: mov      x21, x0
0x1002fdbfc: mov      x0, x22
0x1002fdc00: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdc04: tbz      w20, #0, #0x1002fe22c
0x1002fdc08: stur     x21, [x29, #-0xf0]
0x1002fdc0c: sub      x1, x29, #0xf0
0x1002fdc10: mov      x0, x24
0x1002fdc14: bl       #0x1002f02c4  ; -> _store_software_update_configuration_flags
0x1002fdc18: mov      x22, x0
0x1002fdc1c: ldur     x0, [x29, #-0xf0]
0x1002fdc20: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdc24: mov      x20, x0
0x1002fdc28: mov      x0, x21
0x1002fdc2c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdc30: ldr      x19, [sp, #0x60]
0x1002fdc34: adrp     x25, #0x1003d1000
0x1002fdc38: add      x25, x25, #0x668
0x1002fdc3c: tbz      w22, #0, #0x1002fe2a0
0x1002fdc40: bl       #0x1002ec93c  ; -> _is_product_cellular
0x1002fdc44: cbz      w0, #0x1002fdc80
0x1002fdc48: stur     x20, [x29, #-0xf8]
0x1002fdc4c: sub      x3, x29, #0xf8
0x1002fdc50: mov      x0, x23
0x1002fdc54: ldr      x1, [sp, #0xa8]
0x1002fdc58: mov      x2, x26
0x1002fdc5c: bl       #0x1002dd9e0  ; -> _deliver_baseband_ticket
0x1002fdc60: mov      x22, x0
0x1002fdc64: ldur     x0, [x29, #-0xf8]
0x1002fdc68: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdc6c: mov      x21, x0
0x1002fdc70: mov      x0, x20
0x1002fdc74: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdc78: tbz      w22, #0, #0x1002fe4f0
0x1002fdc7c: mov      x20, x21
0x1002fdc80: bl       #0x1002ec984  ; -> _is_product_audio_accessory
0x1002fdc84: tbnz     w0, #0, #0x1002fdcb8
0x1002fdc88: bl       #0x1002feb64  ; -> _getMSDKManagedDeviceClass
0x1002fdc8c: cbz      x0, #0x1002fe4c4
0x1002fdc90: bl       #0x1002feb64  ; -> _getMSDKManagedDeviceClass
0x1002fdc94: bl       #0x1003521a0  ; -> _objc_msgSend$sharedInstance
0x1002fdc98: mov      x29, x29
0x1002fdc9c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdca0: mov      x21, x0
0x1002fdca4: bl       #0x10034fb40  ; -> _objc_msgSend$clearOwnershipWarning
0x1002fdca8: mov      x22, x0
0x1002fdcac: mov      x0, x21
0x1002fdcb0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdcb4: tbz      w22, #0, #0x1002fe4c4
0x1002fdcb8: adrp     x8, #0x1003d1000
0x1002fdcbc: add      x8, x8, #0xa20
0x1002fdcc0: ldr      x2, [x8]
0x1002fdcc4: mov      x0, x24
0x1002fdcc8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fdccc: mov      x29, x29
0x1002fdcd0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdcd4: mov      x21, x0
0x1002fdcd8: bl       #0x10033a1f0  ; -> _isNSData
0x1002fdcdc: mov      x29, x29
0x1002fdce0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdce4: mov      x27, x0
0x1002fdce8: mov      x0, x21
0x1002fdcec: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdcf0: cbz      x27, #0x1002fe530
0x1002fdcf4: adrp     x8, #0x1003d1000
0x1002fdcf8: add      x8, x8, #0x540
0x1002fdcfc: ldr      x8, [x8]
0x1002fdd00: stur     x8, [x29, #-0x80]
0x1002fdd04: adrp     x8, #0x1003fb000
0x1002fdd08: ldr      x8, [x8, #0x198]
0x1002fdd0c: stur     x8, [x29, #-0x78]
0x1002fdd10: adrp     x8, #0x1003fb000
0x1002fdd14: ldr      x0, [x8, #0x138]
0x1002fdd18: sub      x2, x29, #0x78
0x1002fdd1c: sub      x3, x29, #0x80
0x1002fdd20: mov      w4, #1
0x1002fdd24: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002fdd28: mov      x29, x29
0x1002fdd2c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdd30: mov      x21, x0
0x1002fdd34: adrp     x8, #0x1003d1000
0x1002fdd38: add      x8, x8, #0xa88
0x1002fdd3c: ldr      x2, [x8]
0x1002fdd40: mov      x0, x23
0x1002fdd44: mov      x1, #0
0x1002fdd48: bl       #0x1000020e0  ; -> _data_ark_copy
0x1002fdd4c: mov      x29, x29
0x1002fdd50: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdd54: mov      x28, x0
0x1002fdd58: bl       #0x10033a1f0  ; -> _isNSData
0x1002fdd5c: mov      x29, x29
0x1002fdd60: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdd64: mov      x22, x0
0x1002fdd68: adrp     x8, #0x1003d1000
0x1002fdd6c: add      x8, x8, #0x140
0x1002fdd70: ldr      x2, [x8]
0x1002fdd74: adrp     x8, #0x1003d1000
0x1002fdd78: add      x8, x8, #0x148
0x1002fdd7c: ldr      x3, [x8]
0x1002fdd80: str      x20, [sp, #0x100]
0x1002fdd84: add      x5, sp, #0x100
0x1002fdd88: mov      x1, x27
0x1002fdd8c: str      x21, [sp, #0x18]
0x1002fdd90: mov      x4, x21
0x1002fdd94: bl       #0x100313a88  ; -> _store_pem_as_identity
0x1002fdd98: mov      x23, x0
0x1002fdd9c: ldr      x0, [sp, #0x100]
0x1002fdda0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdda4: mov      x21, x0
0x1002fdda8: mov      x0, x20
0x1002fddac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fddb0: mov      x0, x22
0x1002fddb4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fddb8: tbz      w23, #0, #0x1002fe578
0x1002fddbc: adrp     x8, #0x1003d1000
0x1002fddc0: add      x8, x8, #0x420
0x1002fddc4: ldr      x0, [x8]
0x1002fddc8: bl       #0x1002ef2ec  ; -> _post_notification
0x1002fddcc: adrp     x8, #0x1003d1000
0x1002fddd0: add      x8, x8, #0xa28
0x1002fddd4: ldr      x2, [x8]
0x1002fddd8: mov      x0, x24
0x1002fdddc: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fdde0: mov      x29, x29
0x1002fdde4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdde8: mov      x23, x0
0x1002fddec: bl       #0x10033a1f0  ; -> _isNSData
0x1002fddf0: mov      x29, x29
0x1002fddf4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fddf8: cbz      x0, #0x1002fe5c4
0x1002fddfc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fde00: mov      x0, x23
0x1002fde04: bl       #0x10033a1f0  ; -> _isNSData
0x1002fde08: mov      x29, x29
0x1002fde0c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fde10: mov      x20, x0
0x1002fde14: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fde18: cbz      x20, #0x1002fe634
0x1002fde1c: str      x21, [sp, #0xf8]
0x1002fde20: adrp     x1, #0x1003b4000
0x1002fde24: add      x1, x1, #0x9d5
0x1002fde28: add      x2, sp, #0xf8
0x1002fde2c: str      x23, [sp, #0x10]
0x1002fde30: mov      x0, x23
0x1002fde34: bl       #0x1002ea9fc  ; -> _lockcrypto_decode_pems
0x1002fde38: mov      x29, x29
0x1002fde3c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fde40: mov      x22, x0
0x1002fde44: ldr      x0, [sp, #0xf8]
0x1002fde48: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fde4c: mov      x23, x0
0x1002fde50: mov      x0, x21
0x1002fde54: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fde58: cbz      x22, #0x1002fe6d8
0x1002fde5c: adrp     x8, #0x1003fb000
0x1002fde60: ldr      x8, [x8, #0x1a0]
0x1002fde64: ldr      x20, [x8]
0x1002fde68: str      x22, [sp, #0x20]
0x1002fde6c: mov      x0, x22
0x1002fde70: mov      x2, #0
0x1002fde74: bl       #0x100351540  ; -> _objc_msgSend$objectAtIndexedSubscript:
0x1002fde78: mov      x29, x29
0x1002fde7c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fde80: mov      x21, x0
0x1002fde84: mov      x0, x20
0x1002fde88: mov      x1, x21
0x1002fde8c: bl       #0x10034e4bc  ; -> IMPORT _SecCertificateCreateWithData
0x1002fde90: mov      x8, x0
0x1002fde94: mov      x0, x21
0x1002fde98: mov      x21, x8
0x1002fde9c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdea0: cbz      x21, #0x1002fe778
0x1002fdea4: str      x23, [sp, #0xf0]
0x1002fdea8: add      x2, sp, #0xf0
0x1002fdeac: mov      x0, x21
0x1002fdeb0: mov      w1, #0
0x1002fdeb4: bl       #0x1002eb498  ; -> _lockcrypto_copy_certificate_validity_date
0x1002fdeb8: mov      x29, x29
0x1002fdebc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdec0: mov      x20, x0
0x1002fdec4: ldr      x0, [sp, #0xf0]
0x1002fdec8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdecc: mov      x24, x0
0x1002fded0: mov      x0, x23
0x1002fded4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fded8: str      x20, [sp, #0x38]
0x1002fdedc: cbz      x20, #0x1002fe804
0x1002fdee0: str      x21, [sp, #0x28]
0x1002fdee4: bl       #0x10033cdac  ; -> _is_dsp_device
0x1002fdee8: cbz      w0, #0x1002fe860
0x1002fdeec: adrp     x8, #0x1003ef000
0x1002fdef0: add      x8, x8, #0x8a8  ; STR '2025-07-20T12:00:00-0700'
0x1002fdef4: ldr      x19, [sp, #0x98]
0x1002fdef8: cmp      x19, #0
0x1002fdefc: csel     x19, x8, x19, eq
0x1002fdf00: adrp     x8, #0x1003fb000
0x1002fdf04: ldr      x0, [x8, #0x210]
0x1002fdf08: bl       #0x10034ef1c  ; -> IMPORT _objc_alloc_init
0x1002fdf0c: mov      x20, x0
0x1002fdf10: adrp     x2, #0x1003ef000
0x1002fdf14: add      x2, x2, #0x888  ; STR "yyyy-MM-dd'T'HH:mm:ssZZZZZ"
0x1002fdf18: bl       #0x100351c20  ; -> _objc_msgSend$setDateFormat:
0x1002fdf1c: str      x20, [sp, #0x80]
0x1002fdf20: mov      x0, x20
0x1002fdf24: str      x19, [sp, #0x98]
0x1002fdf28: mov      x2, x19
0x1002fdf2c: bl       #0x100350360  ; -> _objc_msgSend$dateFromString:
0x1002fdf30: mov      x29, x29
0x1002fdf34: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdf38: str      x0, [sp, #0x90]
0x1002fdf3c: cbz      x0, #0x1002fe9d4
0x1002fdf40: ldr      x0, [sp, #0x90]
0x1002fdf44: ldr      x2, [sp, #0x38]
0x1002fdf48: bl       #0x10034fc20  ; -> _objc_msgSend$compare:
0x1002fdf4c: cmn      x0, #1
0x1002fdf50: b.ne     #0x1002fe868
0x1002fdf54: adrp     x8, #0x1003d1000
0x1002fdf58: add      x8, x8, #0x120
0x1002fdf5c: ldr      x2, [x8]
0x1002fdf60: ldr      x19, [sp, #0x38]
0x1002fdf64: ldr      x8, [sp, #0x90]
0x1002fdf68: stp      x8, x19, [sp]
0x1002fdf6c: adrp     x0, #0x1003b8000
0x1002fdf70: add      x0, x0, #0xdb2
0x1002fdf74: adrp     x5, #0x1003f0000
0x1002fdf78: add      x5, x5, #0x408  ; STR 'Activation has expired (%@ < %@).'
0x1002fdf7c: mov      w1, #0x10a0
0x1002fdf80: mov      x3, #-0x17
0x1002fdf84: mov      x4, #0
0x1002fdf88: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fdf8c: mov      x29, x29
0x1002fdf90: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdf94: mov      x22, x0
0x1002fdf98: mov      x0, x24
0x1002fdf9c: mov      x24, x19
0x1002fdfa0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdfa4: stp      xzr, xzr, [sp, #0x50]
0x1002fdfa8: str      xzr, [sp, #0x88]
0x1002fdfac: ldr      x19, [sp, #0x60]
0x1002fdfb0: ldp      x23, x26, [sp, #0x10]
0x1002fdfb4: ldr      x20, [sp, #0x20]
0x1002fdfb8: b        #0x1002fe42c  ; -> _handle_activate+0x15fc
0x1002fdfbc: ldr      x19, [sp, #0x60]
0x1002fdfc0: adrp     x25, #0x1003d1000
0x1002fdfc4: add      x25, x25, #0x668
0x1002fdfc8: adrp     x8, #0x1003d1000
0x1002fdfcc: add      x8, x8, #0x670
0x1002fdfd0: ldr      x2, [x8]
0x1002fdfd4: mov      x0, x23
0x1002fdfd8: mov      x1, #0
0x1002fdfdc: bl       #0x1002e1d78  ; -> _data_ark_remove
0x1002fdfe0: adrp     x8, #0x1003d1000
0x1002fdfe4: add      x8, x8, #0xca0
0x1002fdfe8: ldr      x20, [x8]
0x1002fdfec: mov      x0, x20
0x1002fdff0: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x1002fdff4: bl       #0x10034f13c  ; -> IMPORT _os_transaction_create
0x1002fdff8: adrp     x9, #0x100400000
0x1002fdffc: ldr      x8, [x9, #0xc28]
0x1002fe000: str      x0, [x9, #0xc28]
0x1002fe004: mov      x0, x8
0x1002fe008: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe00c: mov      x0, x20
0x1002fe010: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x1002fe014: mov      x20, x0
0x1002fe018: adrp     x8, #0x100353000
0x1002fe01c: add      x8, x8, #0x908
0x1002fe020: ldr      w21, [x8]
0x1002fe024: sub      x8, x29, #0xe0
0x1002fe028: adrp     x16, #0x1003fb000
0x1002fe02c: ldr      x16, [x16, #0x498]
0x1002fe030: mov      x17, x8
0x1002fe034: movk     x17, #0x6ae1, lsl #48
0x1002fe038: pacda    x16, x17
0x1002fe03c: stur     x16, [x29, #-0xe0]
0x1002fe040: adrp     x9, #0x100353000
0x1002fe044: ldr      d0, [x9, #0x8a0]
0x1002fe048: stur     d0, [x29, #-0xd8]
0x1002fe04c: add      x8, x8, #0x10
0x1002fe050: adrp     x16, #0x1002fe000
0x1002fe054: add      x16, x16, #0xaa8
0x1002fe058: pacia    x16, x8
0x1002fe05c: adrp     x8, #0x1003d0000
0x1002fe060: add      x8, x8, #0x800
0x1002fe064: stp      x16, x8, [x29, #-0xd0]
0x1002fe068: mov      x0, x23
0x1002fe06c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fe070: stur     x0, [x29, #-0xc0]
0x1002fe074: sub      x6, x29, #0xe0
0x1002fe078: mov      x1, x20
0x1002fe07c: mov      x2, x21
0x1002fe080: mov      w3, #0
0x1002fe084: mov      w4, #0
0x1002fe088: mov      w5, #0
0x1002fe08c: bl       #0x1002d82d0  ; -> _scheduleXPCActivity
0x1002fe090: ldur     x0, [x29, #-0xc0]
0x1002fe094: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe098: mov      x27, #0
0x1002fe09c: mov      x23, #0
0x1002fe0a0: mov      x28, #0
0x1002fe0a4: mov      x26, #0
0x1002fe0a8: mov      x20, #0
0x1002fe0ac: str      xzr, [sp, #0x38]
0x1002fe0b0: stp      xzr, xzr, [sp, #0x80]
0x1002fe0b4: str      xzr, [sp, #0x90]
0x1002fe0b8: str      xzr, [sp, #0x28]
0x1002fe0bc: adrp     x8, #0x1003d1000
0x1002fe0c0: add      x8, x8, #0xa60
0x1002fe0c4: ldr      x2, [x8]
0x1002fe0c8: mov      x0, x24
0x1002fe0cc: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002fe0d0: mov      x29, x29
0x1002fe0d4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe0d8: mov      x21, x0
0x1002fe0dc: bl       #0x10033a1f0  ; -> _isNSData
0x1002fe0e0: mov      x29, x29
0x1002fe0e4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe0e8: mov      x24, x0
0x1002fe0ec: mov      x0, x21
0x1002fe0f0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe0f4: str      x24, [sp, #0x58]
0x1002fe0f8: cbz      x24, #0x1002fe130
0x1002fe0fc: str      x22, [sp, #0xc0]
0x1002fe100: add      x2, sp, #0xc0
0x1002fe104: ldr      x0, [sp, #0x30]
0x1002fe108: mov      x1, x24
0x1002fe10c: bl       #0x1002ef344  ; -> _store_fairplay_blob
0x1002fe110: mov      x24, x0
0x1002fe114: ldr      x0, [sp, #0xc0]
0x1002fe118: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fe11c: mov      x21, x0
0x1002fe120: mov      x0, x22
0x1002fe124: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe128: tbz      w24, #0, #0x1002fe39c
0x1002fe12c: mov      x22, x21
0x1002fe130: adrp     x8, #0x1003fb000
0x1002fe134: ldr      x0, [x8, #0x40]
0x1002fe138: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002fe13c: mov      x29, x29
0x1002fe140: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe144: mov      x21, x0
0x1002fe148: adrp     x2, #0x1003ec000
0x1002fe14c: add      x2, x2, #0xbe8  ; STR 'BuildVersion'
0x1002fe150: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002fe154: mov      x24, x0
0x1002fe158: mov      x0, x21
0x1002fe15c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe160: str      x24, [sp, #0x50]
0x1002fe164: mov      x0, x24
0x1002fe168: bl       #0x100002480  ; -> _isNSString
0x1002fe16c: mov      x29, x29
0x1002fe170: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe174: mov      x21, x0
0x1002fe178: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe17c: ldr      x24, [sp, #0x38]
0x1002fe180: cbz      x21, #0x1002fe3e8
0x1002fe184: str      x22, [sp, #0x60]
0x1002fe188: ldr      x2, [x25]
0x1002fe18c: ldr      w21, [sp, #0x4c]
0x1002fe190: eor      w4, w21, #1
0x1002fe194: str      x20, [sp, #0x20]
0x1002fe198: ldr      x20, [sp, #0x30]
0x1002fe19c: mov      x0, x20
0x1002fe1a0: mov      x1, #0
0x1002fe1a4: ldr      x3, [sp, #0xa0]
0x1002fe1a8: bl       #0x1002e1788  ; -> _data_ark_set
0x1002fe1ac: adrp     x8, #0x1003d1000
0x1002fe1b0: add      x8, x8, #0x670
0x1002fe1b4: ldr      x2, [x8]
0x1002fe1b8: eor      w4, w21, #1
0x1002fe1bc: mov      x0, x20
0x1002fe1c0: mov      x1, #0
0x1002fe1c4: ldr      x22, [sp, #0x50]
0x1002fe1c8: mov      x3, x22
0x1002fe1cc: bl       #0x1002e1788  ; -> _data_ark_set
0x1002fe1d0: adrp     x8, #0x1003d1000
0x1002fe1d4: add      x8, x8, #0x6f8
0x1002fe1d8: ldr      x2, [x8]
0x1002fe1dc: adrp     x3, #0x1003fb000
0x1002fe1e0: ldr      x3, [x3, #0x190]
0x1002fe1e4: eor      w4, w21, #1
0x1002fe1e8: mov      x0, x20
0x1002fe1ec: mov      x1, #0
0x1002fe1f0: bl       #0x1002e1788  ; -> _data_ark_set
0x1002fe1f4: adrp     x8, #0x1003d1000
0x1002fe1f8: add      x8, x8, #0x678
0x1002fe1fc: ldr      x2, [x8]
0x1002fe200: adrp     x3, #0x1003fb000
0x1002fe204: ldr      x3, [x3, #0x198]
0x1002fe208: mov      w8, #1
0x1002fe20c: str      w8, [sp, #0x4c]
0x1002fe210: mov      x0, x20
0x1002fe214: ldr      x20, [sp, #0x20]
0x1002fe218: mov      x1, #0
0x1002fe21c: mov      w4, #1
0x1002fe220: bl       #0x1002e1788  ; -> _data_ark_set
0x1002fe224: ldr      x21, [sp, #0x28]
0x1002fe228: b        #0x1002fd824  ; -> _handle_activate+0x9f4
0x1002fe22c: adrp     x8, #0x1003d1000
0x1002fe230: add      x8, x8, #0xc68
0x1002fe234: ldr      x0, [x8]
0x1002fe238: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x1002fe23c: bl       #0x10034f18c  ; -> IMPORT _os_variant_is_darwinos
0x1002fe240: adrp     x8, #0x1003d1000
0x1002fe244: add      x8, x8, #0x120
0x1002fe248: ldr      x20, [x8]
0x1002fe24c: cbz      w0, #0x1002fe264
0x1002fe250: mov      x0, x21
0x1002fe254: mov      x1, x20
0x1002fe258: mov      x2, #-3
0x1002fe25c: bl       #0x100312760  ; -> _mobileactivationErrorHasDomainAndErrorCode
0x1002fe260: tbnz     w0, #0, #0x1002fdc08
0x1002fe264: adrp     x0, #0x1003b8000
0x1002fe268: add      x0, x0, #0xdb2
0x1002fe26c: adrp     x5, #0x1003f0000
0x1002fe270: add      x5, x5, #0x308  ; STR 'Failed to send activation record to managed configuration.'
0x1002fe274: mov      w1, #0x1042
0x1002fe278: mov      x2, x20
0x1002fe27c: mov      x3, #-1
0x1002fe280: mov      x4, x21
0x1002fe284: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe288: mov      x29, x29
0x1002fe28c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe290: mov      x22, x0
0x1002fe294: mov      x0, x21
0x1002fe298: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe29c: b        #0x1002fe300  ; -> _handle_activate+0x14d0
0x1002fe2a0: adrp     x8, #0x1003d1000
0x1002fe2a4: add      x8, x8, #0x120
0x1002fe2a8: ldr      x2, [x8]
0x1002fe2ac: adrp     x0, #0x1003b8000
0x1002fe2b0: add      x0, x0, #0xdb2
0x1002fe2b4: adrp     x5, #0x1003f0000
0x1002fe2b8: add      x5, x5, #0x328  ; STR 'Failed to store software update configuration flags.'
0x1002fe2bc: mov      w1, #0x104b
0x1002fe2c0: b        #0x1002fe35c  ; -> _handle_activate+0x152c
0x1002fe2c4: adrp     x0, #0x1003b8000
0x1002fe2c8: add      x0, x0, #0xdb2
0x1002fe2cc: adrp     x5, #0x1003f0000
0x1002fe2d0: add      x5, x5, #0x288  ; STR 'Failed to validate activation record with production certificates.'
0x1002fe2d4: mov      w1, #0xfeb
0x1002fe2d8: mov      x2, x24
0x1002fe2dc: mov      x3, #-1
0x1002fe2e0: mov      x4, x20
0x1002fe2e4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe2e8: mov      x29, x29
0x1002fe2ec: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe2f0: mov      x22, x0
0x1002fe2f4: mov      x0, x20
0x1002fe2f8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe2fc: stp      xzr, xzr, [sp, #0xa0]
0x1002fe300: str      xzr, [sp, #0x58]
0x1002fe304: str      xzr, [sp, #0x50]
0x1002fe308: mov      x27, #0
0x1002fe30c: mov      x23, #0
0x1002fe310: mov      x28, #0
0x1002fe314: mov      x26, #0
0x1002fe318: mov      x20, #0
0x1002fe31c: mov      x24, #0
0x1002fe320: stp      xzr, xzr, [sp, #0x80]
0x1002fe324: str      xzr, [sp, #0x90]
0x1002fe328: mov      x21, #0
0x1002fe32c: ldr      x19, [sp, #0x60]
0x1002fe330: adrp     x25, #0x1003d1000
0x1002fe334: add      x25, x25, #0x668
0x1002fe338: b        #0x1002fd7b4  ; -> _handle_activate+0x984
0x1002fe33c: adrp     x8, #0x1003d1000
0x1002fe340: add      x8, x8, #0x120
0x1002fe344: ldr      x2, [x8]
0x1002fe348: adrp     x0, #0x1003b8000
0x1002fe34c: add      x0, x0, #0xdb2
0x1002fe350: adrp     x5, #0x1003f0000
0x1002fe354: add      x5, x5, #0x2e8  ; STR 'Failed to deliver baseband ticket.'
0x1002fe358: mov      w1, #0x1024
0x1002fe35c: mov      x3, #-1
0x1002fe360: mov      x4, x20
0x1002fe364: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe368: mov      x29, x29
0x1002fe36c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe370: mov      x22, x0
0x1002fe374: mov      x0, x20
0x1002fe378: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe37c: stp      xzr, xzr, [sp, #0x50]
0x1002fe380: mov      x27, #0
0x1002fe384: mov      x23, #0
0x1002fe388: mov      x28, #0
0x1002fe38c: mov      x26, #0
0x1002fe390: mov      x20, #0
0x1002fe394: mov      x24, #0
0x1002fe398: b        #0x1002fd018  ; -> _handle_activate+0x1e8
0x1002fe39c: adrp     x8, #0x1003d1000
0x1002fe3a0: add      x8, x8, #0x120
0x1002fe3a4: ldr      x2, [x8]
0x1002fe3a8: adrp     x0, #0x1003b8000
0x1002fe3ac: add      x0, x0, #0xdb2
0x1002fe3b0: adrp     x5, #0x1003f0000
0x1002fe3b4: add      x5, x5, #0x4e8  ; STR 'Failed to store fairplay blob.'
0x1002fe3b8: mov      w1, #0x10d7
0x1002fe3bc: mov      x3, #-1
0x1002fe3c0: mov      x4, x21
0x1002fe3c4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe3c8: mov      x29, x29
0x1002fe3cc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe3d0: mov      x22, x0
0x1002fe3d4: mov      x0, x21
0x1002fe3d8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe3dc: str      xzr, [sp, #0x50]
0x1002fe3e0: ldr      x24, [sp, #0x38]
0x1002fe3e4: b        #0x1002fe42c  ; -> _handle_activate+0x15fc
0x1002fe3e8: adrp     x8, #0x1003d1000
0x1002fe3ec: add      x8, x8, #0x120
0x1002fe3f0: ldr      x2, [x8]
0x1002fe3f4: adrp     x0, #0x1003b8000
0x1002fe3f8: add      x0, x0, #0xdb2
0x1002fe3fc: adrp     x5, #0x1003ec000
0x1002fe400: add      x5, x5, #0xc08  ; STR 'Failed to retrieve build version.'
0x1002fe404: mov      w1, #0x10e3
0x1002fe408: mov      x3, #-1
0x1002fe40c: mov      x4, #0
0x1002fe410: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe414: mov      x29, x29
0x1002fe418: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe41c: mov      x21, x0
0x1002fe420: mov      x0, x22
0x1002fe424: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe428: mov      x22, x21
0x1002fe42c: ldr      x21, [sp, #0x28]
0x1002fe430: b        #0x1002fd7b4  ; -> _handle_activate+0x984
0x1002fe434: adrp     x8, #0x1003d1000
0x1002fe438: add      x8, x8, #0x120
0x1002fe43c: ldr      x2, [x8]
0x1002fe440: adrp     x0, #0x1003ba000
0x1002fe444: add      x0, x0, #0x148
0x1002fe448: adrp     x5, #0x1003ed000
0x1002fe44c: add      x5, x5, #0x1a8  ; STR 'Failed to create dictionary.'
0x1002fe450: mov      w1, #0x113
0x1002fe454: mov      x3, #-1
0x1002fe458: mov      x4, #0
0x1002fe45c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe460: mov      x29, x29
0x1002fe464: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe468: mov      x26, x0
0x1002fe46c: mov      x0, x19
0x1002fe470: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe474: mov      x25, #0
0x1002fe478: b        #0x1002fe4bc  ; -> _handle_activate+0x168c
0x1002fe47c: adrp     x8, #0x1003d1000
0x1002fe480: add      x8, x8, #0x120
0x1002fe484: ldr      x2, [x8]
0x1002fe488: adrp     x0, #0x1003ba000
0x1002fe48c: add      x0, x0, #0x148
0x1002fe490: adrp     x5, #0x1003ed000
0x1002fe494: add      x5, x5, #0xce8  ; STR 'Failed to retrieve product version.'
0x1002fe498: mov      w1, #0x119
0x1002fe49c: mov      x3, #-1
0x1002fe4a0: mov      x4, #0
0x1002fe4a4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe4a8: mov      x29, x29
0x1002fe4ac: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe4b0: mov      x26, x0
0x1002fe4b4: mov      x0, x19
0x1002fe4b8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe4bc: mov      x27, x24
0x1002fe4c0: b        #0x1002fda4c  ; -> _handle_activate+0xc1c
0x1002fe4c4: adrp     x8, #0x1003d1000
0x1002fe4c8: add      x8, x8, #0x120
0x1002fe4cc: ldr      x2, [x8]
0x1002fe4d0: adrp     x0, #0x1003b8000
0x1002fe4d4: add      x0, x0, #0xdb2
0x1002fe4d8: adrp     x5, #0x1003f0000
0x1002fe4dc: add      x5, x5, #0x348  ; STR 'Failed to update demo device ownership warning.'
0x1002fe4e0: mov      w1, #0x1059
0x1002fe4e4: mov      x3, #-1
0x1002fe4e8: mov      x4, #0
0x1002fe4ec: b        #0x1002fe364  ; -> _handle_activate+0x1534
0x1002fe4f0: adrp     x8, #0x1003d1000
0x1002fe4f4: add      x8, x8, #0x120
0x1002fe4f8: ldr      x2, [x8]
0x1002fe4fc: adrp     x0, #0x1003b8000
0x1002fe500: add      x0, x0, #0xdb2
0x1002fe504: adrp     x5, #0x1003f0000
0x1002fe508: add      x5, x5, #0x2e8  ; STR 'Failed to deliver baseband ticket.'
0x1002fe50c: mov      w1, #0x1052
0x1002fe510: mov      x3, #-1
0x1002fe514: mov      x4, x21
0x1002fe518: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe51c: mov      x29, x29
0x1002fe520: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe524: mov      x22, x0
0x1002fe528: mov      x0, x21
0x1002fe52c: b        #0x1002fe378  ; -> _handle_activate+0x1548
0x1002fe530: adrp     x8, #0x1003d1000
0x1002fe534: add      x8, x8, #0x120
0x1002fe538: ldr      x2, [x8]
0x1002fe53c: adrp     x0, #0x1003b8000
0x1002fe540: add      x0, x0, #0xdb2
0x1002fe544: adrp     x5, #0x1003f0000
0x1002fe548: add      x5, x5, #0x368  ; STR 'Activation record does not contain device certificate.'
0x1002fe54c: mov      w1, #0x1062
0x1002fe550: mov      x3, #-2
0x1002fe554: mov      x4, #0
0x1002fe558: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe55c: mov      x29, x29
0x1002fe560: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe564: mov      x22, x0
0x1002fe568: mov      x0, x20
0x1002fe56c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe570: stp      xzr, xzr, [sp, #0x50]
0x1002fe574: b        #0x1002fe384  ; -> _handle_activate+0x1554
0x1002fe578: adrp     x8, #0x1003d1000
0x1002fe57c: add      x8, x8, #0x120
0x1002fe580: ldr      x2, [x8]
0x1002fe584: adrp     x0, #0x1003b8000
0x1002fe588: add      x0, x0, #0xdb2
0x1002fe58c: adrp     x5, #0x1003f0000
0x1002fe590: add      x5, x5, #0x388  ; STR 'Failed to store activation identity.'
0x1002fe594: mov      w1, #0x106c
0x1002fe598: mov      x3, #-1
0x1002fe59c: mov      x4, x21
0x1002fe5a0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe5a4: mov      x29, x29
0x1002fe5a8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe5ac: mov      x22, x0
0x1002fe5b0: mov      x0, x21
0x1002fe5b4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe5b8: stp      xzr, xzr, [sp, #0x50]
0x1002fe5bc: mov      x23, #0
0x1002fe5c0: b        #0x1002fe618  ; -> _handle_activate+0x17e8
0x1002fe5c4: bl       #0x1002eca14  ; -> _is_internal_build
0x1002fe5c8: cbz      w0, #0x1002fe5d4
0x1002fe5cc: bl       #0x100323940  ; -> _is_virtual_machine
0x1002fe5d0: tbnz     w0, #0, #0x1002fde00
0x1002fe5d4: adrp     x8, #0x1003d1000
0x1002fe5d8: add      x8, x8, #0x120
0x1002fe5dc: ldr      x2, [x8]
0x1002fe5e0: adrp     x0, #0x1003b8000
0x1002fe5e4: add      x0, x0, #0xdb2
0x1002fe5e8: adrp     x5, #0x1003f0000
0x1002fe5ec: add      x5, x5, #0x3a8  ; STR 'Activation record does not contain a UCRT.'
0x1002fe5f0: mov      w1, #0x1077
0x1002fe5f4: mov      x3, #-1
0x1002fe5f8: mov      x4, #0
0x1002fe5fc: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe600: mov      x29, x29
0x1002fe604: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe608: mov      x22, x0
0x1002fe60c: mov      x0, x21
0x1002fe610: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe614: stp      xzr, xzr, [sp, #0x50]
0x1002fe618: mov      x20, #0
0x1002fe61c: mov      x24, #0
0x1002fe620: stp      xzr, xzr, [sp, #0x80]
0x1002fe624: str      xzr, [sp, #0x90]
0x1002fe628: mov      x21, #0
0x1002fe62c: ldr      x26, [sp, #0x18]
0x1002fe630: b        #0x1002fd7b4  ; -> _handle_activate+0x984
0x1002fe634: str      xzr, [sp, #0x38]
0x1002fe638: stp      xzr, xzr, [sp, #0x80]
0x1002fe63c: str      xzr, [sp, #0x90]
0x1002fe640: str      xzr, [sp, #0x28]
0x1002fe644: str      x21, [sp, #0xd8]
0x1002fe648: add      x1, sp, #0xd8
0x1002fe64c: mov      x0, x24
0x1002fe650: bl       #0x1002fec44  ; -> _store_activation_record
0x1002fe654: mov      x22, x0
0x1002fe658: ldr      x0, [sp, #0xd8]
0x1002fe65c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fe660: mov      x24, x0
0x1002fe664: mov      x0, x21
0x1002fe668: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe66c: tbz      w22, #0, #0x1002fe738
0x1002fe670: str      x24, [sp, #0xd0]
0x1002fe674: add      x1, sp, #0xd0
0x1002fe678: ldr      x0, [sp, #0xb8]
0x1002fe67c: bl       #0x100338ad4  ; -> _set_eligibility_input
0x1002fe680: mov      x22, x0
0x1002fe684: ldr      x0, [sp, #0xd0]
0x1002fe688: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fe68c: mov      x21, x0
0x1002fe690: mov      x0, x24
0x1002fe694: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe698: tbz      w22, #0, #0x1002fe7b8
0x1002fe69c: str      x21, [sp, #0xc8]
0x1002fe6a0: add      x1, sp, #0xc8
0x1002fe6a4: ldr      x0, [sp, #0xb8]
0x1002fe6a8: bl       #0x100338724  ; -> _store_device_region_info
0x1002fe6ac: mov      x24, x0
0x1002fe6b0: ldr      x0, [sp, #0xc8]
0x1002fe6b4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fe6b8: mov      x22, x0
0x1002fe6bc: mov      x0, x21
0x1002fe6c0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe6c4: tbz      w24, #0, #0x1002fe940
0x1002fe6c8: ldr      x19, [sp, #0x60]
0x1002fe6cc: ldr      x24, [sp, #0xb8]
0x1002fe6d0: ldr      x26, [sp, #0x18]
0x1002fe6d4: b        #0x1002fe0bc  ; -> _handle_activate+0x128c
0x1002fe6d8: adrp     x8, #0x1003d1000
0x1002fe6dc: add      x8, x8, #0x120
0x1002fe6e0: ldr      x2, [x8]
0x1002fe6e4: adrp     x0, #0x1003b8000
0x1002fe6e8: add      x0, x0, #0xdb2
0x1002fe6ec: adrp     x5, #0x1003ec000
0x1002fe6f0: add      x5, x5, #0xae8  ; STR 'Failed to query certificate(s) from pem data.'
0x1002fe6f4: mov      w1, #0x107e
0x1002fe6f8: mov      x3, #-1
0x1002fe6fc: mov      x4, x23
0x1002fe700: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe704: mov      x29, x29
0x1002fe708: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe70c: mov      x22, x0
0x1002fe710: mov      x0, x23
0x1002fe714: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe718: stp      xzr, xzr, [sp, #0x50]
0x1002fe71c: mov      x20, #0
0x1002fe720: mov      x24, #0
0x1002fe724: stp      xzr, xzr, [sp, #0x80]
0x1002fe728: str      xzr, [sp, #0x90]
0x1002fe72c: mov      x21, #0
0x1002fe730: ldp      x23, x26, [sp, #0x10]
0x1002fe734: b        #0x1002fd7b4  ; -> _handle_activate+0x984
0x1002fe738: adrp     x8, #0x1003d1000
0x1002fe73c: add      x8, x8, #0x120
0x1002fe740: ldr      x2, [x8]
0x1002fe744: adrp     x0, #0x1003b8000
0x1002fe748: add      x0, x0, #0xdb2
0x1002fe74c: adrp     x5, #0x1003f0000
0x1002fe750: add      x5, x5, #0x488  ; STR 'Failed to store activation record.'
0x1002fe754: mov      w1, #0x10c1
0x1002fe758: mov      x3, #-1
0x1002fe75c: mov      x4, x24
0x1002fe760: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe764: mov      x29, x29
0x1002fe768: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe76c: mov      x22, x0
0x1002fe770: mov      x0, x24
0x1002fe774: b        #0x1002fe7f4  ; -> _handle_activate+0x19c4
0x1002fe778: adrp     x8, #0x1003d1000
0x1002fe77c: add      x8, x8, #0x120
0x1002fe780: ldr      x2, [x8]
0x1002fe784: adrp     x0, #0x1003b8000
0x1002fe788: add      x0, x0, #0xdb2
0x1002fe78c: adrp     x5, #0x1003ec000
0x1002fe790: add      x5, x5, #0x8e8  ; STR 'Failed to create certificate from pem data.'
0x1002fe794: mov      w1, #0x1084
0x1002fe798: mov      x3, #-1
0x1002fe79c: mov      x4, x23
0x1002fe7a0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe7a4: mov      x29, x29
0x1002fe7a8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe7ac: mov      x22, x0
0x1002fe7b0: mov      x0, x23
0x1002fe7b4: b        #0x1002fe840  ; -> _handle_activate+0x1a10
0x1002fe7b8: adrp     x8, #0x1003d1000
0x1002fe7bc: add      x8, x8, #0x120
0x1002fe7c0: ldr      x2, [x8]
0x1002fe7c4: adrp     x0, #0x1003b8000
0x1002fe7c8: add      x0, x0, #0xdb2
0x1002fe7cc: adrp     x5, #0x1003f0000
0x1002fe7d0: add      x5, x5, #0x4a8  ; STR 'Failed to set eligibility input.'
0x1002fe7d4: mov      w1, #0x10c8
0x1002fe7d8: mov      x3, #-1
0x1002fe7dc: mov      x4, x21
0x1002fe7e0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe7e4: mov      x29, x29
0x1002fe7e8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe7ec: mov      x22, x0
0x1002fe7f0: mov      x0, x21
0x1002fe7f4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe7f8: stp      xzr, xzr, [sp, #0x50]
0x1002fe7fc: ldr      x26, [sp, #0x18]
0x1002fe800: b        #0x1002fe3e0  ; -> _handle_activate+0x15b0
0x1002fe804: adrp     x8, #0x1003d1000
0x1002fe808: add      x8, x8, #0x120
0x1002fe80c: ldr      x2, [x8]
0x1002fe810: adrp     x0, #0x1003b8000
0x1002fe814: add      x0, x0, #0xdb2
0x1002fe818: adrp     x5, #0x1003f0000
0x1002fe81c: add      x5, x5, #0x3c8  ; STR 'Failed to copy certificate validity date.'
0x1002fe820: mov      w1, #0x108a
0x1002fe824: mov      x3, #-1
0x1002fe828: mov      x4, x24
0x1002fe82c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe830: mov      x29, x29
0x1002fe834: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe838: mov      x22, x0
0x1002fe83c: mov      x0, x24
0x1002fe840: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe844: stp      xzr, xzr, [sp, #0x50]
0x1002fe848: mov      x24, #0
0x1002fe84c: stp      xzr, xzr, [sp, #0x80]
0x1002fe850: str      xzr, [sp, #0x90]
0x1002fe854: ldp      x23, x26, [sp, #0x10]
0x1002fe858: ldr      x20, [sp, #0x20]
0x1002fe85c: b        #0x1002fd7b4  ; -> _handle_activate+0x984
0x1002fe860: str      xzr, [sp, #0x80]
0x1002fe864: str      xzr, [sp, #0x90]
0x1002fe868: adrp     x8, #0x1003fb000
0x1002fe86c: ldr      x0, [x8, #0x40]
0x1002fe870: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002fe874: mov      x29, x29
0x1002fe878: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe87c: mov      x22, x0
0x1002fe880: adrp     x21, #0x1003f0000
0x1002fe884: add      x21, x21, #0x428  ; STR 'DeviceSupportsBatteryInformation'
0x1002fe888: mov      x2, x21
0x1002fe88c: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002fe890: mov      x19, x0
0x1002fe894: mov      x0, x22
0x1002fe898: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe89c: str      x19, [sp, #0x88]
0x1002fe8a0: mov      x0, x19
0x1002fe8a4: bl       #0x10000240c  ; -> _isNSNumber
0x1002fe8a8: mov      x29, x29
0x1002fe8ac: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe8b0: mov      x22, x0
0x1002fe8b4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe8b8: cbz      x22, #0x1002fe990
0x1002fe8bc: ldr      x0, [sp, #0x88]
0x1002fe8c0: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002fe8c4: cbz      w0, #0x1002fe8f8
0x1002fe8c8: str      x24, [sp, #0xe8]
0x1002fe8cc: add      x1, sp, #0xe8
0x1002fe8d0: ldr      x0, [sp, #0x38]
0x1002fe8d4: bl       #0x100325998  ; -> _setBatteryDateOfFirtUse
0x1002fe8d8: mov      x22, x0
0x1002fe8dc: ldr      x0, [sp, #0xe8]
0x1002fe8e0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fe8e4: mov      x21, x0
0x1002fe8e8: mov      x0, x24
0x1002fe8ec: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe8f0: tbz      w22, #0, #0x1002fea50
0x1002fe8f4: mov      x24, x21
0x1002fe8f8: str      x24, [sp, #0xe0]
0x1002fe8fc: add      x3, sp, #0xe0
0x1002fe900: ldr      x0, [sp, #0x30]
0x1002fe904: ldr      x1, [sp, #0x10]
0x1002fe908: ldr      x2, [sp, #0xb0]
0x1002fe90c: bl       #0x1002d9d30  ; -> _storeUCRT
0x1002fe910: mov      x22, x0
0x1002fe914: ldr      x0, [sp, #0xe0]
0x1002fe918: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fe91c: mov      x21, x0
0x1002fe920: mov      x0, x24
0x1002fe924: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe928: tbz      w22, #0, #0x1002fea2c
0x1002fe92c: ldr      x19, [sp, #0x60]
0x1002fe930: ldr      x24, [sp, #0xb8]
0x1002fe934: ldr      x23, [sp, #0x10]
0x1002fe938: ldr      x20, [sp, #0x20]
0x1002fe93c: b        #0x1002fe644  ; -> _handle_activate+0x1814
0x1002fe940: adrp     x8, #0x1003d1000
0x1002fe944: add      x8, x8, #0x120
0x1002fe948: ldr      x2, [x8]
0x1002fe94c: adrp     x0, #0x1003b8000
0x1002fe950: add      x0, x0, #0xdb2
0x1002fe954: adrp     x5, #0x1003f0000
0x1002fe958: add      x5, x5, #0x4c8  ; STR 'Failed to store device region info.'
0x1002fe95c: mov      w1, #0x10ce
0x1002fe960: mov      x3, #-1
0x1002fe964: mov      x4, x22
0x1002fe968: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe96c: mov      x29, x29
0x1002fe970: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe974: mov      x21, x0
0x1002fe978: mov      x0, x22
0x1002fe97c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fe980: stp      xzr, xzr, [sp, #0x50]
0x1002fe984: mov      x22, x21
0x1002fe988: ldr      x19, [sp, #0x60]
0x1002fe98c: b        #0x1002fe7fc  ; -> _handle_activate+0x19cc
0x1002fe990: adrp     x8, #0x1003d1000
0x1002fe994: add      x8, x8, #0x120
0x1002fe998: ldr      x2, [x8]
0x1002fe99c: str      x21, [sp]
0x1002fe9a0: adrp     x0, #0x1003b8000
0x1002fe9a4: add      x0, x0, #0xdb2
0x1002fe9a8: adrp     x5, #0x1003f0000
0x1002fe9ac: add      x5, x5, #0x448  ; STR "Failed to retrieve '%@'."
0x1002fe9b0: mov      w1, #0x10ac
0x1002fe9b4: mov      x3, #-1
0x1002fe9b8: mov      x4, #0
0x1002fe9bc: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fe9c0: mov      x29, x29
0x1002fe9c4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe9c8: mov      x22, x0
0x1002fe9cc: mov      x0, x24
0x1002fe9d0: b        #0x1002fea8c  ; -> _handle_activate+0x1c5c
0x1002fe9d4: adrp     x8, #0x1003d1000
0x1002fe9d8: add      x8, x8, #0x120
0x1002fe9dc: ldr      x2, [x8]
0x1002fe9e0: ldr      x9, [sp, #0x80]
0x1002fe9e4: ldr      x8, [sp, #0x98]
0x1002fe9e8: stp      x8, x9, [sp]
0x1002fe9ec: adrp     x0, #0x1003b8000
0x1002fe9f0: add      x0, x0, #0xdb2
0x1002fe9f4: adrp     x5, #0x1003f0000
0x1002fe9f8: add      x5, x5, #0x3e8  ; STR "Failed to create date from %@ (must be in format '%@')."
0x1002fe9fc: mov      w1, #0x1098
0x1002fea00: mov      x3, #-1
0x1002fea04: mov      x4, #0
0x1002fea08: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fea0c: mov      x29, x29
0x1002fea10: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fea14: mov      x22, x0
0x1002fea18: mov      x0, x24
0x1002fea1c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fea20: stp      xzr, xzr, [sp, #0x50]
0x1002fea24: stp      xzr, xzr, [sp, #0x88]
0x1002fea28: b        #0x1002fea94  ; -> _handle_activate+0x1c64
0x1002fea2c: adrp     x8, #0x1003d1000
0x1002fea30: add      x8, x8, #0x120
0x1002fea34: ldr      x2, [x8]
0x1002fea38: adrp     x0, #0x1003b8000
0x1002fea3c: add      x0, x0, #0xdb2
0x1002fea40: adrp     x5, #0x1003ef000
0x1002fea44: add      x5, x5, #0xcc8  ; STR 'Failed to store UCRT.'
0x1002fea48: mov      w1, #0x10b9
0x1002fea4c: b        #0x1002fea70  ; -> _handle_activate+0x1c40
0x1002fea50: adrp     x8, #0x1003d1000
0x1002fea54: add      x8, x8, #0x120
0x1002fea58: ldr      x2, [x8]
0x1002fea5c: adrp     x0, #0x1003b8000
0x1002fea60: add      x0, x0, #0xdb2
0x1002fea64: adrp     x5, #0x1003f0000
0x1002fea68: add      x5, x5, #0x468  ; STR 'Failed to set battery date of first use.'
0x1002fea6c: mov      w1, #0x10b2
0x1002fea70: mov      x3, #-1
0x1002fea74: mov      x4, x21
0x1002fea78: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fea7c: mov      x29, x29
0x1002fea80: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fea84: mov      x22, x0
0x1002fea88: mov      x0, x21
0x1002fea8c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fea90: stp      xzr, xzr, [sp, #0x50]
0x1002fea94: ldr      x19, [sp, #0x60]
0x1002fea98: ldp      x23, x26, [sp, #0x10]
0x1002fea9c: ldr      x20, [sp, #0x20]
0x1002feaa0: b        #0x1002fe3e0  ; -> _handle_activate+0x15b0
0x1002feaa4: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail

# --- string refs ---
0x1002fcfcc STR 'Invalid input(s).'
0x1002fd040 STR 'Failed to allocate dictionary.'
0x1002fd09c STR 'Message does not contain a valid activation record.'
0x1002fd26c STR 'Failed to validate activation record with factory certificates.'
0x1002fd430 STR 'Failed to validate activation record with production certificates.'
0x1002fd628 STR 'regulatory_images.plist'
0x1002fd678 STR 'ProductVersion'
0x1002fd694 STR 'ProductVersion'
0x1002fd71c STR 'Failed to store regulatory images at %@.'
0x1002fd75c STR 'Failed to retrieve account token.'
0x1002fd854 STR 'Activation State: %@'
0x1002fd970 STR 'Invalid input.'
0x1002fd9dc STR 'Failed to retrieve regulatory images path.'
0x1002fda1c STR 'Failed to create %@.'
0x1002fdb84 STR 'Failed to store regulatory images.'
0x1002fdef0 STR '2025-07-20T12:00:00-0700'
0x1002fdf14 STR "yyyy-MM-dd'T'HH:mm:ssZZZZZ"
0x1002fdf78 STR 'Activation has expired (%@ < %@).'
0x1002fe14c STR 'BuildVersion'
0x1002fe270 STR 'Failed to send activation record to managed configuration.'
0x1002fe2b8 STR 'Failed to store software update configuration flags.'
0x1002fe2d0 STR 'Failed to validate activation record with production certificates.'
0x1002fe354 STR 'Failed to deliver baseband ticket.'
0x1002fe3b4 STR 'Failed to store fairplay blob.'
0x1002fe400 STR 'Failed to retrieve build version.'
0x1002fe44c STR 'Failed to create dictionary.'
0x1002fe494 STR 'Failed to retrieve product version.'
0x1002fe4dc STR 'Failed to update demo device ownership warning.'
0x1002fe508 STR 'Failed to deliver baseband ticket.'
0x1002fe548 STR 'Activation record does not contain device certificate.'
0x1002fe590 STR 'Failed to store activation identity.'
0x1002fe5ec STR 'Activation record does not contain a UCRT.'
0x1002fe6f0 STR 'Failed to query certificate(s) from pem data.'
0x1002fe750 STR 'Failed to store activation record.'
0x1002fe790 STR 'Failed to create certificate from pem data.'
0x1002fe7d0 STR 'Failed to set eligibility input.'
0x1002fe81c STR 'Failed to copy certificate validity date.'
0x1002fe884 STR 'DeviceSupportsBatteryInformation'
0x1002fe958 STR 'Failed to store device region info.'
0x1002fe9ac STR "Failed to retrieve '%@'."
0x1002fe9f8 STR "Failed to create date from %@ (must be in format '%@')."
0x1002fea44 STR 'Failed to store UCRT.'
0x1002fea68 STR 'Failed to set battery date of first use.'

# --- calls ---
0x1002fce70 bl IMPORT _objc_retain
0x1002fce7c bl IMPORT _objc_retain
0x1002fce88 bl IMPORT _objc_retain
0x1002fceb0 bl IMPORT _objc_alloc_init
0x1002fcec8 bl _objc_msgSend$addEntriesFromDictionary:
0x1002fcedc bl _objc_msgSend$objectForKeyedSubscript:
0x1002fcee4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fceec bl _isNSDictionary
0x1002fcef4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcefc bl IMPORT _objc_release
0x1002fcf08 bl _is_internal_build
0x1002fcf20 bl IMPORT _objc_alloc
0x1002fcf34 bl _objc_msgSend$persistentDomainForName:
0x1002fcf3c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcf48 bl IMPORT _objc_release
0x1002fcf58 bl _objc_msgSend$objectForKeyedSubscript:
0x1002fcf60 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcf68 bl _isNSNumber
0x1002fcf70 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcf78 bl IMPORT _objc_release
0x1002fcf80 bl IMPORT _objc_release
0x1002fcf90 bl _objc_msgSend$objectForKeyedSubscript:
0x1002fcf98 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fcfa0 bl _objc_msgSend$boolValue
0x1002fcfac bl IMPORT _objc_release
0x1002fcfb0 b _handle_activate+0x2c8
0x1002fcfdc bl _createMobileActivationError
0x1002fcfe4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd024 b _handle_activate+0x984
0x1002fd050 bl _createMobileActivationError
0x1002fd058 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd080 b _handle_activate+0x2a8
0x1002fd0ac bl _createMobileActivationError
0x1002fd0b4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd0e0 b _handle_activate+0x974
0x1002fd0f0 b _handle_activate+0x330
0x1002fd10c bl _objc_msgSend$objectForKeyedSubscript:
0x1002fd114 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd11c bl _isNSString
0x1002fd124 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd12c bl IMPORT _objc_release
0x1002fd134 bl IMPORT _objc_release
0x1002fd148 bl _objc_msgSend$objectForKeyedSubscript:
0x1002fd150 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd158 b _handle_activate+0x330
0x1002fd174 bl _objc_msgSend$objectForKeyedSubscript:
0x1002fd17c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd184 bl _isNSNumber
0x1002fd18c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd1b0 bl _objc_msgSend$objectForKeyedSubscript:
0x1002fd1b8 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd1c0 bl _objc_msgSend$boolValue
0x1002fd1cc bl IMPORT _objc_release
0x1002fd1d4 bl IMPORT _objc_release
0x1002fd1dc bl IMPORT _objc_release
0x1002fd1f8 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd210 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd220 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd238 bl _verify_activation_record
0x1002fd244 bl IMPORT _objc_retain
0x1002fd280 bl _createMobileActivationError
0x1002fd288 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd294 bl IMPORT _objc_release
0x1002fd298 bl _is_internal_build
0x1002fd2a0 bl _is_virtual_machine
0x1002fd2b8 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd2c8 bl _objc_msgSend$numberWithBool:
0x1002fd2d0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd2e4 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd2ec bl IMPORT _objc_release
0x1002fd304 bl _verify_activation_record
0x1002fd310 bl IMPORT _objc_retain
0x1002fd31c bl IMPORT _objc_release
0x1002fd32c bl IMPORT _objc_release
0x1002fd344 b _handle_activate+0x670
0x1002fd34c bl IMPORT _objc_release
0x1002fd354 b _handle_activate+0x534
0x1002fd378 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd388 bl _objc_msgSend$numberWithBool:
0x1002fd390 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd3a4 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd3ac bl IMPORT _objc_release
0x1002fd3c4 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd3d4 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd3ec bl _verify_activation_record
0x1002fd3f8 bl IMPORT _objc_retain
0x1002fd414 b _handle_activate+0x670
0x1002fd440 bl _createMobileActivationError
0x1002fd448 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd454 b _handle_activate+0x950
0x1002fd494 b _handle_activate+0x980
0x1002fd4ac bl _extract_account_token
0x1002fd4b4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd4c0 bl IMPORT _objc_retain
0x1002fd4cc bl IMPORT _objc_release
0x1002fd4d8 bl IMPORT _objc_retain
0x1002fd4e4 bl IMPORT _objc_retain
0x1002fd510 bl _objc_msgSend$objectForKeyedSubscript:
0x1002fd518 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd520 bl _isNSArray
0x1002fd528 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd534 bl IMPORT _objc_release
0x1002fd54c bl _objc_msgSend$objectForKeyedSubscript:
0x1002fd554 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd55c bl _isNSData
0x1002fd564 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd570 bl IMPORT _objc_release
0x1002fd57c bl _copy_regulatory_images_directory_path
0x1002fd584 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd598 bl _objc_msgSend$defaultManager
0x1002fd5a0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd5d4 bl _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002fd5dc bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd5fc bl _objc_msgSend$createDirectoryAtPath:withIntermediateDirectories:attributes:error:
0x1002fd608 bl IMPORT _objc_retain
0x1002fd614 bl IMPORT _objc_release
0x1002fd61c bl IMPORT _objc_release
0x1002fd630 bl _objc_msgSend$stringByAppendingPathComponent:
0x1002fd638 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd644 bl IMPORT _objc_release
0x1002fd650 bl IMPORT _objc_alloc_init
0x1002fd664 bl _objc_msgSend$getSharedInstance
0x1002fd66c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd67c bl _objc_msgSend$copyAnswer:
0x1002fd688 bl IMPORT _objc_release
0x1002fd6a0 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd6b4 bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd6cc bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002fd6e0 bl _store_dict
0x1002fd6ec bl IMPORT _objc_retain
0x1002fd6f8 bl IMPORT _objc_release
0x1002fd72c bl _createMobileActivationError
0x1002fd734 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd740 b _handle_activate+0x1688
0x1002fd76c bl _createMobileActivationError
0x1002fd774 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd780 bl IMPORT _objc_release
0x1002fd7bc bl _handle_deactivate
0x1002fd7f0 bl IMPORT _objc_retainAutorelease
0x1002fd818 b _handle_activate+0x9f0
0x1002fd834 bl _data_ark_copy
0x1002fd83c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd85c bl _maLog
0x1002fd864 bl IMPORT _objc_release
0x1002fd870 bl IMPORT _CFRelease
0x1002fd878 bl IMPORT _objc_release
0x1002fd880 bl IMPORT _objc_release
0x1002fd888 bl IMPORT _objc_release
0x1002fd890 bl IMPORT _objc_release
0x1002fd898 bl IMPORT _objc_release
0x1002fd8a0 bl IMPORT _objc_release
0x1002fd8a8 bl IMPORT _objc_release
0x1002fd8b0 bl IMPORT _objc_release
0x1002fd8b8 bl IMPORT _objc_release
0x1002fd8c0 bl IMPORT _objc_release
0x1002fd8c8 bl IMPORT _objc_release
0x1002fd8d0 bl IMPORT _objc_release
0x1002fd8d8 bl IMPORT _objc_release
0x1002fd8e0 bl IMPORT _objc_release
0x1002fd8e8 bl IMPORT _objc_release
0x1002fd8f0 bl IMPORT _objc_release
0x1002fd8f8 bl IMPORT _objc_release
0x1002fd900 bl IMPORT _objc_release
0x1002fd908 bl IMPORT _objc_release
0x1002fd910 bl IMPORT _objc_release
0x1002fd918 bl IMPORT _objc_release
0x1002fd980 bl _createMobileActivationError
0x1002fd988 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd99c b _handle_activate+0xc18
0x1002fd9c0 b _handle_activate+0xc34
0x1002fd9ec bl _createMobileActivationError
0x1002fd9f4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd9fc b _handle_activate+0xc14
0x1002fda2c bl _createMobileActivationError
0x1002fda34 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fda40 bl IMPORT _objc_release
0x1002fda50 bl IMPORT _objc_retainAutorelease
0x1002fda68 bl IMPORT _objc_release
0x1002fda70 bl IMPORT _objc_release
0x1002fda78 bl IMPORT _objc_release
0x1002fda80 bl IMPORT _objc_release
0x1002fda88 bl IMPORT _objc_release
0x1002fda90 bl IMPORT _objc_release
0x1002fda9c bl IMPORT _objc_release
0x1002fdaa8 bl IMPORT _objc_release
0x1002fdab0 bl IMPORT _objc_retain
0x1002fdabc bl IMPORT _objc_release
0x1002fdae4 bl IMPORT _objc_retain
0x1002fdaf0 bl _objc_msgSend$isEqualToString:
0x1002fdafc bl _is_product_cellular
0x1002fdb20 bl _data_ark_set
0x1002fdb38 bl _deliver_baseband_ticket
0x1002fdb44 bl IMPORT _objc_retain
0x1002fdb50 bl IMPORT _objc_release
0x1002fdb68 b _handle_activate+0x1198
0x1002fdb94 bl _createMobileActivationError
0x1002fdb9c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdba8 bl IMPORT _objc_release
0x1002fdbd8 b _handle_activate+0x14f8
0x1002fdbe8 bl _send_activation_record_to_mc
0x1002fdbf4 bl IMPORT _objc_retain
0x1002fdc00 bl IMPORT _objc_release
0x1002fdc14 bl _store_software_update_configuration_flags
0x1002fdc20 bl IMPORT _objc_retain
0x1002fdc2c bl IMPORT _objc_release
0x1002fdc40 bl _is_product_cellular
0x1002fdc5c bl _deliver_baseband_ticket
0x1002fdc68 bl IMPORT _objc_retain
0x1002fdc74 bl IMPORT _objc_release
0x1002fdc80 bl _is_product_audio_accessory
0x1002fdc88 bl _getMSDKManagedDeviceClass
0x1002fdc90 bl _getMSDKManagedDeviceClass
0x1002fdc94 bl _objc_msgSend$sharedInstance
0x1002fdc9c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdca4 bl _objc_msgSend$clearOwnershipWarning
0x1002fdcb0 bl IMPORT _objc_release
0x1002fdcc8 bl _objc_msgSend$objectForKeyedSubscript:
0x1002fdcd0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdcd8 bl _isNSData
0x1002fdce0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdcec bl IMPORT _objc_release
0x1002fdd24 bl _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002fdd2c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdd48 bl _data_ark_copy
0x1002fdd50 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdd58 bl _isNSData
0x1002fdd60 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdd94 bl _store_pem_as_identity
0x1002fdda0 bl IMPORT _objc_retain
0x1002fddac bl IMPORT _objc_release
0x1002fddb4 bl IMPORT _objc_release
0x1002fddc8 bl _post_notification
0x1002fdddc bl _objc_msgSend$objectForKeyedSubscript:
0x1002fdde4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fddec bl _isNSData
0x1002fddf4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fddfc bl IMPORT _objc_release
0x1002fde04 bl _isNSData
0x1002fde0c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fde14 bl IMPORT _objc_release
0x1002fde34 bl _lockcrypto_decode_pems
0x1002fde3c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fde48 bl IMPORT _objc_retain
0x1002fde54 bl IMPORT _objc_release
0x1002fde74 bl _objc_msgSend$objectAtIndexedSubscript:
0x1002fde7c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fde8c bl IMPORT _SecCertificateCreateWithData
0x1002fde9c bl IMPORT _objc_release
0x1002fdeb4 bl _lockcrypto_copy_certificate_validity_date
0x1002fdebc bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdec8 bl IMPORT _objc_retain
0x1002fded4 bl IMPORT _objc_release
0x1002fdee4 bl _is_dsp_device
0x1002fdf08 bl IMPORT _objc_alloc_init
0x1002fdf18 bl _objc_msgSend$setDateFormat:
0x1002fdf2c bl _objc_msgSend$dateFromString:
0x1002fdf34 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdf48 bl _objc_msgSend$compare:
0x1002fdf88 bl _createMobileActivationError
0x1002fdf90 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdfa0 bl IMPORT _objc_release
0x1002fdfb8 b _handle_activate+0x15fc
0x1002fdfdc bl _data_ark_remove
0x1002fdff0 bl _objc_msgSend$UTF8String
0x1002fdff4 bl IMPORT _os_transaction_create
0x1002fe008 bl IMPORT _objc_release
0x1002fe010 bl _objc_msgSend$UTF8String
0x1002fe06c bl IMPORT _objc_retain
0x1002fe08c bl _scheduleXPCActivity
0x1002fe094 bl IMPORT _objc_release
0x1002fe0cc bl _objc_msgSend$objectForKeyedSubscript:
0x1002fe0d4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe0dc bl _isNSData
0x1002fe0e4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe0f0 bl IMPORT _objc_release
0x1002fe10c bl _store_fairplay_blob
0x1002fe118 bl IMPORT _objc_retain
0x1002fe124 bl IMPORT _objc_release
0x1002fe138 bl _objc_msgSend$getSharedInstance
0x1002fe140 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe150 bl _objc_msgSend$copyAnswer:
0x1002fe15c bl IMPORT _objc_release
0x1002fe168 bl _isNSString
0x1002fe170 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe178 bl IMPORT _objc_release
0x1002fe1a8 bl _data_ark_set
0x1002fe1cc bl _data_ark_set
0x1002fe1f0 bl _data_ark_set
0x1002fe220 bl _data_ark_set
0x1002fe228 b _handle_activate+0x9f4
0x1002fe238 bl _objc_msgSend$UTF8String
0x1002fe23c bl IMPORT _os_variant_is_darwinos
0x1002fe25c bl _mobileactivationErrorHasDomainAndErrorCode
0x1002fe284 bl _createMobileActivationError
0x1002fe28c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe298 bl IMPORT _objc_release
0x1002fe29c b _handle_activate+0x14d0
0x1002fe2c0 b _handle_activate+0x152c
0x1002fe2e4 bl _createMobileActivationError
0x1002fe2ec bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe2f8 bl IMPORT _objc_release
0x1002fe338 b _handle_activate+0x984
0x1002fe364 bl _createMobileActivationError
0x1002fe36c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe378 bl IMPORT _objc_release
0x1002fe398 b _handle_activate+0x1e8
0x1002fe3c4 bl _createMobileActivationError
0x1002fe3cc bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe3d8 bl IMPORT _objc_release
0x1002fe3e4 b _handle_activate+0x15fc
0x1002fe410 bl _createMobileActivationError
0x1002fe418 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe424 bl IMPORT _objc_release
0x1002fe430 b _handle_activate+0x984
0x1002fe45c bl _createMobileActivationError
0x1002fe464 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe470 bl IMPORT _objc_release
0x1002fe478 b _handle_activate+0x168c
0x1002fe4a4 bl _createMobileActivationError
0x1002fe4ac bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe4b8 bl IMPORT _objc_release
0x1002fe4c0 b _handle_activate+0xc1c
0x1002fe4ec b _handle_activate+0x1534
0x1002fe518 bl _createMobileActivationError
0x1002fe520 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe52c b _handle_activate+0x1548
0x1002fe558 bl _createMobileActivationError
0x1002fe560 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe56c bl IMPORT _objc_release
0x1002fe574 b _handle_activate+0x1554
0x1002fe5a0 bl _createMobileActivationError
0x1002fe5a8 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe5b4 bl IMPORT _objc_release
0x1002fe5c0 b _handle_activate+0x17e8
0x1002fe5c4 bl _is_internal_build
0x1002fe5cc bl _is_virtual_machine
0x1002fe5fc bl _createMobileActivationError
0x1002fe604 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe610 bl IMPORT _objc_release
0x1002fe630 b _handle_activate+0x984
0x1002fe650 bl _store_activation_record
0x1002fe65c bl IMPORT _objc_retain
0x1002fe668 bl IMPORT _objc_release
0x1002fe67c bl _set_eligibility_input
0x1002fe688 bl IMPORT _objc_retain
0x1002fe694 bl IMPORT _objc_release
0x1002fe6a8 bl _store_device_region_info
0x1002fe6b4 bl IMPORT _objc_retain
0x1002fe6c0 bl IMPORT _objc_release
0x1002fe6d4 b _handle_activate+0x128c
0x1002fe700 bl _createMobileActivationError
0x1002fe708 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe714 bl IMPORT _objc_release
0x1002fe734 b _handle_activate+0x984
0x1002fe760 bl _createMobileActivationError
0x1002fe768 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe774 b _handle_activate+0x19c4
0x1002fe7a0 bl _createMobileActivationError
0x1002fe7a8 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe7b4 b _handle_activate+0x1a10
0x1002fe7e0 bl _createMobileActivationError
0x1002fe7e8 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe7f4 bl IMPORT _objc_release
0x1002fe800 b _handle_activate+0x15b0
0x1002fe82c bl _createMobileActivationError
0x1002fe834 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe840 bl IMPORT _objc_release
0x1002fe85c b _handle_activate+0x984
0x1002fe870 bl _objc_msgSend$getSharedInstance
0x1002fe878 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe88c bl _objc_msgSend$copyAnswer:
0x1002fe898 bl IMPORT _objc_release
0x1002fe8a4 bl _isNSNumber
0x1002fe8ac bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe8b4 bl IMPORT _objc_release
0x1002fe8c0 bl _objc_msgSend$boolValue
0x1002fe8d4 bl _setBatteryDateOfFirtUse
0x1002fe8e0 bl IMPORT _objc_retain
0x1002fe8ec bl IMPORT _objc_release
0x1002fe90c bl _storeUCRT
0x1002fe918 bl IMPORT _objc_retain
0x1002fe924 bl IMPORT _objc_release
0x1002fe93c b _handle_activate+0x1814
0x1002fe968 bl _createMobileActivationError
0x1002fe970 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe97c bl IMPORT _objc_release
0x1002fe98c b _handle_activate+0x19cc
0x1002fe9bc bl _createMobileActivationError
0x1002fe9c4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fe9d0 b _handle_activate+0x1c5c
0x1002fea08 bl _createMobileActivationError
0x1002fea10 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fea1c bl IMPORT _objc_release
0x1002fea28 b _handle_activate+0x1c64
0x1002fea4c b _handle_activate+0x1c40
0x1002fea78 bl _createMobileActivationError
0x1002fea80 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002fea8c bl IMPORT _objc_release
0x1002feaa0 b _handle_activate+0x15b0
0x1002feaa4 bl IMPORT ___stack_chk_fail
