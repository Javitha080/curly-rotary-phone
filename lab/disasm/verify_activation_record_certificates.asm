# _verify_activation_record_certificates  0x100324014..0x100325068  (0x1054 bytes, 1045 insns)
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
