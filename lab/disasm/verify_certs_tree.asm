# range_100323e00_100325a00  0x100323e00..0x100325a00  (0x1c00 bytes, 1792 insns)
0x100323e00: mov      x0, x21
0x100323e04: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323e08: mov      x0, x22
0x100323e0c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323e10: mov      x0, x19
0x100323e14: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323e18: mov      x0, x23
0x100323e1c: ldp      x29, x30, [sp, #0x40]
0x100323e20: ldp      x20, x19, [sp, #0x30]
0x100323e24: ldp      x22, x21, [sp, #0x20]
0x100323e28: ldp      x24, x23, [sp, #0x10]
0x100323e2c: add      sp, sp, #0x50
0x100323e30: retab    
0x100323e34: pacibsp  
0x100323e38: sub      sp, sp, #0x50
0x100323e3c: stp      x24, x23, [sp, #0x10]
0x100323e40: stp      x22, x21, [sp, #0x20]
0x100323e44: stp      x20, x19, [sp, #0x30]
0x100323e48: stp      x29, x30, [sp, #0x40]
0x100323e4c: add      x29, sp, #0x40
0x100323e50: mov      x20, x1
0x100323e54: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100323e58: mov      x19, x0
0x100323e5c: bl       #0x10033a108  ; -> _isNSDictionary
0x100323e60: mov      x29, x29
0x100323e64: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100323e68: mov      x21, x0
0x100323e6c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323e70: cbz      x21, #0x100323f58
0x100323e74: adrp     x8, #0x1003d1000
0x100323e78: add      x8, x8, #0xa70
0x100323e7c: ldr      x2, [x8]
0x100323e80: mov      x0, x19
0x100323e84: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100323e88: mov      x29, x29
0x100323e8c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100323e90: mov      x22, x0
0x100323e94: bl       #0x10033a1f0  ; -> _isNSData
0x100323e98: mov      x29, x29
0x100323e9c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100323ea0: mov      x21, x0
0x100323ea4: mov      x0, x22
0x100323ea8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323eac: cbz      x21, #0x100323f80
0x100323eb0: adrp     x8, #0x1003fb000
0x100323eb4: ldr      x0, [x8, #0x248]
0x100323eb8: str      xzr, [sp, #8]
0x100323ebc: add      x5, sp, #8
0x100323ec0: mov      x2, x21
0x100323ec4: mov      x3, #0
0x100323ec8: mov      x4, #0
0x100323ecc: bl       #0x100351740  ; -> _objc_msgSend$propertyListWithData:options:format:error:
0x100323ed0: mov      x29, x29
0x100323ed4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100323ed8: mov      x22, x0
0x100323edc: ldr      x0, [sp, #8]
0x100323ee0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100323ee4: mov      x23, x0
0x100323ee8: mov      x0, x22
0x100323eec: bl       #0x10033a108  ; -> _isNSDictionary
0x100323ef0: mov      x29, x29
0x100323ef4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100323ef8: mov      x24, x0
0x100323efc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323f00: cbnz     x24, #0x100323fbc
0x100323f04: adrp     x8, #0x1003d1000
0x100323f08: add      x8, x8, #0x120
0x100323f0c: ldr      x2, [x8]
0x100323f10: adrp     x0, #0x1003bc000
0x100323f14: add      x0, x0, #0xcc7
0x100323f18: adrp     x5, #0x1003f2000
0x100323f1c: add      x5, x5, #0x548  ; STR 'Failed to serialize data.'
0x100323f20: mov      w1, #0x31
0x100323f24: mov      x3, #-1
0x100323f28: mov      x4, x23
0x100323f2c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100323f30: mov      x29, x29
0x100323f34: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100323f38: mov      x24, x0
0x100323f3c: mov      x0, x23
0x100323f40: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323f44: mov      x0, x22
0x100323f48: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323f4c: mov      x22, #0
0x100323f50: mov      x23, x24
0x100323f54: b        #0x100323fbc  ; -> _extract_account_token+0x188
0x100323f58: adrp     x8, #0x1003d1000
0x100323f5c: add      x8, x8, #0x120
0x100323f60: ldr      x2, [x8]
0x100323f64: adrp     x0, #0x1003bc000
0x100323f68: add      x0, x0, #0xcc7
0x100323f6c: adrp     x5, #0x1003ec000
0x100323f70: add      x5, x5, #0x608  ; STR 'Invalid input.'
0x100323f74: mov      w1, #0x25
0x100323f78: mov      x3, #-2
0x100323f7c: b        #0x100323fa4  ; -> _extract_account_token+0x170
0x100323f80: adrp     x8, #0x1003d1000
0x100323f84: add      x8, x8, #0x120
0x100323f88: ldr      x2, [x8]
0x100323f8c: adrp     x0, #0x1003bc000
0x100323f90: add      x0, x0, #0xcc7
0x100323f94: adrp     x5, #0x1003f3000
0x100323f98: add      x5, x5, #0x388  ; STR 'Activation record is missing the account token XML.'
0x100323f9c: mov      w1, #0x2b
0x100323fa0: mov      x3, #-1
0x100323fa4: mov      x4, #0
0x100323fa8: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100323fac: mov      x29, x29
0x100323fb0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100323fb4: mov      x23, x0
0x100323fb8: mov      x22, #0
0x100323fbc: cbz      x20, #0x100323fd0
0x100323fc0: cbnz     x22, #0x100323fd0
0x100323fc4: mov      x0, x23
0x100323fc8: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x100323fcc: str      x23, [x20]
0x100323fd0: mov      x0, x23
0x100323fd4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323fd8: mov      x0, x21
0x100323fdc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323fe0: mov      x0, x19
0x100323fe4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100323fe8: mov      x0, x22
0x100323fec: ldp      x29, x30, [sp, #0x40]
0x100323ff0: ldp      x20, x19, [sp, #0x30]
0x100323ff4: ldp      x22, x21, [sp, #0x20]
0x100323ff8: ldp      x24, x23, [sp, #0x10]
0x100323ffc: add      sp, sp, #0x50
0x100324000: autibsp  
0x100324004: eor      x16, x30, x30, lsl #1
0x100324008: tbz      x16, #0x3e, #0x100324010
0x10032400c: brk      #0xc471
0x100324010: b        #0x10034ef5c  ; -> IMPORT _objc_autoreleaseReturnValue
0x100324014: pacibsp  
0x100324018: sub      sp, sp, #0x180
0x10032401c: stp      x28, x27, [sp, #0x120]
0x100324020: stp      x26, x25, [sp, #0x130]
0x100324024: stp      x24, x23, [sp, #0x140]
0x100324028: stp      x22, x21, [sp, #0x150]
0x10032402c: stp      x20, x19, [sp, #0x160]
0x100324030: stp      x29, x30, [sp, #0x170]
0x100324034: add      x29, sp, #0x170
0x100324038: str      x3, [sp, #0x20]
0x10032403c: mov      x19, x2
0x100324040: mov      x20, x1
0x100324044: adrp     x8, #0x1003fb000
0x100324048: ldr      x8, [x8, #0x4a8]
0x10032404c: ldr      x8, [x8]
0x100324050: stur     x8, [x29, #-0x60]
0x100324054: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324058: mov      x27, x0
0x10032405c: mov      x0, x20
0x100324060: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324064: mov      x28, x0
0x100324068: mov      x0, x19
0x10032406c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324070: mov      x21, x0
0x100324074: cbz      x0, #0x1003240e8
0x100324078: adrp     x8, #0x1003d1000
0x10032407c: add      x8, x8, #0x6a0
0x100324080: ldr      x19, [x8]
0x100324084: mov      x0, x21
0x100324088: mov      x2, x19
0x10032408c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100324090: mov      x29, x29
0x100324094: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324098: mov      x20, x0
0x10032409c: bl       #0x10000240c  ; -> _isNSNumber
0x1003240a0: mov      x29, x29
0x1003240a4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003240a8: mov      x22, x0
0x1003240ac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003240b0: mov      x0, x20
0x1003240b4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003240b8: cbz      x22, #0x1003240fc
0x1003240bc: mov      x0, x21
0x1003240c0: mov      x2, x19
0x1003240c4: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003240c8: mov      x29, x29
0x1003240cc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003240d0: mov      x20, x0
0x1003240d4: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1003240d8: mov      x19, x0
0x1003240dc: mov      x0, x20
0x1003240e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003240e4: b        #0x100324100  ; -> _verify_activation_record_certificates+0xec
0x1003240e8: mov      w19, #0
0x1003240ec: mov      w20, #0
0x1003240f0: mov      w23, #0
0x1003240f4: mov      w22, #0
0x1003240f8: b        #0x1003242cc  ; -> _verify_activation_record_certificates+0x2b8
0x1003240fc: mov      w19, #0
0x100324100: adrp     x8, #0x1003d1000
0x100324104: add      x8, x8, #0x698
0x100324108: ldr      x20, [x8]
0x10032410c: mov      x0, x21
0x100324110: mov      x2, x20
0x100324114: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100324118: mov      x29, x29
0x10032411c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324120: mov      x22, x0
0x100324124: bl       #0x10000240c  ; -> _isNSNumber
0x100324128: mov      x29, x29
0x10032412c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324130: mov      x23, x0
0x100324134: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324138: mov      x0, x22
0x10032413c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324140: cbz      x23, #0x100324170
0x100324144: mov      x0, x21
0x100324148: mov      x2, x20
0x10032414c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100324150: mov      x29, x29
0x100324154: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324158: mov      x22, x0
0x10032415c: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x100324160: mov      x20, x0
0x100324164: mov      x0, x22
0x100324168: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032416c: b        #0x100324174  ; -> _verify_activation_record_certificates+0x160
0x100324170: mov      w20, #0
0x100324174: adrp     x8, #0x1003d1000
0x100324178: add      x8, x8, #0x450
0x10032417c: ldr      x22, [x8]
0x100324180: mov      x0, x21
0x100324184: mov      x2, x22
0x100324188: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x10032418c: mov      x29, x29
0x100324190: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324194: mov      x23, x0
0x100324198: bl       #0x10000240c  ; -> _isNSNumber
0x10032419c: mov      x29, x29
0x1003241a0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003241a4: mov      x24, x0
0x1003241a8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003241ac: mov      x0, x23
0x1003241b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003241b4: cbz      x24, #0x1003241e4
0x1003241b8: mov      x0, x21
0x1003241bc: mov      x2, x22
0x1003241c0: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003241c4: mov      x29, x29
0x1003241c8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003241cc: mov      x22, x0
0x1003241d0: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1003241d4: mov      x23, x0
0x1003241d8: mov      x0, x22
0x1003241dc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003241e0: b        #0x1003241e8  ; -> _verify_activation_record_certificates+0x1d4
0x1003241e4: mov      w23, #0
0x1003241e8: adrp     x8, #0x1003d1000
0x1003241ec: add      x8, x8, #0x6a8
0x1003241f0: ldr      x22, [x8]
0x1003241f4: mov      x0, x21
0x1003241f8: mov      x2, x22
0x1003241fc: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100324200: mov      x29, x29
0x100324204: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324208: mov      x24, x0
0x10032420c: bl       #0x10000240c  ; -> _isNSNumber
0x100324210: mov      x29, x29
0x100324214: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324218: mov      x25, x0
0x10032421c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324220: mov      x0, x24
0x100324224: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324228: cbz      x25, #0x100324258
0x10032422c: mov      x0, x21
0x100324230: mov      x2, x22
0x100324234: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100324238: mov      x29, x29
0x10032423c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324240: mov      x24, x0
0x100324244: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x100324248: mov      x22, x0
0x10032424c: mov      x0, x24
0x100324250: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324254: b        #0x10032425c  ; -> _verify_activation_record_certificates+0x248
0x100324258: mov      w22, #0
0x10032425c: adrp     x8, #0x1003d1000
0x100324260: add      x8, x8, #0x6b0
0x100324264: ldr      x24, [x8]
0x100324268: mov      x0, x21
0x10032426c: mov      x2, x24
0x100324270: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100324274: mov      x29, x29
0x100324278: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032427c: mov      x25, x0
0x100324280: bl       #0x10000240c  ; -> _isNSNumber
0x100324284: mov      x29, x29
0x100324288: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032428c: mov      x26, x0
0x100324290: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324294: mov      x0, x25
0x100324298: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032429c: cbz      x26, #0x1003242cc
0x1003242a0: mov      x0, x21
0x1003242a4: mov      x2, x24
0x1003242a8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003242ac: mov      x29, x29
0x1003242b0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003242b4: mov      x25, x0
0x1003242b8: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1003242bc: mov      x24, x0
0x1003242c0: mov      x0, x25
0x1003242c4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003242c8: b        #0x1003242d0  ; -> _verify_activation_record_certificates+0x2bc
0x1003242cc: mov      w24, #0
0x1003242d0: adrp     x8, #0x1003d1000
0x1003242d4: add      x8, x8, #0xa28
0x1003242d8: ldr      x25, [x8]
0x1003242dc: mov      x0, x28
0x1003242e0: mov      x2, x25
0x1003242e4: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003242e8: mov      x29, x29
0x1003242ec: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003242f0: stp      x28, x0, [sp, #0x70]
0x1003242f4: str      x27, [sp, #0x58]
0x1003242f8: cbz      x0, #0x1003243b4
0x1003242fc: bl       #0x10033a1f0  ; -> _isNSData
0x100324300: mov      x29, x29
0x100324304: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324308: mov      x26, x0
0x10032430c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324310: cbz      x26, #0x100324340
0x100324314: cbz      w19, #0x1003243b0
0x100324318: adrp     x8, #0x1003d1000
0x10032431c: add      x8, x8, #0x120
0x100324320: ldr      x2, [x8]
0x100324324: str      x25, [sp]
0x100324328: adrp     x0, #0x1003bc000
0x10032432c: add      x0, x0, #0xd11
0x100324330: adrp     x5, #0x1003f3000
0x100324334: add      x5, x5, #0x3c8  ; STR 'Unsupported key in activation record for requested validation type (factory): %@'
0x100324338: mov      w1, #0x96
0x10032433c: b        #0x100324360  ; -> _verify_activation_record_certificates+0x34c
0x100324340: adrp     x8, #0x1003d1000
0x100324344: add      x8, x8, #0x120
0x100324348: ldr      x2, [x8]
0x10032434c: adrp     x0, #0x1003bc000
0x100324350: add      x0, x0, #0xd11
0x100324354: adrp     x5, #0x1003f3000
0x100324358: add      x5, x5, #0x3a8  ; STR 'Invalid value for UCRT.'
0x10032435c: mov      w1, #0x91
0x100324360: mov      x3, #-1
0x100324364: mov      x4, #0
0x100324368: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10032436c: mov      x29, x29
0x100324370: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324374: mov      x27, x0
0x100324378: str      xzr, [sp, #0x40]
0x10032437c: mov      x0, #0
0x100324380: mov      x20, #0
0x100324384: mov      x22, #0
0x100324388: str      xzr, [sp, #0x68]
0x10032438c: mov      x23, #0
0x100324390: mov      x28, #0
0x100324394: str      xzr, [sp, #0x60]
0x100324398: stp      xzr, xzr, [sp, #0x30]
0x10032439c: stp      xzr, xzr, [sp, #0x48]
0x1003243a0: str      xzr, [sp, #0x28]
0x1003243a4: mov      x19, #0
0x1003243a8: mov      w25, #9
0x1003243ac: b        #0x100324d90  ; -> _verify_activation_record_certificates+0xd7c
0x1003243b0: tbz      w24, #0, #0x1003246f8
0x1003243b4: mov      w26, #0
0x1003243b8: mov      x23, #0
0x1003243bc: str      xzr, [sp, #0x68]
0x1003243c0: orr      w8, w20, w19
0x1003243c4: tbz      w8, #0, #0x1003244b0
0x1003243c8: cmp      w19, #0
0x1003243cc: mov      w8, #0xd
0x1003243d0: mov      w9, #0xa
0x1003243d4: csel     w0, w9, w8, ne
0x1003243d8: stur     x23, [x29, #-0x98]
0x1003243dc: sub      x2, x29, #0x98
0x1003243e0: mov      x1, x20
0x1003243e4: bl       #0x10031125c  ; -> _copyRootCertificate
0x1003243e8: mov      x29, x29
0x1003243ec: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003243f0: mov      x24, x0
0x1003243f4: ldur     x0, [x29, #-0x98]
0x1003243f8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1003243fc: mov      x22, x0
0x100324400: mov      x0, x23
0x100324404: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324408: cbz      x24, #0x1003247e4
0x10032440c: stur     x22, [x29, #-0xa0]
0x100324410: sub      x1, x29, #0xa0
0x100324414: mov      x0, x24
0x100324418: bl       #0x1002eb318  ; -> _lockcrypto_cert_from_pem_data
0x10032441c: mov      x23, x0
0x100324420: ldur     x0, [x29, #-0xa0]
0x100324424: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324428: mov      x20, x0
0x10032442c: mov      x0, x22
0x100324430: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324434: str      x24, [sp, #0x40]
0x100324438: cbz      x23, #0x100324888
0x10032443c: str      x23, [sp, #0x18]
0x100324440: stur     x23, [x29, #-0x68]
0x100324444: adrp     x8, #0x1003fb000
0x100324448: ldr      x0, [x8, #0x118]
0x10032444c: sub      x2, x29, #0x68
0x100324450: mov      w3, #1
0x100324454: bl       #0x10034f9c0  ; -> _objc_msgSend$arrayWithObjects:count:
0x100324458: mov      x29, x29
0x10032445c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324460: stur     x20, [x29, #-0xa8]
0x100324464: sub      x1, x29, #0xa8
0x100324468: str      x0, [sp, #0x38]
0x10032446c: bl       #0x1002e9158  ; -> _lockcrypto_extract_public
0x100324470: mov      x23, x0
0x100324474: ldur     x0, [x29, #-0xa8]
0x100324478: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032447c: mov      x22, x0
0x100324480: mov      x0, x20
0x100324484: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324488: cbz      x23, #0x100324a90
0x10032448c: str      x22, [sp, #0x10]
0x100324490: mov      x20, #0
0x100324494: mov      x22, #0
0x100324498: mov      x28, #0
0x10032449c: str      xzr, [sp, #0x60]
0x1003244a0: str      xzr, [sp, #0x30]
0x1003244a4: stp      xzr, xzr, [sp, #0x48]
0x1003244a8: orr      w26, w19, w26
0x1003244ac: b        #0x100324974  ; -> _verify_activation_record_certificates+0x960
0x1003244b0: adrp     x8, #0x1003d1000
0x1003244b4: add      x8, x8, #0xa58
0x1003244b8: ldr      x2, [x8]
0x1003244bc: mov      x0, x28
0x1003244c0: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003244c4: mov      x29, x29
0x1003244c8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003244cc: mov      x19, x0
0x1003244d0: bl       #0x10033a1f0  ; -> _isNSData
0x1003244d4: mov      x29, x29
0x1003244d8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003244dc: mov      x20, x0
0x1003244e0: mov      x0, x19
0x1003244e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003244e8: cbz      x20, #0x100324834
0x1003244ec: stur     x23, [x29, #-0xb0]
0x1003244f0: sub      x1, x29, #0xb0
0x1003244f4: mov      x0, x20
0x1003244f8: bl       #0x1002eb318  ; -> _lockcrypto_cert_from_pem_data
0x1003244fc: mov      x24, x0
0x100324500: ldur     x0, [x29, #-0xb0]
0x100324504: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324508: mov      x25, x0
0x10032450c: mov      x0, x23
0x100324510: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324514: str      x20, [sp, #0x50]
0x100324518: cbz      x24, #0x1003248e8
0x10032451c: str      x24, [sp, #0x60]
0x100324520: cbz      w22, #0x100324948
0x100324524: adrp     x8, #0x1003d1000
0x100324528: add      x8, x8, #0xa20
0x10032452c: ldr      x2, [x8]
0x100324530: mov      x0, x28
0x100324534: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100324538: mov      x29, x29
0x10032453c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324540: mov      x19, x0
0x100324544: bl       #0x10033a1f0  ; -> _isNSData
0x100324548: mov      x29, x29
0x10032454c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324550: mov      x22, x0
0x100324554: mov      x0, x19
0x100324558: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032455c: cbz      x22, #0x100324b94
0x100324560: str      x25, [sp, #0xb8]
0x100324564: add      x1, sp, #0xb8
0x100324568: mov      x0, x22
0x10032456c: bl       #0x1002eb318  ; -> _lockcrypto_cert_from_pem_data
0x100324570: mov      x28, x0
0x100324574: ldr      x0, [sp, #0xb8]
0x100324578: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032457c: mov      x19, x0
0x100324580: mov      x0, x25
0x100324584: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324588: str      x22, [sp, #0x48]
0x10032458c: cbz      x28, #0x100324cec
0x100324590: str      x19, [sp, #0xb0]
0x100324594: add      x2, sp, #0xb0
0x100324598: mov      w0, #0xe
0x10032459c: mov      w1, #0
0x1003245a0: bl       #0x10031125c  ; -> _copyRootCertificate
0x1003245a4: mov      x29, x29
0x1003245a8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003245ac: mov      x25, x0
0x1003245b0: ldr      x0, [sp, #0xb0]
0x1003245b4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1003245b8: mov      x23, x0
0x1003245bc: mov      x0, x19
0x1003245c0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003245c4: cbz      x25, #0x100324d2c
0x1003245c8: str      x23, [sp, #0xa8]
0x1003245cc: add      x1, sp, #0xa8
0x1003245d0: mov      x0, x25
0x1003245d4: bl       #0x1002eb318  ; -> _lockcrypto_cert_from_pem_data
0x1003245d8: mov      x22, x0
0x1003245dc: ldr      x0, [sp, #0xa8]
0x1003245e0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1003245e4: mov      x20, x0
0x1003245e8: mov      x0, x23
0x1003245ec: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003245f0: cbz      x22, #0x100324ebc
0x1003245f4: str      x20, [sp, #0xa0]
0x1003245f8: add      x2, sp, #0xa0
0x1003245fc: mov      w0, #0xc
0x100324600: mov      w1, #0
0x100324604: bl       #0x10031125c  ; -> _copyRootCertificate
0x100324608: mov      x29, x29
0x10032460c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324610: mov      x23, x0
0x100324614: ldr      x0, [sp, #0xa0]
0x100324618: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032461c: mov      x19, x0
0x100324620: mov      x0, x20
0x100324624: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324628: mov      x0, x25
0x10032462c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324630: cbz      x23, #0x100324f0c
0x100324634: str      x19, [sp, #0x98]
0x100324638: add      x1, sp, #0x98
0x10032463c: mov      x0, x23
0x100324640: bl       #0x1002eb318  ; -> _lockcrypto_cert_from_pem_data
0x100324644: mov      x20, x0
0x100324648: ldr      x0, [sp, #0x98]
0x10032464c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324650: mov      x24, x23
0x100324654: mov      x23, x0
0x100324658: mov      x0, x19
0x10032465c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324660: cbz      x20, #0x100324f5c
0x100324664: str      x24, [sp, #0x40]
0x100324668: str      x23, [sp, #0x90]
0x10032466c: add      x3, sp, #0x90
0x100324670: mov      x0, x28
0x100324674: mov      x1, x20
0x100324678: mov      x2, x22
0x10032467c: bl       #0x1002e9d28  ; -> _lockcrypto_verify_device_cert
0x100324680: mov      x24, x0
0x100324684: ldr      x0, [sp, #0x90]
0x100324688: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032468c: mov      x19, x0
0x100324690: mov      x0, x23
0x100324694: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324698: tbz      w24, #0, #0x100324fbc
0x10032469c: ldr      x8, [sp, #0x60]
0x1003246a0: stp      x8, x22, [x29, #-0x78]
0x1003246a4: adrp     x8, #0x1003fb000
0x1003246a8: ldr      x0, [x8, #0x118]
0x1003246ac: sub      x2, x29, #0x78
0x1003246b0: mov      w3, #2
0x1003246b4: bl       #0x10034f9c0  ; -> _objc_msgSend$arrayWithObjects:count:
0x1003246b8: mov      x29, x29
0x1003246bc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003246c0: str      x19, [sp, #0x88]
0x1003246c4: add      x1, sp, #0x88
0x1003246c8: str      x0, [sp, #0x30]
0x1003246cc: bl       #0x1002e92e4  ; -> _lockcrypto_extract_public_with_intermediate
0x1003246d0: mov      x23, x0
0x1003246d4: ldr      x0, [sp, #0x88]
0x1003246d8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1003246dc: mov      x24, x0
0x1003246e0: mov      x0, x19
0x1003246e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003246e8: cbz      x23, #0x10032500c
0x1003246ec: stp      x24, xzr, [sp, #0x10]
0x1003246f0: str      xzr, [sp, #0x38]
0x1003246f4: b        #0x100324974  ; -> _verify_activation_record_certificates+0x960
0x1003246f8: stur     xzr, [x29, #-0x80]
0x1003246fc: sub      x1, x29, #0x80
0x100324700: ldr      x0, [sp, #0x78]
0x100324704: bl       #0x1002eb318  ; -> _lockcrypto_cert_from_pem_data
0x100324708: mov      x25, x0
0x10032470c: ldur     x0, [x29, #-0x80]
0x100324710: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324714: mov      x24, x0
0x100324718: str      x25, [sp, #0x68]
0x10032471c: cbz      x25, #0x100324a4c
0x100324720: cbz      w22, #0x100324764
0x100324724: cmp      w23, #0
0x100324728: mov      w8, #2
0x10032472c: cinc     w0, w8, eq
0x100324730: stur     x24, [x29, #-0x88]
0x100324734: sub      x3, x29, #0x88
0x100324738: mov      w1, #2
0x10032473c: ldr      x2, [sp, #0x68]
0x100324740: bl       #0x1002d7fe8  ; -> _certificatePublicKeyMatchesSystemPublicKey
0x100324744: mov      x25, x0
0x100324748: ldur     x0, [x29, #-0x88]
0x10032474c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324750: mov      x23, x0
0x100324754: mov      x0, x24
0x100324758: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032475c: tbz      w25, #0, #0x100324c98
0x100324760: mov      x24, x23
0x100324764: stur     x24, [x29, #-0x90]
0x100324768: sub      x2, x29, #0x90
0x10032476c: ldr      x0, [sp, #0x78]
0x100324770: mov      x1, x21
0x100324774: bl       #0x1002da638  ; -> _verify_ucrt
0x100324778: mov      x25, x0
0x10032477c: ldur     x0, [x29, #-0x90]
0x100324780: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324784: mov      x23, x0
0x100324788: mov      x0, x24
0x10032478c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324790: sub      x8, x25, #3
0x100324794: cmn      x8, #3
0x100324798: b.hi     #0x100324b40
0x10032479c: adrp     x19, #0x1003bc000
0x1003247a0: add      x19, x19, #0xd11
0x1003247a4: mov      x0, x27
0x1003247a8: mov      w1, #5
0x1003247ac: mov      x2, #-1
0x1003247b0: mov      x3, x19
0x1003247b4: mov      w4, #0xaa
0x1003247b8: mov      x5, #0
0x1003247bc: mov      x6, #0
0x1003247c0: bl       #0x10030dbb0  ; -> _writeSplunkLog
0x1003247c4: adrp     x8, #0x1003d1000
0x1003247c8: add      x8, x8, #0x120
0x1003247cc: ldr      x2, [x8]
0x1003247d0: adrp     x5, #0x1003ec000
0x1003247d4: add      x5, x5, #0xb28  ; STR 'Failed to verify UCRT.'
0x1003247d8: mov      x0, x19
0x1003247dc: mov      w1, #0xab
0x1003247e0: b        #0x100324cb8  ; -> _verify_activation_record_certificates+0xca4
0x1003247e4: adrp     x8, #0x1003d1000
0x1003247e8: add      x8, x8, #0x120
0x1003247ec: ldr      x2, [x8]
0x1003247f0: adrp     x0, #0x1003bc000
0x1003247f4: add      x0, x0, #0xd11
0x1003247f8: adrp     x5, #0x1003f3000
0x1003247fc: add      x5, x5, #0x3e8  ; STR 'Failed to load activation certificate.'
0x100324800: mov      w1, #0xc1
0x100324804: mov      x3, #-1
0x100324808: mov      x4, x22
0x10032480c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324810: mov      x29, x29
0x100324814: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324818: mov      x27, x0
0x10032481c: mov      x0, x22
0x100324820: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324824: str      xzr, [sp, #0x40]
0x100324828: mov      x0, #0
0x10032482c: mov      x20, #0
0x100324830: b        #0x10032487c  ; -> _verify_activation_record_certificates+0x868
0x100324834: adrp     x8, #0x1003d1000
0x100324838: add      x8, x8, #0x120
0x10032483c: ldr      x2, [x8]
0x100324840: adrp     x0, #0x1003bc000
0x100324844: add      x0, x0, #0xd11
0x100324848: adrp     x5, #0x1003f3000
0x10032484c: add      x5, x5, #0x428  ; STR 'Failed to retrieve account token certificate from activation record.'
0x100324850: mov      w1, #0xde
0x100324854: mov      x3, #-1
0x100324858: mov      x4, #0
0x10032485c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324860: mov      x29, x29
0x100324864: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324868: mov      x27, x0
0x10032486c: mov      x0, x23
0x100324870: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324874: str      xzr, [sp, #0x40]
0x100324878: mov      x0, #0
0x10032487c: mov      x22, #0
0x100324880: mov      x23, #0
0x100324884: b        #0x1003248d4  ; -> _verify_activation_record_certificates+0x8c0
0x100324888: adrp     x8, #0x1003d1000
0x10032488c: add      x8, x8, #0x120
0x100324890: ldr      x2, [x8]
0x100324894: adrp     x0, #0x1003bc000
0x100324898: add      x0, x0, #0xd11
0x10032489c: adrp     x5, #0x1003ec000
0x1003248a0: add      x5, x5, #0x8e8  ; STR 'Failed to create certificate from pem data.'
0x1003248a4: mov      w1, #0xc7
0x1003248a8: mov      x3, #-1
0x1003248ac: mov      x4, x20
0x1003248b0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1003248b4: mov      x29, x29
0x1003248b8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003248bc: mov      x27, x0
0x1003248c0: mov      x0, x20
0x1003248c4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003248c8: mov      x0, #0
0x1003248cc: mov      x20, #0
0x1003248d0: mov      x22, #0
0x1003248d4: mov      x28, #0
0x1003248d8: str      xzr, [sp, #0x60]
0x1003248dc: stp      xzr, xzr, [sp, #0x30]
0x1003248e0: stp      xzr, xzr, [sp, #0x48]
0x1003248e4: b        #0x100324d84  ; -> _verify_activation_record_certificates+0xd70
0x1003248e8: adrp     x8, #0x1003d1000
0x1003248ec: add      x8, x8, #0x120
0x1003248f0: ldr      x2, [x8]
0x1003248f4: adrp     x0, #0x1003bc000
0x1003248f8: add      x0, x0, #0xd11
0x1003248fc: adrp     x5, #0x1003ec000
0x100324900: add      x5, x5, #0x8e8  ; STR 'Failed to create certificate from pem data.'
0x100324904: mov      w1, #0xe4
0x100324908: mov      x3, #-1
0x10032490c: mov      x4, x25
0x100324910: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324914: mov      x29, x29
0x100324918: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032491c: mov      x27, x0
0x100324920: mov      x0, x25
0x100324924: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324928: str      xzr, [sp, #0x40]
0x10032492c: mov      x0, #0
0x100324930: mov      x20, #0
0x100324934: mov      x22, #0
0x100324938: mov      x23, #0
0x10032493c: mov      x28, #0
0x100324940: str      xzr, [sp, #0x60]
0x100324944: b        #0x100324c3c  ; -> _verify_activation_record_certificates+0xc28
0x100324948: mov      x0, x24
0x10032494c: bl       #0x10034e48c  ; -> IMPORT _SecCertificateCopyKey
0x100324950: mov      x23, x0
0x100324954: cbz      x0, #0x100324be8
0x100324958: stp      x25, xzr, [sp, #0x10]
0x10032495c: stp      xzr, xzr, [sp, #0x38]
0x100324960: mov      x20, #0
0x100324964: mov      x22, #0
0x100324968: mov      x28, #0
0x10032496c: str      xzr, [sp, #0x30]
0x100324970: str      xzr, [sp, #0x48]
0x100324974: adrp     x8, #0x1003d1000
0x100324978: add      x8, x8, #0xa70
0x10032497c: ldr      x2, [x8]
0x100324980: ldr      x25, [sp, #0x70]
0x100324984: mov      x0, x25
0x100324988: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x10032498c: mov      x29, x29
0x100324990: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324994: mov      x19, x0
0x100324998: bl       #0x10033a1f0  ; -> _isNSData
0x10032499c: mov      x29, x29
0x1003249a0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003249a4: mov      x24, x0
0x1003249a8: mov      x0, x19
0x1003249ac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003249b0: cbz      x24, #0x100324af4
0x1003249b4: adrp     x8, #0x1003d1000
0x1003249b8: add      x8, x8, #0xa50
0x1003249bc: ldr      x2, [x8]
0x1003249c0: mov      x0, x25
0x1003249c4: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003249c8: mov      x29, x29
0x1003249cc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003249d0: mov      x27, x0
0x1003249d4: bl       #0x10033a1f0  ; -> _isNSData
0x1003249d8: mov      x29, x29
0x1003249dc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003249e0: mov      x19, x0
0x1003249e4: mov      x0, x27
0x1003249e8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003249ec: str      x24, [sp, #0x28]
0x1003249f0: cbz      x19, #0x100324b4c
0x1003249f4: str      w26, [sp, #0xc]
0x1003249f8: ldr      x26, [sp, #0x10]
0x1003249fc: str      x26, [sp, #0x80]
0x100324a00: add      x3, sp, #0x80
0x100324a04: mov      x0, x23
0x100324a08: mov      x1, x19
0x100324a0c: mov      x2, x24
0x100324a10: bl       #0x1002e8e7c  ; -> _lockcrypto_verify
0x100324a14: mov      x25, x0
0x100324a18: ldr      x0, [sp, #0x80]
0x100324a1c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100324a20: mov      x27, x0
0x100324a24: mov      x0, x26
0x100324a28: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324a2c: tbz      w25, #0, #0x100324c48
0x100324a30: mov      x24, x28
0x100324a34: ldr      w8, [sp, #0xc]
0x100324a38: tst      w8, #1
0x100324a3c: mov      w8, #1
0x100324a40: cinc     x25, x8, ne
0x100324a44: ldr      x0, [sp, #0x18]
0x100324a48: b        #0x100324dc0  ; -> _verify_activation_record_certificates+0xdac
0x100324a4c: adrp     x8, #0x1003d1000
0x100324a50: add      x8, x8, #0x120
0x100324a54: ldr      x2, [x8]
0x100324a58: adrp     x0, #0x1003bc000
0x100324a5c: add      x0, x0, #0xd11
0x100324a60: adrp     x5, #0x1003ec000
0x100324a64: add      x5, x5, #0x8e8  ; STR 'Failed to create certificate from pem data.'
0x100324a68: mov      w1, #0x9d
0x100324a6c: mov      x3, #-1
0x100324a70: mov      x4, x24
0x100324a74: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324a78: mov      x29, x29
0x100324a7c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324a80: mov      x27, x0
0x100324a84: mov      x0, x24
0x100324a88: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324a8c: b        #0x100324378  ; -> _verify_activation_record_certificates+0x364
0x100324a90: adrp     x8, #0x1003d1000
0x100324a94: add      x8, x8, #0x120
0x100324a98: ldr      x2, [x8]
0x100324a9c: adrp     x0, #0x1003bc000
0x100324aa0: add      x0, x0, #0xd11
0x100324aa4: adrp     x5, #0x1003f3000
0x100324aa8: add      x5, x5, #0x408  ; STR 'Failed to extract the public key from the factory cert chain.'
0x100324aac: mov      w1, #0xd5
0x100324ab0: mov      x3, #-1
0x100324ab4: mov      x4, x22
0x100324ab8: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324abc: mov      x29, x29
0x100324ac0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324ac4: mov      x27, x0
0x100324ac8: mov      x0, x22
0x100324acc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324ad0: mov      x20, #0
0x100324ad4: mov      x22, #0
0x100324ad8: mov      x28, #0
0x100324adc: str      xzr, [sp, #0x60]
0x100324ae0: stp      xzr, xzr, [sp, #0x28]
0x100324ae4: stp      xzr, xzr, [sp, #0x48]
0x100324ae8: mov      x19, #0
0x100324aec: mov      w25, #6
0x100324af0: b        #0x100324c90  ; -> _verify_activation_record_certificates+0xc7c
0x100324af4: adrp     x8, #0x1003d1000
0x100324af8: add      x8, x8, #0x120
0x100324afc: ldr      x2, [x8]
0x100324b00: adrp     x0, #0x1003bc000
0x100324b04: add      x0, x0, #0xd11
0x100324b08: adrp     x5, #0x1003f3000
0x100324b0c: add      x5, x5, #0x4e8  ; STR 'Failed to retrieve account token from activation record.'
0x100324b10: mov      w1, #0x138
0x100324b14: mov      x3, #-2
0x100324b18: mov      x4, #0
0x100324b1c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324b20: mov      x29, x29
0x100324b24: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324b28: mov      x27, x0
0x100324b2c: ldr      x0, [sp, #0x10]
0x100324b30: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324b34: str      xzr, [sp, #0x28]
0x100324b38: mov      x19, #0
0x100324b3c: b        #0x100324b8c  ; -> _verify_activation_record_certificates+0xb78
0x100324b40: cmp      x25, #2
0x100324b44: cset     w26, eq
0x100324b48: b        #0x1003243c0  ; -> _verify_activation_record_certificates+0x3ac
0x100324b4c: adrp     x8, #0x1003d1000
0x100324b50: add      x8, x8, #0x120
0x100324b54: ldr      x2, [x8]
0x100324b58: adrp     x0, #0x1003bc000
0x100324b5c: add      x0, x0, #0xd11
0x100324b60: adrp     x5, #0x1003f3000
0x100324b64: add      x5, x5, #0x508  ; STR 'Failed to retrieve account token signature from activation record.'
0x100324b68: mov      w1, #0x13e
0x100324b6c: mov      x3, #-2
0x100324b70: mov      x4, #0
0x100324b74: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324b78: mov      x29, x29
0x100324b7c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324b80: mov      x27, x0
0x100324b84: ldr      x0, [sp, #0x10]
0x100324b88: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324b8c: mov      w25, #5
0x100324b90: b        #0x100324c90  ; -> _verify_activation_record_certificates+0xc7c
0x100324b94: adrp     x8, #0x1003d1000
0x100324b98: add      x8, x8, #0x120
0x100324b9c: ldr      x2, [x8]
0x100324ba0: adrp     x0, #0x1003bc000
0x100324ba4: add      x0, x0, #0xd11
0x100324ba8: adrp     x5, #0x1003f3000
0x100324bac: add      x5, x5, #0x448  ; STR 'Failed to retrieve device certificate from activation record.'
0x100324bb0: mov      w1, #0xed
0x100324bb4: mov      x3, #-1
0x100324bb8: mov      x4, #0
0x100324bbc: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324bc0: mov      x29, x29
0x100324bc4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324bc8: mov      x27, x0
0x100324bcc: mov      x0, x25
0x100324bd0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324bd4: str      xzr, [sp, #0x40]
0x100324bd8: mov      x0, #0
0x100324bdc: mov      x20, #0
0x100324be0: mov      x23, #0
0x100324be4: b        #0x100324c38  ; -> _verify_activation_record_certificates+0xc24
0x100324be8: adrp     x8, #0x1003d1000
0x100324bec: add      x8, x8, #0x120
0x100324bf0: ldr      x2, [x8]
0x100324bf4: adrp     x0, #0x1003bc000
0x100324bf8: add      x0, x0, #0xd11
0x100324bfc: adrp     x5, #0x1003ec000
0x100324c00: add      x5, x5, #0x668  ; STR 'Failed to retrieve certificate public key.'
0x100324c04: mov      w1, #0x12c
0x100324c08: mov      x3, #-1
0x100324c0c: mov      x4, #0
0x100324c10: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324c14: mov      x29, x29
0x100324c18: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324c1c: mov      x27, x0
0x100324c20: mov      x0, x25
0x100324c24: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324c28: str      xzr, [sp, #0x40]
0x100324c2c: mov      x0, #0
0x100324c30: mov      x20, #0
0x100324c34: mov      x22, #0
0x100324c38: mov      x28, #0
0x100324c3c: stp      xzr, xzr, [sp, #0x30]
0x100324c40: str      xzr, [sp, #0x48]
0x100324c44: b        #0x100324d84  ; -> _verify_activation_record_certificates+0xd70
0x100324c48: adrp     x8, #0x1003d1000
0x100324c4c: add      x8, x8, #0x120
0x100324c50: ldr      x2, [x8]
0x100324c54: adrp     x0, #0x1003bc000
0x100324c58: add      x0, x0, #0xd11
0x100324c5c: adrp     x5, #0x1003f3000
0x100324c60: add      x5, x5, #0x528  ; STR 'Failed to verify account token signature.'
0x100324c64: mov      w1, #0x143
0x100324c68: mov      x3, #-1
0x100324c6c: mov      x4, x27
0x100324c70: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324c74: mov      x29, x29
0x100324c78: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324c7c: mov      x24, x0
0x100324c80: mov      x0, x27
0x100324c84: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324c88: mov      w25, #5
0x100324c8c: mov      x27, x24
0x100324c90: ldr      x0, [sp, #0x18]
0x100324c94: b        #0x100324d90  ; -> _verify_activation_record_certificates+0xd7c
0x100324c98: adrp     x8, #0x1003d1000
0x100324c9c: add      x8, x8, #0x120
0x100324ca0: ldr      x2, [x8]
0x100324ca4: adrp     x0, #0x1003bc000
0x100324ca8: add      x0, x0, #0xd11
0x100324cac: adrp     x5, #0x1003ec000
0x100324cb0: add      x5, x5, #0xb08  ; STR 'UCRT public key does not match UIK public key.'
0x100324cb4: mov      w1, #0xa3
0x100324cb8: mov      x3, #-1
0x100324cbc: mov      x4, x23
0x100324cc0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324cc4: mov      x29, x29
0x100324cc8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324ccc: mov      x27, x0
0x100324cd0: mov      x0, x23
0x100324cd4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324cd8: str      xzr, [sp, #0x40]
0x100324cdc: mov      x0, #0
0x100324ce0: mov      x20, #0
0x100324ce4: mov      x22, #0
0x100324ce8: b        #0x10032438c  ; -> _verify_activation_record_certificates+0x378
0x100324cec: adrp     x8, #0x1003d1000
0x100324cf0: add      x8, x8, #0x120
0x100324cf4: ldr      x2, [x8]
0x100324cf8: adrp     x0, #0x1003bc000
0x100324cfc: add      x0, x0, #0xd11
0x100324d00: adrp     x5, #0x1003ec000
0x100324d04: add      x5, x5, #0x8e8  ; STR 'Failed to create certificate from pem data.'
0x100324d08: mov      w1, #0xf3
0x100324d0c: mov      x3, #-1
0x100324d10: mov      x4, x19
0x100324d14: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324d18: mov      x29, x29
0x100324d1c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324d20: mov      x27, x0
0x100324d24: mov      x0, x19
0x100324d28: b        #0x100324d68  ; -> _verify_activation_record_certificates+0xd54
0x100324d2c: adrp     x8, #0x1003d1000
0x100324d30: add      x8, x8, #0x120
0x100324d34: ldr      x2, [x8]
0x100324d38: adrp     x0, #0x1003bc000
0x100324d3c: add      x0, x0, #0xd11
0x100324d40: adrp     x5, #0x1003f3000
0x100324d44: add      x5, x5, #0x468  ; STR 'Failed to load iPhone CA certificate.'
0x100324d48: mov      w1, #0xfd
0x100324d4c: mov      x3, #-1
0x100324d50: mov      x4, x23
0x100324d54: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324d58: mov      x29, x29
0x100324d5c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324d60: mov      x27, x0
0x100324d64: mov      x0, x23
0x100324d68: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324d6c: str      xzr, [sp, #0x40]
0x100324d70: mov      x0, #0
0x100324d74: mov      x20, #0
0x100324d78: mov      x22, #0
0x100324d7c: mov      x23, #0
0x100324d80: stp      xzr, xzr, [sp, #0x30]
0x100324d84: str      xzr, [sp, #0x28]
0x100324d88: mov      x19, #0
0x100324d8c: mov      w25, #6
0x100324d90: mov      x24, x28
0x100324d94: ldr      x28, [sp, #0x20]
0x100324d98: cbz      x28, #0x100324dc0
0x100324d9c: mov      x26, x20
0x100324da0: mov      x20, x22
0x100324da4: mov      x22, x0
0x100324da8: mov      x0, x27
0x100324dac: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x100324db0: mov      x0, x22
0x100324db4: mov      x22, x20
0x100324db8: mov      x20, x26
0x100324dbc: str      x27, [x28]
0x100324dc0: cbz      x0, #0x100324dc8
0x100324dc4: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x100324dc8: cbz      x20, #0x100324dd4
0x100324dcc: mov      x0, x20
0x100324dd0: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x100324dd4: ldr      x20, [sp, #0x60]
0x100324dd8: cbz      x22, #0x100324de4
0x100324ddc: mov      x0, x22
0x100324de0: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x100324de4: cbz      x23, #0x100324df0
0x100324de8: mov      x0, x23
0x100324dec: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x100324df0: ldr      x22, [sp, #0x68]
0x100324df4: cbz      x24, #0x100324e00
0x100324df8: mov      x0, x24
0x100324dfc: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x100324e00: cbz      x20, #0x100324e0c
0x100324e04: mov      x0, x20
0x100324e08: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x100324e0c: ldr      x20, [sp, #0x70]
0x100324e10: ldr      x23, [sp, #0x28]
0x100324e14: cbz      x22, #0x100324e20
0x100324e18: mov      x0, x22
0x100324e1c: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x100324e20: mov      x0, x19
0x100324e24: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e28: mov      x0, x23
0x100324e2c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e30: ldr      x0, [sp, #0x50]
0x100324e34: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e38: ldr      x0, [sp, #0x48]
0x100324e3c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e40: ldr      x0, [sp, #0x30]
0x100324e44: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e48: ldr      x0, [sp, #0x38]
0x100324e4c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e50: ldr      x0, [sp, #0x78]
0x100324e54: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e58: ldr      x0, [sp, #0x40]
0x100324e5c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e60: mov      x0, x27
0x100324e64: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e68: mov      x0, x21
0x100324e6c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e70: mov      x0, x20
0x100324e74: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e78: ldr      x0, [sp, #0x58]
0x100324e7c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324e80: ldur     x8, [x29, #-0x60]
0x100324e84: adrp     x9, #0x1003fb000
0x100324e88: ldr      x9, [x9, #0x4a8]
0x100324e8c: ldr      x9, [x9]
0x100324e90: cmp      x9, x8
0x100324e94: b.ne     #0x100325064
0x100324e98: mov      x0, x25
0x100324e9c: ldp      x29, x30, [sp, #0x170]
0x100324ea0: ldp      x20, x19, [sp, #0x160]
0x100324ea4: ldp      x22, x21, [sp, #0x150]
0x100324ea8: ldp      x24, x23, [sp, #0x140]
0x100324eac: ldp      x26, x25, [sp, #0x130]
0x100324eb0: ldp      x28, x27, [sp, #0x120]
0x100324eb4: add      sp, sp, #0x180
0x100324eb8: retab    
0x100324ebc: str      x25, [sp, #0x40]
0x100324ec0: adrp     x8, #0x1003d1000
0x100324ec4: add      x8, x8, #0x120
0x100324ec8: ldr      x2, [x8]
0x100324ecc: adrp     x0, #0x1003bc000
0x100324ed0: add      x0, x0, #0xd11
0x100324ed4: adrp     x5, #0x1003ec000
0x100324ed8: add      x5, x5, #0x8e8  ; STR 'Failed to create certificate from pem data.'
0x100324edc: mov      w1, #0x103
0x100324ee0: mov      x3, #-1
0x100324ee4: mov      x4, x20
0x100324ee8: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324eec: mov      x29, x29
0x100324ef0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324ef4: mov      x27, x0
0x100324ef8: mov      x0, x20
0x100324efc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324f00: mov      x0, #0
0x100324f04: mov      x20, #0
0x100324f08: b        #0x100324d7c  ; -> _verify_activation_record_certificates+0xd68
0x100324f0c: adrp     x8, #0x1003d1000
0x100324f10: add      x8, x8, #0x120
0x100324f14: ldr      x2, [x8]
0x100324f18: adrp     x0, #0x1003bc000
0x100324f1c: add      x0, x0, #0xd11
0x100324f20: adrp     x5, #0x1003f3000
0x100324f24: add      x5, x5, #0x488  ; STR 'Failed to load device CA certificate.'
0x100324f28: mov      w1, #0x10d
0x100324f2c: mov      x3, #-1
0x100324f30: mov      x4, x19
0x100324f34: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324f38: mov      x29, x29
0x100324f3c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324f40: mov      x27, x0
0x100324f44: mov      x0, x19
0x100324f48: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324f4c: str      xzr, [sp, #0x40]
0x100324f50: mov      x0, #0
0x100324f54: mov      x20, #0
0x100324f58: b        #0x100324d80  ; -> _verify_activation_record_certificates+0xd6c
0x100324f5c: adrp     x8, #0x1003d1000
0x100324f60: add      x8, x8, #0x120
0x100324f64: ldr      x2, [x8]
0x100324f68: adrp     x0, #0x1003bc000
0x100324f6c: add      x0, x0, #0xd11
0x100324f70: adrp     x5, #0x1003ec000
0x100324f74: add      x5, x5, #0x8e8  ; STR 'Failed to create certificate from pem data.'
0x100324f78: mov      w1, #0x113
0x100324f7c: mov      x3, #-1
0x100324f80: mov      x4, x23
0x100324f84: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324f88: mov      x29, x29
0x100324f8c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324f90: mov      x27, x0
0x100324f94: mov      x0, x23
0x100324f98: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324f9c: mov      x0, #0
0x100324fa0: mov      x23, #0
0x100324fa4: stp      xzr, xzr, [sp, #0x30]
0x100324fa8: str      xzr, [sp, #0x28]
0x100324fac: mov      x19, #0
0x100324fb0: mov      w25, #6
0x100324fb4: str      x24, [sp, #0x40]
0x100324fb8: b        #0x100324d90  ; -> _verify_activation_record_certificates+0xd7c
0x100324fbc: adrp     x8, #0x1003d1000
0x100324fc0: add      x8, x8, #0x120
0x100324fc4: ldr      x2, [x8]
0x100324fc8: adrp     x0, #0x1003bc000
0x100324fcc: add      x0, x0, #0xd11
0x100324fd0: adrp     x5, #0x1003f3000
0x100324fd4: add      x5, x5, #0x4a8  ; STR 'Failed to verify device certificate.'
0x100324fd8: mov      w1, #0x11c
0x100324fdc: mov      x3, #-1
0x100324fe0: mov      x4, x19
0x100324fe4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100324fe8: mov      x29, x29
0x100324fec: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100324ff0: mov      x27, x0
0x100324ff4: mov      x0, x19
0x100324ff8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100324ffc: mov      x0, #0
0x100325000: mov      x23, #0
0x100325004: stp      xzr, xzr, [sp, #0x30]
0x100325008: b        #0x100325054  ; -> _verify_activation_record_certificates+0x1040
0x10032500c: adrp     x8, #0x1003d1000
0x100325010: add      x8, x8, #0x120
0x100325014: ldr      x2, [x8]
0x100325018: adrp     x0, #0x1003bc000
0x10032501c: add      x0, x0, #0xd11
0x100325020: adrp     x5, #0x1003f3000
0x100325024: add      x5, x5, #0x4c8  ; STR 'Failed to extract public key from production cert chain.'
0x100325028: mov      w1, #0x126
0x10032502c: mov      x3, #-1
0x100325030: mov      x4, x24
0x100325034: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100325038: mov      x29, x29
0x10032503c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325040: mov      x27, x0
0x100325044: mov      x0, x24
0x100325048: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032504c: mov      x0, #0
0x100325050: str      xzr, [sp, #0x38]
0x100325054: str      xzr, [sp, #0x28]
0x100325058: mov      x19, #0
0x10032505c: mov      w25, #7
0x100325060: b        #0x100324d90  ; -> _verify_activation_record_certificates+0xd7c
0x100325064: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail
0x100325068: pacibsp  
0x10032506c: sub      sp, sp, #0xf0
0x100325070: stp      x28, x27, [sp, #0x90]
0x100325074: stp      x26, x25, [sp, #0xa0]
0x100325078: stp      x24, x23, [sp, #0xb0]
0x10032507c: stp      x22, x21, [sp, #0xc0]
0x100325080: stp      x20, x19, [sp, #0xd0]
0x100325084: stp      x29, x30, [sp, #0xe0]
0x100325088: add      x29, sp, #0xe0
0x10032508c: str      x3, [sp, #0x40]
0x100325090: mov      x19, x2
0x100325094: mov      x20, x1
0x100325098: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032509c: str      x0, [sp, #0x60]
0x1003250a0: mov      x0, x20
0x1003250a4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1003250a8: mov      x20, x0
0x1003250ac: mov      x0, x19
0x1003250b0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1003250b4: mov      x21, x0
0x1003250b8: stur     x20, [x29, #-0x68]
0x1003250bc: mov      x0, x20
0x1003250c0: bl       #0x10033a108  ; -> _isNSDictionary
0x1003250c4: mov      x29, x29
0x1003250c8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003250cc: mov      x19, x0
0x1003250d0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003250d4: cbz      x19, #0x10032514c
0x1003250d8: cbz      x21, #0x100325170
0x1003250dc: adrp     x8, #0x1003d1000
0x1003250e0: add      x8, x8, #0x6a8
0x1003250e4: ldr      x19, [x8]
0x1003250e8: mov      x0, x21
0x1003250ec: mov      x2, x19
0x1003250f0: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003250f4: mov      x29, x29
0x1003250f8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003250fc: mov      x22, x0
0x100325100: bl       #0x10000240c  ; -> _isNSNumber
0x100325104: mov      x29, x29
0x100325108: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032510c: mov      x23, x0
0x100325110: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325114: mov      x0, x22
0x100325118: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032511c: cbz      x23, #0x100325178
0x100325120: mov      x0, x21
0x100325124: mov      x2, x19
0x100325128: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x10032512c: mov      x29, x29
0x100325130: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325134: mov      x19, x0
0x100325138: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x10032513c: mov      x26, x0
0x100325140: mov      x0, x19
0x100325144: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325148: b        #0x10032517c  ; -> _verify_activation_record+0x114
0x10032514c: adrp     x0, #0x1003bc000
0x100325150: add      x0, x0, #0xfd8
0x100325154: adrp     x2, #0x1003f3000
0x100325158: add      x2, x2, #0x548  ; STR 'activation record is invalid'
0x10032515c: mov      w1, #0
0x100325160: bl       #0x1002d7aec  ; -> _maLog
0x100325164: mov      x28, #0
0x100325168: mov      x23, #0
0x10032516c: b        #0x1003252c4  ; -> _verify_activation_record+0x25c
0x100325170: mov      w26, #0
0x100325174: b        #0x1003251ec  ; -> _verify_activation_record+0x184
0x100325178: mov      w26, #0
0x10032517c: adrp     x8, #0x1003d1000
0x100325180: add      x8, x8, #0x6b8
0x100325184: ldr      x19, [x8]
0x100325188: mov      x0, x21
0x10032518c: mov      x2, x19
0x100325190: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325194: mov      x29, x29
0x100325198: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032519c: mov      x23, x0
0x1003251a0: bl       #0x10000240c  ; -> _isNSNumber
0x1003251a4: mov      x29, x29
0x1003251a8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003251ac: mov      x24, x0
0x1003251b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003251b4: mov      x0, x23
0x1003251b8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003251bc: cbz      x24, #0x1003251ec
0x1003251c0: mov      x0, x21
0x1003251c4: mov      x2, x19
0x1003251c8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003251cc: mov      x29, x29
0x1003251d0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003251d4: mov      x19, x0
0x1003251d8: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1003251dc: mov      x22, x0
0x1003251e0: mov      x0, x19
0x1003251e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003251e8: b        #0x1003251f0  ; -> _verify_activation_record+0x188
0x1003251ec: mov      w22, #0
0x1003251f0: stur     xzr, [x29, #-0x58]
0x1003251f4: sub      x1, x29, #0x58
0x1003251f8: ldur     x0, [x29, #-0x68]
0x1003251fc: bl       #0x100323e34  ; -> _extract_account_token
0x100325200: mov      x29, x29
0x100325204: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325208: mov      x23, x0
0x10032520c: ldur     x0, [x29, #-0x58]
0x100325210: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x100325214: mov      x19, x0
0x100325218: cbz      x23, #0x100325284
0x10032521c: str      w22, [sp, #0x14]
0x100325220: str      x19, [sp, #0x18]
0x100325224: adrp     x8, #0x1003d1000
0x100325228: add      x8, x8, #0x9b0
0x10032522c: ldr      x19, [x8]
0x100325230: mov      x0, x21
0x100325234: mov      x2, x19
0x100325238: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x10032523c: mov      x29, x29
0x100325240: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325244: mov      x24, x0
0x100325248: bl       #0x100002480  ; -> _isNSString
0x10032524c: mov      x29, x29
0x100325250: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325254: mov      x25, x0
0x100325258: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032525c: mov      x0, x24
0x100325260: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325264: cbz      x25, #0x1003252ec
0x100325268: mov      x0, x21
0x10032526c: mov      x2, x19
0x100325270: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325274: mov      x29, x29
0x100325278: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032527c: str      x0, [sp, #0x58]
0x100325280: b        #0x1003252f0  ; -> _verify_activation_record+0x288
0x100325284: adrp     x8, #0x1003d1000
0x100325288: add      x8, x8, #0x120
0x10032528c: ldr      x2, [x8]
0x100325290: adrp     x0, #0x1003bc000
0x100325294: add      x0, x0, #0xfd8
0x100325298: adrp     x5, #0x1003f0000
0x10032529c: add      x5, x5, #0x2a8  ; STR 'Failed to retrieve account token.'
0x1003252a0: mov      w1, #0x197
0x1003252a4: mov      x3, #-1
0x1003252a8: mov      x4, x19
0x1003252ac: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1003252b0: mov      x29, x29
0x1003252b4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003252b8: mov      x28, x0
0x1003252bc: mov      x0, x19
0x1003252c0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003252c4: stp      xzr, xzr, [sp, #0x50]
0x1003252c8: stp      xzr, xzr, [sp, #0x68]
0x1003252cc: mov      x20, #0
0x1003252d0: mov      x22, #0
0x1003252d4: mov      x27, #0
0x1003252d8: str      xzr, [sp, #0x48]
0x1003252dc: mov      x24, #0
0x1003252e0: mov      x25, #0
0x1003252e4: mov      w19, #3
0x1003252e8: b        #0x100325598  ; -> _verify_activation_record+0x530
0x1003252ec: str      xzr, [sp, #0x58]
0x1003252f0: adrp     x28, #0x1003fb000
0x1003252f4: ldr      x0, [x28, #0x40]
0x1003252f8: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1003252fc: mov      x29, x29
0x100325300: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325304: mov      x24, x0
0x100325308: adrp     x25, #0x1003ed000
0x10032530c: add      x25, x25, #0x5c8  ; STR 'SerialNumber'
0x100325310: mov      x2, x25
0x100325314: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x100325318: mov      x20, x0
0x10032531c: mov      x0, x24
0x100325320: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325324: ldr      x0, [x28, #0x40]
0x100325328: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x10032532c: mov      x29, x29
0x100325330: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325334: mov      x24, x0
0x100325338: adrp     x27, #0x1003ed000
0x10032533c: add      x27, x27, #0x608  ; STR 'UniqueDeviceID'
0x100325340: mov      x2, x27
0x100325344: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x100325348: mov      x22, x0
0x10032534c: mov      x0, x24
0x100325350: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325354: mov      x0, x23
0x100325358: mov      x2, x19
0x10032535c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325360: mov      x29, x29
0x100325364: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325368: str      x0, [sp, #0x28]
0x10032536c: mov      x0, x23
0x100325370: mov      x2, x25
0x100325374: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325378: mov      x29, x29
0x10032537c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325380: mov      x19, x0
0x100325384: mov      x0, x23
0x100325388: mov      x2, x27
0x10032538c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325390: mov      x29, x29
0x100325394: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325398: str      x0, [sp, #0x70]
0x10032539c: adrp     x2, #0x1003ed000
0x1003253a0: add      x2, x2, #0x648  ; STR 'MobileEquipmentIdentifier'
0x1003253a4: mov      x0, x23
0x1003253a8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003253ac: mov      x29, x29
0x1003253b0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003253b4: str      x0, [sp, #0x20]
0x1003253b8: adrp     x2, #0x1003ed000
0x1003253bc: add      x2, x2, #0x48  ; STR 'InternationalMobileEquipmentIdentity'
0x1003253c0: mov      x0, x23
0x1003253c4: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003253c8: mov      x29, x29
0x1003253cc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003253d0: str      x0, [sp, #0x30]
0x1003253d4: str      x20, [sp, #0x68]
0x1003253d8: mov      x0, x20
0x1003253dc: bl       #0x100002480  ; -> _isNSString
0x1003253e0: mov      x29, x29
0x1003253e4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003253e8: mov      x24, x0
0x1003253ec: str      x19, [sp, #0x48]
0x1003253f0: cbz      x0, #0x100325430
0x1003253f4: mov      x0, x19
0x1003253f8: bl       #0x100002480  ; -> _isNSString
0x1003253fc: mov      x29, x29
0x100325400: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325404: mov      x25, x0
0x100325408: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032540c: mov      x0, x24
0x100325410: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325414: cbz      x25, #0x10032542c
0x100325418: ldr      x0, [sp, #0x68]
0x10032541c: mov      x2, x19
0x100325420: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x100325424: mov      x24, x0
0x100325428: b        #0x100325430  ; -> _verify_activation_record+0x3c8
0x10032542c: mov      w24, #0
0x100325430: mov      x20, x22
0x100325434: mov      x0, x22
0x100325438: bl       #0x100002480  ; -> _isNSString
0x10032543c: mov      x29, x29
0x100325440: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325444: cbz      x0, #0x100325544
0x100325448: mov      x25, x0
0x10032544c: ldr      x0, [sp, #0x70]
0x100325450: bl       #0x100002480  ; -> _isNSString
0x100325454: mov      x29, x29
0x100325458: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032545c: mov      x27, x0
0x100325460: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325464: mov      x0, x25
0x100325468: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032546c: cbz      x27, #0x100325544
0x100325470: mov      x0, x20
0x100325474: ldr      x2, [sp, #0x70]
0x100325478: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x10032547c: and      w8, w24, w0
0x100325480: tbz      w8, #0, #0x100325544
0x100325484: cbz      w26, #0x100325654
0x100325488: ldr      x0, [x28, #0x40]
0x10032548c: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x100325490: mov      x29, x29
0x100325494: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325498: mov      x22, x0
0x10032549c: adrp     x2, #0x1003ed000
0x1003254a0: add      x2, x2, #0x648  ; STR 'MobileEquipmentIdentifier'
0x1003254a4: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1003254a8: str      x0, [sp, #0x38]
0x1003254ac: mov      x0, x22
0x1003254b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003254b4: ldr      x0, [x28, #0x40]
0x1003254b8: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1003254bc: mov      x29, x29
0x1003254c0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003254c4: mov      x22, x0
0x1003254c8: adrp     x2, #0x1003ed000
0x1003254cc: add      x2, x2, #0x48  ; STR 'InternationalMobileEquipmentIdentity'
0x1003254d0: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1003254d4: mov      x24, x0
0x1003254d8: mov      x0, x22
0x1003254dc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003254e0: ldr      x19, [sp, #0x30]
0x1003254e4: orr      x8, x24, x19
0x1003254e8: str      x24, [sp, #0x50]
0x1003254ec: cbz      x8, #0x100325664
0x1003254f0: mov      x0, x24
0x1003254f4: bl       #0x100002480  ; -> _isNSString
0x1003254f8: mov      x29, x29
0x1003254fc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325500: ldp      x24, x27, [sp, #0x20]
0x100325504: cbz      x0, #0x100325670
0x100325508: mov      x22, x0
0x10032550c: mov      x0, x19
0x100325510: bl       #0x100002480  ; -> _isNSString
0x100325514: mov      x29, x29
0x100325518: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032551c: mov      x25, x0
0x100325520: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325524: mov      x0, x22
0x100325528: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032552c: cbz      x25, #0x100325670
0x100325530: ldr      x0, [sp, #0x50]
0x100325534: mov      x2, x19
0x100325538: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x10032553c: mov      x19, x0
0x100325540: b        #0x100325674  ; -> _verify_activation_record+0x60c
0x100325544: adrp     x8, #0x1003d1000
0x100325548: add      x8, x8, #0x120
0x10032554c: ldr      x2, [x8]
0x100325550: adrp     x0, #0x1003bc000
0x100325554: add      x0, x0, #0xfd8
0x100325558: adrp     x5, #0x1003f3000
0x10032555c: add      x5, x5, #0x568  ; STR 'Invalid Serial/UDID.'
0x100325560: mov      w1, #0x1ba
0x100325564: mov      x3, #-1
0x100325568: mov      x4, #0
0x10032556c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100325570: mov      x29, x29
0x100325574: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325578: mov      x28, x0
0x10032557c: ldr      x0, [sp, #0x18]
0x100325580: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325584: mov      x22, #0
0x100325588: str      xzr, [sp, #0x50]
0x10032558c: mov      w19, #4
0x100325590: ldp      x24, x27, [sp, #0x20]
0x100325594: ldr      x25, [sp, #0x30]
0x100325598: ldr      x8, [sp, #0x40]
0x10032559c: cbz      x8, #0x1003255b8
0x1003255a0: mov      x0, x28
0x1003255a4: str      x22, [sp, #0x38]
0x1003255a8: mov      x26, x8
0x1003255ac: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1003255b0: str      x28, [x26]
0x1003255b4: ldr      x22, [sp, #0x38]
0x1003255b8: mov      x0, x25
0x1003255bc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003255c0: mov      x0, x24
0x1003255c4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003255c8: ldr      x0, [sp, #0x70]
0x1003255cc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003255d0: ldr      x0, [sp, #0x48]
0x1003255d4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003255d8: mov      x0, x27
0x1003255dc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003255e0: ldr      x0, [sp, #0x50]
0x1003255e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003255e8: mov      x0, x22
0x1003255ec: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003255f0: mov      x0, x20
0x1003255f4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003255f8: ldr      x0, [sp, #0x68]
0x1003255fc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325600: ldr      x0, [sp, #0x58]
0x100325604: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325608: mov      x0, x23
0x10032560c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325610: mov      x0, x28
0x100325614: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325618: mov      x0, x21
0x10032561c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325620: ldur     x0, [x29, #-0x68]
0x100325624: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325628: ldr      x0, [sp, #0x60]
0x10032562c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325630: mov      x0, x19
0x100325634: ldp      x29, x30, [sp, #0xe0]
0x100325638: ldp      x20, x19, [sp, #0xd0]
0x10032563c: ldp      x22, x21, [sp, #0xc0]
0x100325640: ldp      x24, x23, [sp, #0xb0]
0x100325644: ldp      x26, x25, [sp, #0xa0]
0x100325648: ldp      x28, x27, [sp, #0x90]
0x10032564c: add      sp, sp, #0xf0
0x100325650: retab    
0x100325654: str      xzr, [sp, #0x38]
0x100325658: str      xzr, [sp, #0x50]
0x10032565c: ldp      x24, x27, [sp, #0x20]
0x100325660: b        #0x1003256e0  ; -> _verify_activation_record+0x678
0x100325664: mov      w19, #1
0x100325668: ldp      x24, x27, [sp, #0x20]
0x10032566c: b        #0x100325674  ; -> _verify_activation_record+0x60c
0x100325670: mov      w19, #0
0x100325674: ldr      x0, [sp, #0x38]
0x100325678: orr      x8, x0, x24
0x10032567c: cbz      x8, #0x1003256cc
0x100325680: bl       #0x100002480  ; -> _isNSString
0x100325684: mov      x29, x29
0x100325688: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032568c: mov      x25, x0
0x100325690: cbz      x0, #0x1003256d0
0x100325694: mov      x0, x24
0x100325698: bl       #0x100002480  ; -> _isNSString
0x10032569c: mov      x29, x29
0x1003256a0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003256a4: mov      x22, x0
0x1003256a8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003256ac: mov      x0, x25
0x1003256b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1003256b4: cbz      x22, #0x100325818
0x1003256b8: ldr      x0, [sp, #0x38]
0x1003256bc: mov      x2, x24
0x1003256c0: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1003256c4: mov      x25, x0
0x1003256c8: b        #0x1003256d0  ; -> _verify_activation_record+0x668
0x1003256cc: mov      w25, #1
0x1003256d0: ldr      w8, [sp, #0x14]
0x1003256d4: tbz      w8, #0, #0x100325768
0x1003256d8: and      w8, w19, w25
0x1003256dc: tbz      w8, #0, #0x1003257c8
0x1003256e0: ldr      x25, [sp, #0x30]
0x1003256e4: ldr      x22, [sp, #0x18]
0x1003256e8: stur     x22, [x29, #-0x60]
0x1003256ec: sub      x3, x29, #0x60
0x1003256f0: ldr      x0, [sp, #0x60]
0x1003256f4: ldur     x1, [x29, #-0x68]
0x1003256f8: mov      x2, x21
0x1003256fc: bl       #0x100324014  ; -> _verify_activation_record_certificates
0x100325700: mov      x19, x0
0x100325704: ldur     x0, [x29, #-0x60]
0x100325708: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032570c: mov      x28, x0
0x100325710: mov      x0, x22
0x100325714: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325718: cmp      x19, #3
0x10032571c: b.lo     #0x1003255b4
0x100325720: adrp     x8, #0x1003d1000
0x100325724: add      x8, x8, #0x120
0x100325728: ldr      x2, [x8]
0x10032572c: adrp     x0, #0x1003bc000
0x100325730: add      x0, x0, #0xfd8
0x100325734: adrp     x5, #0x1003f3000
0x100325738: add      x5, x5, #0x5c8  ; STR 'Failed to verify activation record certificate.'
0x10032573c: mov      w1, #0x1f2
0x100325740: mov      x3, #-1
0x100325744: mov      x4, x28
0x100325748: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10032574c: mov      x29, x29
0x100325750: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325754: mov      x26, x0
0x100325758: mov      x0, x28
0x10032575c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325760: mov      x28, x26
0x100325764: b        #0x100325810  ; -> _verify_activation_record+0x7a8
0x100325768: ldr      x8, [sp, #0x58]
0x10032576c: cbz      x8, #0x10032579c
0x100325770: mov      x0, x27
0x100325774: bl       #0x100002480  ; -> _isNSString
0x100325778: mov      x29, x29
0x10032577c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325780: mov      x22, x0
0x100325784: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325788: cbz      x22, #0x10032579c
0x10032578c: ldr      x0, [sp, #0x58]
0x100325790: mov      x2, x27
0x100325794: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x100325798: tbnz     w0, #0, #0x1003256d8
0x10032579c: adrp     x8, #0x1003d1000
0x1003257a0: add      x8, x8, #0x120
0x1003257a4: ldr      x2, [x8]
0x1003257a8: ldr      x8, [sp, #0x58]
0x1003257ac: stp      x27, x8, [sp]
0x1003257b0: adrp     x0, #0x1003bc000
0x1003257b4: add      x0, x0, #0xfd8
0x1003257b8: adrp     x5, #0x1003f3000
0x1003257bc: add      x5, x5, #0x588  ; STR 'Invalid Randomness (actual, expected): %@, %@'
0x1003257c0: mov      w1, #0x1e3
0x1003257c4: b        #0x1003257e8  ; -> _verify_activation_record+0x780
0x1003257c8: adrp     x8, #0x1003d1000
0x1003257cc: add      x8, x8, #0x120
0x1003257d0: ldr      x2, [x8]
0x1003257d4: adrp     x0, #0x1003bc000
0x1003257d8: add      x0, x0, #0xfd8
0x1003257dc: adrp     x5, #0x1003f3000
0x1003257e0: add      x5, x5, #0x5a8  ; STR 'Invalid IMEI/MEID.'
0x1003257e4: mov      w1, #0x1ea
0x1003257e8: mov      x3, #-1
0x1003257ec: mov      x4, #0
0x1003257f0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1003257f4: mov      x29, x29
0x1003257f8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1003257fc: mov      x28, x0
0x100325800: ldr      x0, [sp, #0x18]
0x100325804: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x100325808: mov      w19, #4
0x10032580c: ldr      x25, [sp, #0x30]
0x100325810: ldr      x22, [sp, #0x38]
0x100325814: b        #0x100325598  ; -> _verify_activation_record+0x530
0x100325818: mov      w25, #0
0x10032581c: b        #0x1003256d0  ; -> _verify_activation_record+0x668
0x100325820: adrp     x8, #0x100400000
0x100325824: ldr      x8, [x8, #0xdb0]
0x100325828: cmn      x8, #1
0x10032582c: b.ne     #0x100325840
0x100325830: adrp     x8, #0x100400000
0x100325834: ldr      w8, [x8, #0xdb8]
0x100325838: and      w0, w8, #1
0x10032583c: ret      
0x100325840: pacibsp  
0x100325844: stp      x29, x30, [sp, #-0x10]!
0x100325848: mov      x29, sp
0x10032584c: bl       #0x10034bc44  ; -> _is_upgrade_installed_build.cold.1
0x100325850: ldp      x29, x30, [sp], #0x10
0x100325854: autibsp  
0x100325858: b        #0x100325830  ; -> _is_erase_installed_build+0x10
0x10032585c: adrp     x8, #0x100400000
0x100325860: ldr      x8, [x8, #0xdb0]
0x100325864: cmn      x8, #1
0x100325868: b.ne     #0x10032587c
0x10032586c: adrp     x8, #0x100400000
0x100325870: ldrb     w8, [x8, #0xdb8]
0x100325874: ubfx     w0, w8, #1, #1
0x100325878: ret      
0x10032587c: pacibsp  
0x100325880: stp      x29, x30, [sp, #-0x10]!
0x100325884: mov      x29, sp
0x100325888: bl       #0x10034bc44  ; -> _is_upgrade_installed_build.cold.1
0x10032588c: ldp      x29, x30, [sp], #0x10
0x100325890: autibsp  
0x100325894: b        #0x10032586c  ; -> _is_upgrade_installed_build+0x10
0x100325898: pacibsp  
0x10032589c: stp      x20, x19, [sp, #-0x20]!
0x1003258a0: stp      x29, x30, [sp, #0x10]
0x1003258a4: add      x29, sp, #0x10
0x1003258a8: adrp     x0, #0x1003bd000
0x1003258ac: add      x0, x0, #0x94
0x1003258b0: adrp     x1, #0x1003bd000
0x1003258b4: add      x1, x1, #0xa3
0x1003258b8: bl       #0x10034e83c  ; -> IMPORT __os_feature_enabled_impl
0x1003258bc: cbz      w0, #0x1003258fc
0x1003258c0: adrp     x8, #0x1003d1000
0x1003258c4: add      x8, x8, #0xc68
0x1003258c8: ldr      x0, [x8]
0x1003258cc: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x1003258d0: bl       #0x10034f18c  ; -> IMPORT _os_variant_is_darwinos
0x1003258d4: tbnz     w0, #0, #0x1003258fc
0x1003258d8: bl       #0x10034f4dc  ; -> IMPORT _xpc_user_sessions_enabled
0x1003258dc: cbz      w0, #0x1003258fc
0x1003258e0: adrp     x8, #0x100400000
0x1003258e4: ldr      x8, [x8, #0xdb0]
0x1003258e8: cmn      x8, #1
0x1003258ec: b.ne     #0x100325944
0x1003258f0: adrp     x8, #0x100400000
0x1003258f4: ldrb     w8, [x8, #0xdb8]
0x1003258f8: tbnz     w8, #1, #0x10032590c
0x1003258fc: mov      w0, #0
0x100325900: ldp      x29, x30, [sp, #0x10]
0x100325904: ldp      x20, x19, [sp], #0x20
0x100325908: retab    
0x10032590c: adrp     x8, #0x1003fb000
0x100325910: ldr      x0, [x8, #0x40]
0x100325914: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x100325918: mov      x29, x29
0x10032591c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x100325920: mov      x19, x0
0x100325924: adrp     x2, #0x1003f3000
0x100325928: add      x2, x2, #0x5e8  ; STR 'DeviceSupportsMultiUser'
0x10032592c: bl       #0x1003507a0  ; -> _objc_msgSend$getBoolAnswer:
0x100325930: mov      x20, x0
0x100325934: mov      x0, x19
0x100325938: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032593c: mov      x0, x20
0x100325940: b        #0x100325900  ; -> _data_migration_supported+0x68
0x100325944: bl       #0x10034bc44  ; -> _is_upgrade_installed_build.cold.1
0x100325948: b        #0x1003258f0  ; -> _data_migration_supported+0x58
0x10032594c: pacibsp  
0x100325950: stp      x29, x30, [sp, #-0x10]!
0x100325954: mov      x29, sp
0x100325958: adrp     x8, #0x1003d1000
0x10032595c: add      x8, x8, #0xc68
0x100325960: ldr      x0, [x8]
0x100325964: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x100325968: bl       #0x10034f18c  ; -> IMPORT _os_variant_is_darwinos
0x10032596c: tbnz     w0, #0, #0x10032597c
0x100325970: bl       #0x10034e2cc  ; -> IMPORT _DMGetUserDataDisposition
0x100325974: adrp     x8, #0x100400000
0x100325978: str      w0, [x8, #0xdb8]
0x10032597c: ldp      x29, x30, [sp], #0x10
0x100325980: retab    
0x100325984: adrp     x0, #0x100400000
0x100325988: add      x0, x0, #0xdb0
0x10032598c: adrp     x1, #0x1003d1000
0x100325990: add      x1, x1, #0x2a8
0x100325994: b        #0x10034ecdc  ; -> IMPORT _dispatch_once
0x100325998: pacibsp  
0x10032599c: sub      sp, sp, #0x40
0x1003259a0: stp      x22, x21, [sp, #0x10]
0x1003259a4: stp      x20, x19, [sp, #0x20]
0x1003259a8: stp      x29, x30, [sp, #0x30]
0x1003259ac: add      x29, sp, #0x30
0x1003259b0: mov      x20, x1
0x1003259b4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1003259b8: mov      x19, x0
0x1003259bc: cbz      x0, #0x100325a28
0x1003259c0: adrp     x0, #0x1003bd000
0x1003259c4: add      x0, x0, #0xe7
0x1003259c8: adrp     x1, #0x1003bd000
0x1003259cc: add      x1, x1, #0xee
0x1003259d0: bl       #0x10034e83c  ; -> IMPORT __os_feature_enabled_impl
0x1003259d4: cbz      w0, #0x100325a1c
0x1003259d8: mov      x0, x19
0x1003259dc: mov      x1, #0
0x1003259e0: mov      x2, #0
0x1003259e4: mov      x3, #0
0x1003259e8: bl       #0x10034e31c  ; -> IMPORT _IOPSSetBatteryDateOfFirstUseWithPackDetails
0x1003259ec: cbz      w0, #0x100325a1c
0x1003259f0: adrp     x8, #0x1003d1000
0x1003259f4: add      x8, x8, #0x120
0x1003259f8: ldr      x2, [x8]
0x1003259fc: str      x0, [sp]
