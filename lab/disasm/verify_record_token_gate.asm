# range_1003246e0_100324a44  0x1003246e0..0x100324a44  (0x364 bytes, 217 insns)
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
