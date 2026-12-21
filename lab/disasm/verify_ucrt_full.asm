0x1002da638: pacibsp  
0x1002da63c: sub      sp, sp, #0x150
0x1002da640: stp      x28, x27, [sp, #0xf0]
0x1002da644: stp      x26, x25, [sp, #0x100]
0x1002da648: stp      x24, x23, [sp, #0x110]
0x1002da64c: stp      x22, x21, [sp, #0x120]
0x1002da650: stp      x20, x19, [sp, #0x130]
0x1002da654: stp      x29, x30, [sp, #0x140]
0x1002da658: add      x29, sp, #0x140
0x1002da65c: str      x2, [sp, #0xa0]
0x1002da660: mov      x19, x1
0x1002da664: bl       #0x10034f01c
0x1002da668: mov      x27, x0
0x1002da66c: mov      x0, x19
0x1002da670: bl       #0x10034f01c
0x1002da674: mov      x20, x0
0x1002da678: cbz      x0, #0x1002da758
0x1002da67c: adrp     x8, #0x1003d1000
0x1002da680: add      x8, x8, #0x6a8  ; c@"(E?"
0x1002da684: ldr      x19, [x8]  ; _kMAUseEnhancedValidation
0x1002da688: mov      x0, x20
0x1002da68c: mov      x2, x19
0x1002da690: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002da694: mov      x29, x29
0x1002da698: bl       #0x10034f04c
0x1002da69c: mov      x21, x0
0x1002da6a0: bl       #0x10000240c
0x1002da6a4: mov      x29, x29
0x1002da6a8: bl       #0x10034f04c
0x1002da6ac: mov      x22, x0
0x1002da6b0: bl       #0x10034f00c
0x1002da6b4: mov      x0, x21
0x1002da6b8: bl       #0x10034f00c
0x1002da6bc: cbz      x22, #0x1002da6e8
0x1002da6c0: mov      x0, x20
0x1002da6c4: mov      x2, x19
0x1002da6c8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002da6cc: mov      x29, x29
0x1002da6d0: bl       #0x10034f04c
0x1002da6d4: mov      x19, x0
0x1002da6d8: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002da6dc: mov      x22, x0
0x1002da6e0: mov      x0, x19
0x1002da6e4: bl       #0x10034f00c
0x1002da6e8: adrp     x8, #0x1003d1000
0x1002da6ec: add      x8, x8, #0x6c0  ; _kMAUseEnhancedValidationWithVersionCheck
0x1002da6f0: ldr      x19, [x8]  ; _kMAUseEnhancedValidationWithVersionCheck
0x1002da6f4: mov      x0, x20
0x1002da6f8: mov      x2, x19
0x1002da6fc: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002da700: mov      x29, x29
0x1002da704: bl       #0x10034f04c
0x1002da708: mov      x21, x0
0x1002da70c: bl       #0x10000240c
0x1002da710: mov      x29, x29
0x1002da714: bl       #0x10034f04c
0x1002da718: mov      x23, x0
0x1002da71c: bl       #0x10034f00c
0x1002da720: mov      x0, x21
0x1002da724: bl       #0x10034f00c
0x1002da728: cbz      x23, #0x1002da768
0x1002da72c: mov      x0, x20
0x1002da730: mov      x2, x19
0x1002da734: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002da738: mov      x29, x29
0x1002da73c: bl       #0x10034f04c
0x1002da740: mov      x21, x0
0x1002da744: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002da748: mov      x19, x0
0x1002da74c: mov      x0, x21
0x1002da750: bl       #0x10034f00c
0x1002da754: b        #0x1002da76c
0x1002da758: str      xzr, [sp, #0x98]
0x1002da75c: mov      w22, #0
0x1002da760: mov      w19, #0
0x1002da764: b        #0x1002da7d4
0x1002da768: mov      w19, #0
0x1002da76c: adrp     x8, #0x1003d1000
0x1002da770: add      x8, x8, #0x8f0  ; c@"HN?"
0x1002da774: ldr      x21, [x8]  ; _kMAServerResponseDate
0x1002da778: mov      x0, x20
0x1002da77c: mov      x2, x21
0x1002da780: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002da784: mov      x29, x29
0x1002da788: bl       #0x10034f04c
0x1002da78c: mov      x23, x0
0x1002da790: bl       #0x10033a2d8
0x1002da794: mov      x29, x29
0x1002da798: bl       #0x10034f04c
0x1002da79c: mov      x24, x0
0x1002da7a0: bl       #0x10034f00c
0x1002da7a4: mov      x0, x23
0x1002da7a8: bl       #0x10034f00c
0x1002da7ac: cbz      x24, #0x1002da7d0
0x1002da7b0: mov      x0, x20
0x1002da7b4: mov      x2, x21
0x1002da7b8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002da7bc: mov      x29, x29
0x1002da7c0: bl       #0x10034f04c
0x1002da7c4: str      x0, [sp, #0x98]
0x1002da7c8: mov      w21, #1
0x1002da7cc: b        #0x1002da7d8
0x1002da7d0: str      xzr, [sp, #0x98]
0x1002da7d4: mov      w21, #0
0x1002da7d8: bl       #0x1002eca14
0x1002da7dc: cbz      w0, #0x1002da888
0x1002da7e0: adrp     x8, #0x1003fb000
0x1002da7e4: ldr      x0, [x8, #0x180]
0x1002da7e8: bl       #0x10034ef0c
0x1002da7ec: mov      x23, x0
0x1002da7f0: adrp     x8, #0x1003d1000
0x1002da7f4: add      x8, x8, #0xc68  ; _kMAApplicationID
0x1002da7f8: ldr      x2, [x8]  ; _kMAApplicationID
0x1002da7fc: bl       #0x100351620  ; -> _objc_msgSend$persistentDomainForName:
0x1002da800: mov      x29, x29
0x1002da804: bl       #0x10034f04c
0x1002da808: mov      x26, x0
0x1002da80c: mov      x0, x23
0x1002da810: bl       #0x10034f00c
0x1002da814: adrp     x8, #0x1003d1000
0x1002da818: add      x8, x8, #0x698  ; _kMAUseQACertificates
0x1002da81c: ldr      x23, [x8]  ; _kMAUseQACertificates
0x1002da820: mov      x0, x26
0x1002da824: mov      x2, x23
0x1002da828: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002da82c: mov      x29, x29
0x1002da830: bl       #0x10034f04c
0x1002da834: mov      x24, x0
0x1002da838: bl       #0x10000240c
0x1002da83c: mov      x29, x29
0x1002da840: bl       #0x10034f04c
0x1002da844: mov      x25, x0
0x1002da848: bl       #0x10034f00c
0x1002da84c: mov      x0, x24
0x1002da850: bl       #0x10034f00c
0x1002da854: str      x26, [sp, #0x48]
0x1002da858: cbz      x25, #0x1002da88c
0x1002da85c: mov      x0, x26
0x1002da860: mov      x2, x23
0x1002da864: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002da868: mov      x29, x29
0x1002da86c: bl       #0x10034f04c
0x1002da870: mov      x23, x0
0x1002da874: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002da878: mov      x26, x0
0x1002da87c: mov      x0, x23
0x1002da880: bl       #0x10034f00c
0x1002da884: b        #0x1002da890
0x1002da888: str      xzr, [sp, #0x48]
0x1002da88c: mov      w26, #0
0x1002da890: stur     xzr, [x29, #-0x60]
0x1002da894: adrp     x1, #0x1003b4000
0x1002da898: add      x1, x1, #0x9d5  ; c@"CERTIFICATE"
0x1002da89c: sub      x2, x29, #0x60
0x1002da8a0: str      x27, [sp, #0x50]
0x1002da8a4: mov      x0, x27
0x1002da8a8: bl       #0x1002ea9fc
0x1002da8ac: mov      x29, x29
0x1002da8b0: bl       #0x10034f04c
0x1002da8b4: mov      x24, x0
0x1002da8b8: ldur     x0, [x29, #-0x60]
0x1002da8bc: bl       #0x10034f01c
0x1002da8c0: mov      x23, x0
0x1002da8c4: cbz      x24, #0x1002da958
0x1002da8c8: adrp     x8, #0x1003fb000
0x1002da8cc: ldr      x8, [x8, #0x1a0]
0x1002da8d0: ldr      x27, [x8]
0x1002da8d4: mov      x0, x24
0x1002da8d8: mov      x2, #0
0x1002da8dc: bl       #0x100351540  ; -> _objc_msgSend$objectAtIndexedSubscript:
0x1002da8e0: mov      x29, x29
0x1002da8e4: bl       #0x10034f04c
0x1002da8e8: mov      x28, x0
0x1002da8ec: mov      x0, x27
0x1002da8f0: mov      x1, x28
0x1002da8f4: bl       #0x10034e4bc
0x1002da8f8: mov      x25, x0
0x1002da8fc: mov      x0, x28
0x1002da900: bl       #0x10034f00c
0x1002da904: cbz      x25, #0x1002da9a4
0x1002da908: mov      x0, x24
0x1002da90c: bl       #0x100350020  ; -> _objc_msgSend$count
0x1002da910: cmp      x0, #2
0x1002da914: b.lo     #0x1002da9c8
0x1002da918: mov      x0, x24
0x1002da91c: mov      w2, #1
0x1002da920: bl       #0x100351540  ; -> _objc_msgSend$objectAtIndexedSubscript:
0x1002da924: mov      x29, x29
0x1002da928: bl       #0x10034f04c
0x1002da92c: mov      x26, x0
0x1002da930: mov      x0, x27
0x1002da934: mov      x1, x26
0x1002da938: bl       #0x10034e4bc
0x1002da93c: mov      x27, x0
0x1002da940: mov      x0, x26
0x1002da944: bl       #0x10034f00c
0x1002da948: cbz      x27, #0x1002dade4
0x1002da94c: mov      x0, x27
0x1002da950: mov      x27, #0
0x1002da954: b        #0x1002daa30
0x1002da958: adrp     x8, #0x1003d1000
0x1002da95c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002da960: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002da964: adrp     x0, #0x1003b5000
0x1002da968: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002da96c: adrp     x5, #0x1003ec000
0x1002da970: add      x5, x5, #0xae8
0x1002da974: mov      w1, #0xd21
0x1002da978: mov      x3, #-1
0x1002da97c: mov      x4, x23
0x1002da980: bl       #0x100321bf8
0x1002da984: mov      x29, x29
0x1002da988: bl       #0x10034f04c
0x1002da98c: mov      x21, x0
0x1002da990: mov      x0, x23
0x1002da994: bl       #0x10034f00c
0x1002da998: str      xzr, [sp, #0x40]
0x1002da99c: mov      x25, #0
0x1002da9a0: b        #0x1002dae28
0x1002da9a4: adrp     x8, #0x1003d1000
0x1002da9a8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002da9ac: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002da9b0: adrp     x0, #0x1003b5000
0x1002da9b4: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002da9b8: adrp     x5, #0x1003ec000
0x1002da9bc: add      x5, x5, #0x8e8
0x1002da9c0: mov      w1, #0xd27
0x1002da9c4: b        #0x1002dae04
0x1002da9c8: stur     x23, [x29, #-0x68]
0x1002da9cc: sub      x2, x29, #0x68
0x1002da9d0: mov      w0, #9
0x1002da9d4: mov      x1, x26
0x1002da9d8: bl       #0x10031125c
0x1002da9dc: mov      x29, x29
0x1002da9e0: bl       #0x10034f04c
0x1002da9e4: mov      x27, x0
0x1002da9e8: ldur     x0, [x29, #-0x68]
0x1002da9ec: bl       #0x10034f01c
0x1002da9f0: mov      x26, x0
0x1002da9f4: mov      x0, x23
0x1002da9f8: bl       #0x10034f00c
0x1002da9fc: cbz      x27, #0x1002daf8c
0x1002daa00: stur     x26, [x29, #-0x70]
0x1002daa04: sub      x1, x29, #0x70
0x1002daa08: mov      x0, x27
0x1002daa0c: bl       #0x1002eb318
0x1002daa10: mov      x28, x0
0x1002daa14: ldur     x0, [x29, #-0x70]
0x1002daa18: bl       #0x10034f01c
0x1002daa1c: mov      x23, x0
0x1002daa20: mov      x0, x26
0x1002daa24: bl       #0x10034f00c
0x1002daa28: cbz      x28, #0x1002db010
0x1002daa2c: mov      x0, x28
0x1002daa30: mov      x26, x27
0x1002daa34: stur     x27, [x29, #-0x78]
0x1002daa38: str      x0, [sp, #0x90]
0x1002daa3c: bl       #0x10034e47c
0x1002daa40: mov      x27, x0
0x1002daa44: sub      x1, x29, #0x78
0x1002daa48: bl       #0x1003115d0
0x1002daa4c: mov      x28, x0
0x1002daa50: mov      x0, x27
0x1002daa54: bl       #0x10034f00c
0x1002daa58: ldur     x0, [x29, #-0x78]
0x1002daa5c: bl       #0x10034f01c
0x1002daa60: mov      x27, x0
0x1002daa64: mov      x0, x26
0x1002daa68: bl       #0x10034f00c
0x1002daa6c: str      x27, [sp, #0x40]
0x1002daa70: cbz      w28, #0x1002dada0
0x1002daa74: str      w28, [sp, #0x10]
0x1002daa78: stur     x23, [x29, #-0x80]
0x1002daa7c: sub      x1, x29, #0x80
0x1002daa80: mov      x0, x27
0x1002daa84: bl       #0x1002eb318
0x1002daa88: mov      x28, x0
0x1002daa8c: ldur     x0, [x29, #-0x80]
0x1002daa90: bl       #0x10034f01c
0x1002daa94: mov      x26, x0
0x1002daa98: mov      x0, x23
0x1002daa9c: bl       #0x10034f00c
0x1002daaa0: cbz      x28, #0x1002dafcc
0x1002daaa4: stur     x26, [x29, #-0x88]
0x1002daaa8: sub      x5, x29, #0x88
0x1002daaac: mov      x0, x25
0x1002daab0: ldp      x1, x4, [sp, #0x90]
0x1002daab4: str      x28, [sp, #0x38]
0x1002daab8: mov      x2, x28
0x1002daabc: mov      x3, x21
0x1002daac0: bl       #0x1002eda4c
0x1002daac4: mov      x21, x0
0x1002daac8: ldur     x0, [x29, #-0x88]
0x1002daacc: bl       #0x10034f01c
0x1002daad0: mov      x23, x0
0x1002daad4: mov      x0, x26
0x1002daad8: bl       #0x10034f00c
0x1002daadc: tbz      w21, #0, #0x1002db078
0x1002daae0: adrp     x8, #0x1003d2000
0x1002daae4: add      x8, x8, #0x70  ; _kMAOptionsBAAOIDUCRTDeviceIdentifiers
0x1002daae8: ldr      x1, [x8]  ; _kMAOptionsBAAOIDUCRTDeviceIdentifiers
0x1002daaec: stur     x23, [x29, #-0x90]
0x1002daaf0: sub      x2, x29, #0x90
0x1002daaf4: mov      x0, x25
0x1002daaf8: bl       #0x1002e6da0
0x1002daafc: mov      x29, x29
0x1002dab00: bl       #0x10034f04c
0x1002dab04: mov      x26, x0
0x1002dab08: ldur     x0, [x29, #-0x90]
0x1002dab0c: bl       #0x10034f01c
0x1002dab10: mov      x21, x0
0x1002dab14: mov      x0, x23
0x1002dab18: bl       #0x10034f00c
0x1002dab1c: cbz      x26, #0x1002db0f0
0x1002dab20: adrp     x8, #0x1003d2000
0x1002dab24: add      x8, x8, #0x170  ; _kMAUCRTSRNM
0x1002dab28: ldr      x2, [x8]  ; _kMAUCRTSRNM
0x1002dab2c: mov      x0, x26
0x1002dab30: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002dab34: mov      x29, x29
0x1002dab38: bl       #0x10034f04c
0x1002dab3c: mov      x27, x0
0x1002dab40: adrp     x8, #0x1003d2000
0x1002dab44: add      x8, x8, #0x190  ; _kMAUCRTUDID
0x1002dab48: ldr      x2, [x8]  ; _kMAUCRTUDID
0x1002dab4c: mov      x0, x26
0x1002dab50: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002dab54: mov      x29, x29
0x1002dab58: bl       #0x10034f04c
0x1002dab5c: str      x0, [sp, #0x78]
0x1002dab60: adrp     x8, #0x1003d2000
0x1002dab64: add      x8, x8, #0x188  ; c@"hZ?"
0x1002dab68: ldr      x2, [x8]  ; _kMAUCRTMEID
0x1002dab6c: mov      x0, x26
0x1002dab70: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002dab74: mov      x29, x29
0x1002dab78: bl       #0x10034f04c
0x1002dab7c: str      x0, [sp, #0x68]
0x1002dab80: adrp     x8, #0x1003d2000
0x1002dab84: add      x8, x8, #0x178  ; c@"(Z?"
0x1002dab88: ldr      x2, [x8]  ; _kMAUCRTIMEI
0x1002dab8c: mov      x0, x26
0x1002dab90: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002dab94: mov      x29, x29
0x1002dab98: bl       #0x10034f04c
0x1002dab9c: str      x0, [sp, #0x60]
0x1002daba0: adrp     x8, #0x1003d2000
0x1002daba4: add      x8, x8, #0x180  ; c@"HZ?"
0x1002daba8: ldr      x2, [x8]  ; _kMAUCRTIMEI2
0x1002dabac: str      x26, [sp, #0x30]
0x1002dabb0: mov      x0, x26
0x1002dabb4: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002dabb8: mov      x29, x29
0x1002dabbc: bl       #0x10034f04c
0x1002dabc0: str      x0, [sp, #0x58]
0x1002dabc4: adrp     x28, #0x1003fb000
0x1002dabc8: ldr      x0, [x28, #0x40]
0x1002dabcc: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dabd0: mov      x29, x29
0x1002dabd4: bl       #0x10034f04c
0x1002dabd8: mov      x23, x0
0x1002dabdc: adrp     x2, #0x1003ed000
0x1002dabe0: add      x2, x2, #0x5c8
0x1002dabe4: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002dabe8: str      x0, [sp, #0x88]
0x1002dabec: mov      x0, x23
0x1002dabf0: bl       #0x10034f00c
0x1002dabf4: str      x27, [sp, #0x80]
0x1002dabf8: mov      x0, x27
0x1002dabfc: bl       #0x100002480
0x1002dac00: mov      x29, x29
0x1002dac04: bl       #0x10034f04c
0x1002dac08: cbz      x0, #0x1002db15c
0x1002dac0c: mov      x23, x0
0x1002dac10: ldr      x27, [sp, #0x88]
0x1002dac14: mov      x0, x27
0x1002dac18: bl       #0x100002480
0x1002dac1c: mov      x29, x29
0x1002dac20: bl       #0x10034f04c
0x1002dac24: cbz      x0, #0x1002db154
0x1002dac28: mov      x26, x0
0x1002dac2c: mov      x0, x27
0x1002dac30: ldr      x2, [sp, #0x80]
0x1002dac34: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002dac38: mov      x27, x0
0x1002dac3c: mov      x0, x26
0x1002dac40: bl       #0x10034f00c
0x1002dac44: mov      x0, x23
0x1002dac48: bl       #0x10034f00c
0x1002dac4c: tbz      w27, #0, #0x1002db15c
0x1002dac50: ldr      x0, [x28, #0x40]
0x1002dac54: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dac58: mov      x29, x29
0x1002dac5c: bl       #0x10034f04c
0x1002dac60: mov      x23, x0
0x1002dac64: adrp     x2, #0x1003ed000
0x1002dac68: add      x2, x2, #0x608
0x1002dac6c: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002dac70: str      x0, [sp, #0x70]
0x1002dac74: mov      x0, x23
0x1002dac78: bl       #0x10034f00c
0x1002dac7c: ldr      x0, [sp, #0x78]
0x1002dac80: bl       #0x100002480
0x1002dac84: mov      x29, x29
0x1002dac88: bl       #0x10034f04c
0x1002dac8c: cbz      x0, #0x1002db1d8
0x1002dac90: mov      x23, x0
0x1002dac94: ldr      x27, [sp, #0x70]
0x1002dac98: mov      x0, x27
0x1002dac9c: bl       #0x100002480
0x1002daca0: mov      x29, x29
0x1002daca4: bl       #0x10034f04c
0x1002daca8: cbz      x0, #0x1002db1d0
0x1002dacac: mov      x26, x0
0x1002dacb0: mov      x0, x27
0x1002dacb4: ldr      x2, [sp, #0x78]
0x1002dacb8: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002dacbc: mov      x27, x0
0x1002dacc0: mov      x0, x26
0x1002dacc4: bl       #0x10034f00c
0x1002dacc8: mov      x0, x23
0x1002daccc: bl       #0x10034f00c
0x1002dacd0: tbz      w27, #0, #0x1002db1d8
0x1002dacd4: orr      w8, w22, w19
0x1002dacd8: tbz      w8, #0, #0x1002db21c
0x1002dacdc: ldr      x0, [sp, #0x68]
0x1002dace0: bl       #0x100002480
0x1002dace4: mov      x29, x29
0x1002dace8: bl       #0x10034f04c
0x1002dacec: mov      x22, x0
0x1002dacf0: bl       #0x10034f00c
0x1002dacf4: cbz      x22, #0x1002db254
0x1002dacf8: ldr      x0, [x28, #0x40]
0x1002dacfc: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dad00: mov      x29, x29
0x1002dad04: bl       #0x10034f04c
0x1002dad08: mov      x22, x0
0x1002dad0c: adrp     x2, #0x1003ed000
0x1002dad10: add      x2, x2, #0x648
0x1002dad14: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002dad18: mov      x26, x0
0x1002dad1c: mov      x0, x22
0x1002dad20: bl       #0x10034f00c
0x1002dad24: mov      x0, x26
0x1002dad28: bl       #0x100002480
0x1002dad2c: mov      x29, x29
0x1002dad30: bl       #0x10034f04c
0x1002dad34: cbz      x0, #0x1002dad58
0x1002dad38: mov      x22, x0
0x1002dad3c: mov      x0, x26
0x1002dad40: ldr      x2, [sp, #0x68]
0x1002dad44: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002dad48: mov      x23, x0
0x1002dad4c: mov      x0, x22
0x1002dad50: bl       #0x10034f00c
0x1002dad54: tbnz     w23, #0, #0x1002db258
0x1002dad58: str      x26, [sp, #0x28]
0x1002dad5c: adrp     x8, #0x1003d1000
0x1002dad60: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002dad64: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002dad68: adrp     x0, #0x1003b5000
0x1002dad6c: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dad70: adrp     x5, #0x1003ed000
0x1002dad74: add      x5, x5, #0x668
0x1002dad78: mov      w1, #0xd81
0x1002dad7c: mov      x3, #-1
0x1002dad80: mov      x4, #0
0x1002dad84: bl       #0x100321bf8
0x1002dad88: mov      x29, x29
0x1002dad8c: bl       #0x10034f04c
0x1002dad90: str      x0, [sp, #0x10]
0x1002dad94: mov      x0, x21
0x1002dad98: bl       #0x10034f00c
0x1002dad9c: b        #0x1002db1a4
0x1002dada0: adrp     x8, #0x1003d1000
0x1002dada4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002dada8: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002dadac: adrp     x0, #0x1003b5000
0x1002dadb0: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dadb4: adrp     x5, #0x1003ed000
0x1002dadb8: add      x5, x5, #0x588
0x1002dadbc: mov      w1, #0xd4b
0x1002dadc0: mov      x3, #-1
0x1002dadc4: mov      x4, x23
0x1002dadc8: bl       #0x100321bf8
0x1002dadcc: mov      x29, x29
0x1002dadd0: bl       #0x10034f04c
0x1002dadd4: mov      x21, x0
0x1002dadd8: mov      x0, x23
0x1002daddc: bl       #0x10034f00c
0x1002dade0: b        #0x1002dae2c
0x1002dade4: adrp     x8, #0x1003d1000
0x1002dade8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002dadec: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002dadf0: adrp     x0, #0x1003b5000
0x1002dadf4: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dadf8: adrp     x5, #0x1003ed000
0x1002dadfc: add      x5, x5, #0x548
0x1002dae00: mov      w1, #0xd32
0x1002dae04: mov      x3, #-1
0x1002dae08: mov      x4, x23
0x1002dae0c: bl       #0x100321bf8
0x1002dae10: mov      x29, x29
0x1002dae14: bl       #0x10034f04c
0x1002dae18: mov      x21, x0
0x1002dae1c: mov      x0, x23
0x1002dae20: bl       #0x10034f00c
0x1002dae24: str      xzr, [sp, #0x40]
0x1002dae28: str      xzr, [sp, #0x90]
0x1002dae2c: stp      xzr, xzr, [sp, #0x30]
0x1002dae30: str      xzr, [sp, #0x88]
0x1002dae34: str      xzr, [sp, #0x70]
0x1002dae38: stp      xzr, xzr, [sp, #0x20]
0x1002dae3c: str      xzr, [sp, #0x18]
0x1002dae40: mov      x23, #0
0x1002dae44: mov      x26, #0
0x1002dae48: mov      x28, #0
0x1002dae4c: stp      xzr, xzr, [sp, #0x78]
0x1002dae50: stp      xzr, xzr, [sp, #0x60]
0x1002dae54: str      xzr, [sp, #0x58]
0x1002dae58: mov      x19, #0
0x1002dae5c: mov      x22, #0
0x1002dae60: mov      w8, #1
0x1002dae64: mov      w27, #3
0x1002dae68: mov      w9, #1
0x1002dae6c: ldr      x10, [sp, #0xa0]
0x1002dae70: cbz      x10, #0x1002dae8c
0x1002dae74: cbz      w8, #0x1002dae8c
0x1002dae78: cbz      w9, #0x1002dae8c
0x1002dae7c: mov      x0, x21
0x1002dae80: bl       #0x10034f02c
0x1002dae84: ldr      x8, [sp, #0xa0]
0x1002dae88: str      x21, [x8]  ; _MobileActivationErrorDomain
0x1002dae8c: cbz      x25, #0x1002dae98
0x1002dae90: mov      x0, x25
0x1002dae94: bl       #0x10034e29c
0x1002dae98: ldr      x0, [sp, #0x90]
0x1002dae9c: cbz      x0, #0x1002daea4
0x1002daea0: bl       #0x10034e29c
0x1002daea4: ldr      x0, [sp, #0x38]
0x1002daea8: cbz      x0, #0x1002daeb0
0x1002daeac: bl       #0x10034e29c
0x1002daeb0: ldr      x0, [sp, #0x98]
0x1002daeb4: bl       #0x10034f00c
0x1002daeb8: mov      x0, x24
0x1002daebc: bl       #0x10034f00c
0x1002daec0: mov      x0, x22
0x1002daec4: bl       #0x10034f00c
0x1002daec8: mov      x0, x19
0x1002daecc: bl       #0x10034f00c
0x1002daed0: ldr      x0, [sp, #0x58]
0x1002daed4: bl       #0x10034f00c
0x1002daed8: ldr      x0, [sp, #0x60]
0x1002daedc: bl       #0x10034f00c
0x1002daee0: ldr      x0, [sp, #0x68]
0x1002daee4: bl       #0x10034f00c
0x1002daee8: ldr      x0, [sp, #0x78]
0x1002daeec: bl       #0x10034f00c
0x1002daef0: ldr      x0, [sp, #0x80]
0x1002daef4: bl       #0x10034f00c
0x1002daef8: mov      x0, x28
0x1002daefc: bl       #0x10034f00c
0x1002daf00: mov      x0, x26
0x1002daf04: bl       #0x10034f00c
0x1002daf08: mov      x0, x23
0x1002daf0c: bl       #0x10034f00c
0x1002daf10: ldr      x0, [sp, #0x18]
0x1002daf14: bl       #0x10034f00c
0x1002daf18: ldr      x0, [sp, #0x20]
0x1002daf1c: bl       #0x10034f00c
0x1002daf20: ldr      x0, [sp, #0x28]
0x1002daf24: bl       #0x10034f00c
0x1002daf28: ldr      x0, [sp, #0x70]
0x1002daf2c: bl       #0x10034f00c
0x1002daf30: ldr      x0, [sp, #0x88]
0x1002daf34: bl       #0x10034f00c
0x1002daf38: ldr      x0, [sp, #0x30]
0x1002daf3c: bl       #0x10034f00c
0x1002daf40: mov      x0, x21
0x1002daf44: bl       #0x10034f00c
0x1002daf48: ldr      x0, [sp, #0x40]
0x1002daf4c: bl       #0x10034f00c
0x1002daf50: ldr      x0, [sp, #0x48]
0x1002daf54: bl       #0x10034f00c
0x1002daf58: mov      x0, x20
0x1002daf5c: bl       #0x10034f00c
0x1002daf60: ldr      x0, [sp, #0x50]
0x1002daf64: bl       #0x10034f00c
0x1002daf68: mov      x0, x27
0x1002daf6c: ldp      x29, x30, [sp, #0x140]
0x1002daf70: ldp      x20, x19, [sp, #0x130]
0x1002daf74: ldp      x22, x21, [sp, #0x120]
0x1002daf78: ldp      x24, x23, [sp, #0x110]
0x1002daf7c: ldp      x26, x25, [sp, #0x100]
0x1002daf80: ldp      x28, x27, [sp, #0xf0]
0x1002daf84: add      sp, sp, #0x150
0x1002daf88: retab    
0x1002daf8c: adrp     x8, #0x1003d1000
0x1002daf90: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002daf94: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002daf98: adrp     x0, #0x1003b5000
0x1002daf9c: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dafa0: adrp     x5, #0x1003ed000
0x1002dafa4: add      x5, x5, #0x568
0x1002dafa8: mov      w1, #0xd3c
0x1002dafac: mov      x3, #-1
0x1002dafb0: mov      x4, x26
0x1002dafb4: bl       #0x100321bf8
0x1002dafb8: mov      x29, x29
0x1002dafbc: bl       #0x10034f04c
0x1002dafc0: mov      x21, x0
0x1002dafc4: mov      x0, x26
0x1002dafc8: b        #0x1002dae20
0x1002dafcc: adrp     x8, #0x1003d1000
0x1002dafd0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002dafd4: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002dafd8: adrp     x0, #0x1003b5000
0x1002dafdc: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dafe0: adrp     x5, #0x1003ec000
0x1002dafe4: add      x5, x5, #0x8e8
0x1002dafe8: mov      w1, #0xd51
0x1002dafec: mov      x3, #-1
0x1002daff0: mov      x4, x26
0x1002daff4: bl       #0x100321bf8
0x1002daff8: mov      x29, x29
0x1002daffc: bl       #0x10034f04c
0x1002db000: mov      x21, x0
0x1002db004: mov      x0, x26
0x1002db008: bl       #0x10034f00c
0x1002db00c: b        #0x1002db058
0x1002db010: str      x27, [sp, #0x40]
0x1002db014: adrp     x8, #0x1003d1000
0x1002db018: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002db01c: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002db020: adrp     x0, #0x1003b5000
0x1002db024: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db028: adrp     x5, #0x1003ec000
0x1002db02c: add      x5, x5, #0x8e8
0x1002db030: mov      w1, #0xd42
0x1002db034: mov      x3, #-1
0x1002db038: mov      x4, x23
0x1002db03c: bl       #0x100321bf8
0x1002db040: mov      x29, x29
0x1002db044: bl       #0x10034f04c
0x1002db048: mov      x21, x0
0x1002db04c: mov      x0, x23
0x1002db050: bl       #0x10034f00c
0x1002db054: str      xzr, [sp, #0x90]
0x1002db058: stp      xzr, xzr, [sp, #0x30]
0x1002db05c: str      xzr, [sp, #0x88]
0x1002db060: str      xzr, [sp, #0x70]
0x1002db064: stp      xzr, xzr, [sp, #0x20]
0x1002db068: str      xzr, [sp, #0x18]
0x1002db06c: mov      x23, #0
0x1002db070: mov      x26, #0
0x1002db074: b        #0x1002dae4c
0x1002db078: adrp     x8, #0x1003d1000
0x1002db07c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002db080: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002db084: adrp     x0, #0x1003b5000
0x1002db088: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db08c: adrp     x5, #0x1003ec000
0x1002db090: add      x5, x5, #0xb28
0x1002db094: mov      w1, #0xd58
0x1002db098: mov      x3, #-1
0x1002db09c: mov      x4, x23
0x1002db0a0: bl       #0x100321bf8
0x1002db0a4: mov      x29, x29
0x1002db0a8: bl       #0x10034f04c
0x1002db0ac: mov      x21, x0
0x1002db0b0: mov      x0, x23
0x1002db0b4: bl       #0x10034f00c
0x1002db0b8: stp      xzr, xzr, [sp, #0x28]
0x1002db0bc: stp      xzr, xzr, [sp, #0x80]
0x1002db0c0: stp      xzr, xzr, [sp, #0x70]
0x1002db0c4: stp      xzr, xzr, [sp, #0x18]
0x1002db0c8: mov      x23, #0
0x1002db0cc: mov      x26, #0
0x1002db0d0: mov      x28, #0
0x1002db0d4: stp      xzr, xzr, [sp, #0x60]
0x1002db0d8: str      xzr, [sp, #0x58]
0x1002db0dc: mov      x19, #0
0x1002db0e0: mov      x22, #0
0x1002db0e4: mov      w8, #1
0x1002db0e8: mov      w27, #4
0x1002db0ec: b        #0x1002dae68
0x1002db0f0: adrp     x8, #0x1003d1000
0x1002db0f4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002db0f8: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002db0fc: adrp     x0, #0x1003b5000
0x1002db100: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db104: adrp     x5, #0x1003ed000
0x1002db108: add      x5, x5, #0x5a8
0x1002db10c: mov      w1, #0xd67
0x1002db110: mov      x3, #-1
0x1002db114: mov      x4, x21
0x1002db118: bl       #0x100321bf8
0x1002db11c: mov      x29, x29
0x1002db120: bl       #0x10034f04c
0x1002db124: str      x0, [sp, #0x10]
0x1002db128: mov      x0, x21
0x1002db12c: bl       #0x10034f00c
0x1002db130: stp      xzr, xzr, [sp, #0x28]
0x1002db134: stp      xzr, xzr, [sp, #0x80]
0x1002db138: stp      xzr, xzr, [sp, #0x70]
0x1002db13c: stp      xzr, xzr, [sp, #0x18]
0x1002db140: mov      x23, #0
0x1002db144: mov      x28, #0
0x1002db148: stp      xzr, xzr, [sp, #0x60]
0x1002db14c: str      xzr, [sp, #0x58]
0x1002db150: b        #0x1002db1b8
0x1002db154: mov      x0, x23
0x1002db158: bl       #0x10034f00c
0x1002db15c: adrp     x8, #0x1003d1000
0x1002db160: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002db164: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002db168: adrp     x0, #0x1003b5000
0x1002db16c: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db170: adrp     x5, #0x1003ed000
0x1002db174: add      x5, x5, #0x5e8
0x1002db178: mov      w1, #0xd73
0x1002db17c: mov      x3, #-1
0x1002db180: mov      x4, #0
0x1002db184: bl       #0x100321bf8
0x1002db188: mov      x29, x29
0x1002db18c: bl       #0x10034f04c
0x1002db190: str      x0, [sp, #0x10]
0x1002db194: mov      x0, x21
0x1002db198: bl       #0x10034f00c
0x1002db19c: str      xzr, [sp, #0x70]
0x1002db1a0: str      xzr, [sp, #0x28]
0x1002db1a4: str      xzr, [sp, #0x20]
0x1002db1a8: str      xzr, [sp, #0x18]
0x1002db1ac: mov      x23, #0
0x1002db1b0: mov      x26, #0
0x1002db1b4: mov      x28, #0
0x1002db1b8: mov      x19, #0
0x1002db1bc: mov      x22, #0
0x1002db1c0: mov      w8, #1
0x1002db1c4: mov      w27, #5
0x1002db1c8: ldr      x21, [sp, #0x10]
0x1002db1cc: b        #0x1002dae68
0x1002db1d0: mov      x0, x23
0x1002db1d4: bl       #0x10034f00c
0x1002db1d8: adrp     x8, #0x1003d1000
0x1002db1dc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002db1e0: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002db1e4: adrp     x0, #0x1003b5000
0x1002db1e8: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db1ec: adrp     x5, #0x1003ed000
0x1002db1f0: add      x5, x5, #0x628
0x1002db1f4: mov      w1, #0xd79
0x1002db1f8: mov      x3, #-1
0x1002db1fc: mov      x4, #0
0x1002db200: bl       #0x100321bf8
0x1002db204: mov      x29, x29
0x1002db208: bl       #0x10034f04c
0x1002db20c: str      x0, [sp, #0x10]
0x1002db210: mov      x0, x21
0x1002db214: bl       #0x10034f00c
0x1002db218: b        #0x1002db1a0
0x1002db21c: stp      xzr, xzr, [sp, #0x20]
0x1002db220: str      xzr, [sp, #0x18]
0x1002db224: mov      x23, #0
0x1002db228: mov      x26, #0
0x1002db22c: mov      x28, #0
0x1002db230: mov      x19, #0
0x1002db234: mov      x22, #0
0x1002db238: ldr      w8, [sp, #0x10]
0x1002db23c: cmp      w8, #0xf
0x1002db240: cset     w8, eq
0x1002db244: cset     w9, ne
0x1002db248: mov      w10, #1
0x1002db24c: cinc     x27, x10, eq
0x1002db250: b        #0x1002dae6c
0x1002db254: mov      x26, #0
0x1002db258: ldr      x0, [sp, #0x60]
0x1002db25c: bl       #0x100002480
0x1002db260: mov      x29, x29
0x1002db264: bl       #0x10034f04c
0x1002db268: mov      x22, x0
0x1002db26c: bl       #0x10034f00c
0x1002db270: str      x26, [sp, #0x28]
0x1002db274: cbz      x22, #0x1002db320
0x1002db278: ldr      x0, [x28, #0x40]
0x1002db27c: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002db280: mov      x29, x29
0x1002db284: bl       #0x10034f04c
0x1002db288: mov      x22, x0
0x1002db28c: adrp     x2, #0x1003ed000
0x1002db290: add      x2, x2, #0x48
0x1002db294: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002db298: mov      x26, x0
0x1002db29c: mov      x0, x22
0x1002db2a0: bl       #0x10034f00c
0x1002db2a4: mov      x0, x26
0x1002db2a8: bl       #0x100002480
0x1002db2ac: mov      x29, x29
0x1002db2b0: bl       #0x10034f04c
0x1002db2b4: cbz      x0, #0x1002db2d8
0x1002db2b8: mov      x22, x0
0x1002db2bc: mov      x0, x26
0x1002db2c0: ldr      x2, [sp, #0x60]
0x1002db2c4: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002db2c8: mov      x23, x0
0x1002db2cc: mov      x0, x22
0x1002db2d0: bl       #0x10034f00c
0x1002db2d4: tbnz     w23, #0, #0x1002db324
0x1002db2d8: str      x26, [sp, #0x20]
0x1002db2dc: adrp     x8, #0x1003d1000
0x1002db2e0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002db2e4: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002db2e8: adrp     x0, #0x1003b5000
0x1002db2ec: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db2f0: adrp     x5, #0x1003ed000
0x1002db2f4: add      x5, x5, #0x688
0x1002db2f8: mov      w1, #0xd89
0x1002db2fc: mov      x3, #-1
0x1002db300: mov      x4, #0
0x1002db304: bl       #0x100321bf8
0x1002db308: mov      x29, x29
0x1002db30c: bl       #0x10034f04c
0x1002db310: str      x0, [sp, #0x10]
0x1002db314: mov      x0, x21
0x1002db318: bl       #0x10034f00c
0x1002db31c: b        #0x1002db1a8
0x1002db320: mov      x26, #0
0x1002db324: ldr      x0, [sp, #0x58]
0x1002db328: bl       #0x100002480
0x1002db32c: mov      x29, x29
0x1002db330: bl       #0x10034f04c
0x1002db334: mov      x22, x0
0x1002db338: bl       #0x10034f00c
0x1002db33c: str      x26, [sp, #0x20]
0x1002db340: cbz      x22, #0x1002db3ec
0x1002db344: ldr      x0, [x28, #0x40]
0x1002db348: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002db34c: mov      x29, x29
0x1002db350: bl       #0x10034f04c
0x1002db354: mov      x22, x0
0x1002db358: adrp     x2, #0x1003ed000
0x1002db35c: add      x2, x2, #0x6a8
0x1002db360: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002db364: mov      x26, x0
0x1002db368: mov      x0, x22
0x1002db36c: bl       #0x10034f00c
0x1002db370: mov      x0, x26
0x1002db374: bl       #0x100002480
0x1002db378: mov      x29, x29
0x1002db37c: bl       #0x10034f04c
0x1002db380: str      x26, [sp, #0x18]
0x1002db384: cbz      x0, #0x1002db3a8
0x1002db388: mov      x22, x0
0x1002db38c: mov      x0, x26
0x1002db390: ldr      x2, [sp, #0x58]
0x1002db394: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002db398: mov      x23, x0
0x1002db39c: mov      x0, x22
0x1002db3a0: bl       #0x10034f00c
0x1002db3a4: tbnz     w23, #0, #0x1002db3f0
0x1002db3a8: adrp     x8, #0x1003d1000
0x1002db3ac: add      x8, x8, #0x120  ; _MobileActivationErrorDomain
0x1002db3b0: ldr      x2, [x8]  ; _MobileActivationErrorDomain
0x1002db3b4: adrp     x0, #0x1003b5000
0x1002db3b8: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db3bc: adrp     x5, #0x1003ed000
0x1002db3c0: add      x5, x5, #0x6c8
0x1002db3c4: mov      w1, #0xd91
0x1002db3c8: mov      x3, #-1
0x1002db3cc: mov      x4, #0
0x1002db3d0: bl       #0x100321bf8
0x1002db3d4: mov      x29, x29
0x1002db3d8: bl       #0x10034f04c
0x1002db3dc: str      x0, [sp, #0x10]
0x1002db3e0: mov      x0, x21
0x1002db3e4: bl       #0x10034f00c
0x1002db3e8: b        #0x1002db1ac
0x1002db3ec: str      xzr, [sp, #0x18]
0x1002db3f0: cbz      w19, #0x1002db224
0x1002db3f4: adrp     x8, #0x1003d2000
0x1002db3f8: add      x8, x8, #0xb0  ; _kMAOptionsBAAOIDDeviceOSInformation
0x1002db3fc: ldr      x1, [x8]  ; _kMAOptionsBAAOIDDeviceOSInformation
