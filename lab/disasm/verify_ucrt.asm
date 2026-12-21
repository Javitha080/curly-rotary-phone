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
0x1002da664: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0x2c
0x1002da668: mov      x27, x0
0x1002da66c: mov      x0, x19
0x1002da670: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0x38
0x1002da674: mov      x20, x0
0x1002da678: cbz      x0, #0x1002da758
0x1002da67c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002da680: add      x8, x8, #0x6a8  ; c@"(E?"
0x1002da684: ldr      x19, [x8]  ; -> cf@"UseEnhancedValidation"
0x1002da688: mov      x0, x20
0x1002da68c: mov      x2, x19
0x1002da690: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x58
0x1002da694: mov      x29, x29
0x1002da698: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x60
0x1002da69c: mov      x21, x0
0x1002da6a0: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_ucrt+0x68
0x1002da6a4: mov      x29, x29
0x1002da6a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x70
0x1002da6ac: mov      x22, x0
0x1002da6b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x78
0x1002da6b4: mov      x0, x21
0x1002da6b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x80
0x1002da6bc: cbz      x22, #0x1002da6e8
0x1002da6c0: mov      x0, x20
0x1002da6c4: mov      x2, x19
0x1002da6c8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x90
0x1002da6cc: mov      x29, x29
0x1002da6d0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x98
0x1002da6d4: mov      x19, x0
0x1002da6d8: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_ucrt+0xa0
0x1002da6dc: mov      x22, x0
0x1002da6e0: mov      x0, x19
0x1002da6e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xac
0x1002da6e8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002da6ec: add      x8, x8, #0x6c0  ; _kMAUseEnhancedValidationWithVersionCheck+0x0
0x1002da6f0: ldr      x19, [x8]  ; -> cf@"UseEnhancedValidationWithVersionCheck"
0x1002da6f4: mov      x0, x20
0x1002da6f8: mov      x2, x19
0x1002da6fc: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0xc4
0x1002da700: mov      x29, x29
0x1002da704: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xcc
0x1002da708: mov      x21, x0
0x1002da70c: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_ucrt+0xd4
0x1002da710: mov      x29, x29
0x1002da714: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xdc
0x1002da718: mov      x23, x0
0x1002da71c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xe4
0x1002da720: mov      x0, x21
0x1002da724: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xec
0x1002da728: cbz      x23, #0x1002da768
0x1002da72c: mov      x0, x20
0x1002da730: mov      x2, x19
0x1002da734: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0xfc
0x1002da738: mov      x29, x29
0x1002da73c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x104
0x1002da740: mov      x21, x0
0x1002da744: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_ucrt+0x10c
0x1002da748: mov      x19, x0
0x1002da74c: mov      x0, x21
0x1002da750: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x118
0x1002da754: b        #0x1002da76c
0x1002da758: str      xzr, [sp, #0x98]
0x1002da75c: mov      w22, #0
0x1002da760: mov      w19, #0
0x1002da764: b        #0x1002da7d4
0x1002da768: mov      w19, #0
0x1002da76c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002da770: add      x8, x8, #0x8f0  ; c@"HN?"
0x1002da774: ldr      x21, [x8]  ; -> cf@"ServerResponseDate"
0x1002da778: mov      x0, x20
0x1002da77c: mov      x2, x21
0x1002da780: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x148
0x1002da784: mov      x29, x29
0x1002da788: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x150
0x1002da78c: mov      x23, x0
0x1002da790: bl       #0x10033a2d8  ; _isNSDate+0x0  ; _verify_ucrt+0x158
0x1002da794: mov      x29, x29
0x1002da798: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x160
0x1002da79c: mov      x24, x0
0x1002da7a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x168
0x1002da7a4: mov      x0, x23
0x1002da7a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x170
0x1002da7ac: cbz      x24, #0x1002da7d0
0x1002da7b0: mov      x0, x20
0x1002da7b4: mov      x2, x21
0x1002da7b8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x180
0x1002da7bc: mov      x29, x29
0x1002da7c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x188
0x1002da7c4: str      x0, [sp, #0x98]
0x1002da7c8: mov      w21, #1
0x1002da7cc: b        #0x1002da7d8
0x1002da7d0: str      xzr, [sp, #0x98]
0x1002da7d4: mov      w21, #0
0x1002da7d8: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _verify_ucrt+0x1a0
0x1002da7dc: cbz      w0, #0x1002da888
0x1002da7e0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002da7e4: ldr      x0, [x8, #0x180]  ; -> __mh_execute_header+0x197
0x1002da7e8: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _verify_ucrt+0x1b0
0x1002da7ec: mov      x23, x0
0x1002da7f0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002da7f4: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1002da7f8: ldr      x2, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x1002da7fc: bl       #0x100351620  ; objc_msgSend$persistentDomainForName:  ; _verify_ucrt+0x1c4
0x1002da800: mov      x29, x29
0x1002da804: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x1cc
0x1002da808: mov      x26, x0
0x1002da80c: mov      x0, x23
0x1002da810: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x1d8
0x1002da814: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002da818: add      x8, x8, #0x698  ; _kMAUseQACertificates+0x0
0x1002da81c: ldr      x23, [x8]  ; -> cf@"UseQACertificates"
0x1002da820: mov      x0, x26
0x1002da824: mov      x2, x23
0x1002da828: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x1f0
0x1002da82c: mov      x29, x29
0x1002da830: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x1f8
0x1002da834: mov      x24, x0
0x1002da838: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_ucrt+0x200
0x1002da83c: mov      x29, x29
0x1002da840: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x208
0x1002da844: mov      x25, x0
0x1002da848: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x210
0x1002da84c: mov      x0, x24
0x1002da850: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x218
0x1002da854: str      x26, [sp, #0x48]
0x1002da858: cbz      x25, #0x1002da88c
0x1002da85c: mov      x0, x26
0x1002da860: mov      x2, x23
0x1002da864: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x22c
0x1002da868: mov      x29, x29
0x1002da86c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x234
0x1002da870: mov      x23, x0
0x1002da874: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_ucrt+0x23c
0x1002da878: mov      x26, x0
0x1002da87c: mov      x0, x23
0x1002da880: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x248
0x1002da884: b        #0x1002da890
0x1002da888: str      xzr, [sp, #0x48]
0x1002da88c: mov      w26, #0
0x1002da890: stur     xzr, [x29, #-0x60]
0x1002da894: adrp     x1, #0x1003b4000  ; page 0x1003b4000
0x1002da898: add      x1, x1, #0x9d5  ; c@"CERTIFICATE"
0x1002da89c: sub      x2, x29, #0x60
0x1002da8a0: str      x27, [sp, #0x50]
0x1002da8a4: mov      x0, x27
0x1002da8a8: bl       #0x1002ea9fc  ; _lockcrypto_decode_pems+0x0  ; _verify_ucrt+0x270
0x1002da8ac: mov      x29, x29
0x1002da8b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x278
0x1002da8b4: mov      x24, x0
0x1002da8b8: ldur     x0, [x29, #-0x60]
0x1002da8bc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0x284
0x1002da8c0: mov      x23, x0
0x1002da8c4: cbz      x24, #0x1002da958
0x1002da8c8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002da8cc: ldr      x8, [x8, #0x1a0]  ; -> __mh_execute_header+0x19b
0x1002da8d0: ldr      x27, [x8]
0x1002da8d4: mov      x0, x24
0x1002da8d8: mov      x2, #0
0x1002da8dc: bl       #0x100351540  ; objc_msgSend$objectAtIndexedSubscript:  ; _verify_ucrt+0x2a4
0x1002da8e0: mov      x29, x29
0x1002da8e4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x2ac
0x1002da8e8: mov      x28, x0
0x1002da8ec: mov      x0, x27
0x1002da8f0: mov      x1, x28
0x1002da8f4: bl       #0x10034e4bc  ; __merge_dict_cb.cold.1+0x2fc  ; _verify_ucrt+0x2bc
0x1002da8f8: mov      x25, x0
0x1002da8fc: mov      x0, x28
0x1002da900: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x2c8
0x1002da904: cbz      x25, #0x1002da9a4
0x1002da908: mov      x0, x24
0x1002da90c: bl       #0x100350020  ; objc_msgSend$count  ; _verify_ucrt+0x2d4
0x1002da910: cmp      x0, #2
0x1002da914: b.lo     #0x1002da9c8
0x1002da918: mov      x0, x24
0x1002da91c: mov      w2, #1
0x1002da920: bl       #0x100351540  ; objc_msgSend$objectAtIndexedSubscript:  ; _verify_ucrt+0x2e8
0x1002da924: mov      x29, x29
0x1002da928: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x2f0
0x1002da92c: mov      x26, x0
0x1002da930: mov      x0, x27
0x1002da934: mov      x1, x26
0x1002da938: bl       #0x10034e4bc  ; __merge_dict_cb.cold.1+0x2fc  ; _verify_ucrt+0x300
0x1002da93c: mov      x27, x0
0x1002da940: mov      x0, x26
0x1002da944: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x30c
0x1002da948: cbz      x27, #0x1002dade4
0x1002da94c: mov      x0, x27
0x1002da950: mov      x27, #0
0x1002da954: b        #0x1002daa30
0x1002da958: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002da95c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002da960: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002da964: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002da968: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002da96c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002da970: add      x5, x5, #0xae8  ; cf@"Failed to query certificate(s) from pem data."
0x1002da974: mov      w1, #0xd21
0x1002da978: mov      x3, #-1
0x1002da97c: mov      x4, x23
0x1002da980: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0x348
0x1002da984: mov      x29, x29
0x1002da988: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x350
0x1002da98c: mov      x21, x0
0x1002da990: mov      x0, x23
0x1002da994: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x35c
0x1002da998: str      xzr, [sp, #0x40]
0x1002da99c: mov      x25, #0
0x1002da9a0: b        #0x1002dae28
0x1002da9a4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002da9a8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002da9ac: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002da9b0: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002da9b4: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002da9b8: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002da9bc: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x1002da9c0: mov      w1, #0xd27
0x1002da9c4: b        #0x1002dae04
0x1002da9c8: stur     x23, [x29, #-0x68]
0x1002da9cc: sub      x2, x29, #0x68
0x1002da9d0: mov      w0, #9
0x1002da9d4: mov      x1, x26
0x1002da9d8: bl       #0x10031125c  ; _copyRootCertificate+0x0  ; _verify_ucrt+0x3a0
0x1002da9dc: mov      x29, x29
0x1002da9e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x3a8
0x1002da9e4: mov      x27, x0
0x1002da9e8: ldur     x0, [x29, #-0x68]
0x1002da9ec: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0x3b4
0x1002da9f0: mov      x26, x0
0x1002da9f4: mov      x0, x23
0x1002da9f8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x3c0
0x1002da9fc: cbz      x27, #0x1002daf8c
0x1002daa00: stur     x26, [x29, #-0x70]
0x1002daa04: sub      x1, x29, #0x70
0x1002daa08: mov      x0, x27
0x1002daa0c: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _verify_ucrt+0x3d4
0x1002daa10: mov      x28, x0
0x1002daa14: ldur     x0, [x29, #-0x70]
0x1002daa18: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0x3e0
0x1002daa1c: mov      x23, x0
0x1002daa20: mov      x0, x26
0x1002daa24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x3ec
0x1002daa28: cbz      x28, #0x1002db010
0x1002daa2c: mov      x0, x28
0x1002daa30: mov      x26, x27
0x1002daa34: stur     x27, [x29, #-0x78]
0x1002daa38: str      x0, [sp, #0x90]
0x1002daa3c: bl       #0x10034e47c  ; __merge_dict_cb.cold.1+0x2bc  ; _verify_ucrt+0x404
0x1002daa40: mov      x27, x0
0x1002daa44: sub      x1, x29, #0x78
0x1002daa48: bl       #0x1003115d0  ; _copyRootCertificateAndTypeWithSubjectDN+0x0  ; _verify_ucrt+0x410
0x1002daa4c: mov      x28, x0
0x1002daa50: mov      x0, x27
0x1002daa54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x41c
0x1002daa58: ldur     x0, [x29, #-0x78]
0x1002daa5c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0x424
0x1002daa60: mov      x27, x0
0x1002daa64: mov      x0, x26
0x1002daa68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x430
0x1002daa6c: str      x27, [sp, #0x40]
0x1002daa70: cbz      w28, #0x1002dada0
0x1002daa74: str      w28, [sp, #0x10]
0x1002daa78: stur     x23, [x29, #-0x80]
0x1002daa7c: sub      x1, x29, #0x80
0x1002daa80: mov      x0, x27
0x1002daa84: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _verify_ucrt+0x44c
0x1002daa88: mov      x28, x0
0x1002daa8c: ldur     x0, [x29, #-0x80]
0x1002daa90: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0x458
0x1002daa94: mov      x26, x0
0x1002daa98: mov      x0, x23
0x1002daa9c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x464
0x1002daaa0: cbz      x28, #0x1002dafcc
0x1002daaa4: stur     x26, [x29, #-0x88]
0x1002daaa8: sub      x5, x29, #0x88
0x1002daaac: mov      x0, x25
0x1002daab0: ldp      x1, x4, [sp, #0x90]
0x1002daab4: str      x28, [sp, #0x38]
0x1002daab8: mov      x2, x28
0x1002daabc: mov      x3, x21
0x1002daac0: bl       #0x1002eda4c  ; _evaluateUCRTTrustWithCerts+0x0  ; _verify_ucrt+0x488
0x1002daac4: mov      x21, x0
0x1002daac8: ldur     x0, [x29, #-0x88]
0x1002daacc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0x494
0x1002daad0: mov      x23, x0
0x1002daad4: mov      x0, x26
0x1002daad8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x4a0
0x1002daadc: tbz      w21, #0, #0x1002db078
0x1002daae0: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002daae4: add      x8, x8, #0x70  ; _kMAOptionsBAAOIDUCRTDeviceIdentifiers+0x0
0x1002daae8: ldr      x1, [x8]  ; -> cf@"1.2.840.113635.100.10.1"
0x1002daaec: stur     x23, [x29, #-0x90]
0x1002daaf0: sub      x2, x29, #0x90
0x1002daaf4: mov      x0, x25
0x1002daaf8: bl       #0x1002e6da0  ; _lockcrypto_query_certificate_properties+0x0  ; _verify_ucrt+0x4c0
0x1002daafc: mov      x29, x29
0x1002dab00: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x4c8
0x1002dab04: mov      x26, x0
0x1002dab08: ldur     x0, [x29, #-0x90]
0x1002dab0c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_ucrt+0x4d4
0x1002dab10: mov      x21, x0
0x1002dab14: mov      x0, x23
0x1002dab18: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x4e0
0x1002dab1c: cbz      x26, #0x1002db0f0
0x1002dab20: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002dab24: add      x8, x8, #0x170  ; _kMAUCRTSRNM+0x0
0x1002dab28: ldr      x2, [x8]  ; -> cf@"srnm"
0x1002dab2c: mov      x0, x26
0x1002dab30: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x4f8
0x1002dab34: mov      x29, x29
0x1002dab38: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x500
0x1002dab3c: mov      x27, x0
0x1002dab40: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002dab44: add      x8, x8, #0x190  ; _kMAUCRTUDID+0x0
0x1002dab48: ldr      x2, [x8]  ; -> cf@"udid"
0x1002dab4c: mov      x0, x26
0x1002dab50: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x518
0x1002dab54: mov      x29, x29
0x1002dab58: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x520
0x1002dab5c: str      x0, [sp, #0x78]
0x1002dab60: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002dab64: add      x8, x8, #0x188  ; c@"hZ?"
0x1002dab68: ldr      x2, [x8]  ; -> cf@"meid"
0x1002dab6c: mov      x0, x26
0x1002dab70: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x538
0x1002dab74: mov      x29, x29
0x1002dab78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x540
0x1002dab7c: str      x0, [sp, #0x68]
0x1002dab80: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002dab84: add      x8, x8, #0x178  ; c@"(Z?"
0x1002dab88: ldr      x2, [x8]  ; -> cf@"imei"
0x1002dab8c: mov      x0, x26
0x1002dab90: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x558
0x1002dab94: mov      x29, x29
0x1002dab98: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x560
0x1002dab9c: str      x0, [sp, #0x60]
0x1002daba0: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002daba4: add      x8, x8, #0x180  ; c@"HZ?"
0x1002daba8: ldr      x2, [x8]  ; -> cf@"ime2"
0x1002dabac: str      x26, [sp, #0x30]
0x1002dabb0: mov      x0, x26
0x1002dabb4: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_ucrt+0x57c
0x1002dabb8: mov      x29, x29
0x1002dabbc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x584
0x1002dabc0: str      x0, [sp, #0x58]
0x1002dabc4: adrp     x28, #0x1003fb000  ; page 0x1003fb000
0x1002dabc8: ldr      x0, [x28, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1002dabcc: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_ucrt+0x594
0x1002dabd0: mov      x29, x29
0x1002dabd4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x59c
0x1002dabd8: mov      x23, x0
0x1002dabdc: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002dabe0: add      x2, x2, #0x5c8  ; cf@"SerialNumber"
0x1002dabe4: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_ucrt+0x5ac
0x1002dabe8: str      x0, [sp, #0x88]
0x1002dabec: mov      x0, x23
0x1002dabf0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x5b8
0x1002dabf4: str      x27, [sp, #0x80]
0x1002dabf8: mov      x0, x27
0x1002dabfc: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0x5c4
0x1002dac00: mov      x29, x29
0x1002dac04: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x5cc
0x1002dac08: cbz      x0, #0x1002db15c
0x1002dac0c: mov      x23, x0
0x1002dac10: ldr      x27, [sp, #0x88]
0x1002dac14: mov      x0, x27
0x1002dac18: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0x5e0
0x1002dac1c: mov      x29, x29
0x1002dac20: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x5e8
0x1002dac24: cbz      x0, #0x1002db154
0x1002dac28: mov      x26, x0
0x1002dac2c: mov      x0, x27
0x1002dac30: ldr      x2, [sp, #0x80]
0x1002dac34: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_ucrt+0x5fc
0x1002dac38: mov      x27, x0
0x1002dac3c: mov      x0, x26
0x1002dac40: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x608
0x1002dac44: mov      x0, x23
0x1002dac48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x610
0x1002dac4c: tbz      w27, #0, #0x1002db15c
0x1002dac50: ldr      x0, [x28, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1002dac54: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_ucrt+0x61c
0x1002dac58: mov      x29, x29
0x1002dac5c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x624
0x1002dac60: mov      x23, x0
0x1002dac64: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002dac68: add      x2, x2, #0x608  ; cf@"UniqueDeviceID"
0x1002dac6c: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_ucrt+0x634
0x1002dac70: str      x0, [sp, #0x70]
0x1002dac74: mov      x0, x23
0x1002dac78: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x640
0x1002dac7c: ldr      x0, [sp, #0x78]
0x1002dac80: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0x648
0x1002dac84: mov      x29, x29
0x1002dac88: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x650
0x1002dac8c: cbz      x0, #0x1002db1d8
0x1002dac90: mov      x23, x0
0x1002dac94: ldr      x27, [sp, #0x70]
0x1002dac98: mov      x0, x27
0x1002dac9c: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0x664
0x1002daca0: mov      x29, x29
0x1002daca4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x66c
0x1002daca8: cbz      x0, #0x1002db1d0
0x1002dacac: mov      x26, x0
0x1002dacb0: mov      x0, x27
0x1002dacb4: ldr      x2, [sp, #0x78]
0x1002dacb8: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_ucrt+0x680
0x1002dacbc: mov      x27, x0
0x1002dacc0: mov      x0, x26
0x1002dacc4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x68c
0x1002dacc8: mov      x0, x23
0x1002daccc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x694
0x1002dacd0: tbz      w27, #0, #0x1002db1d8
0x1002dacd4: orr      w8, w22, w19
0x1002dacd8: tbz      w8, #0, #0x1002db21c
0x1002dacdc: ldr      x0, [sp, #0x68]
0x1002dace0: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0x6a8
0x1002dace4: mov      x29, x29
0x1002dace8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x6b0
0x1002dacec: mov      x22, x0
0x1002dacf0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x6b8
0x1002dacf4: cbz      x22, #0x1002db254
0x1002dacf8: ldr      x0, [x28, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1002dacfc: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_ucrt+0x6c4
0x1002dad00: mov      x29, x29
0x1002dad04: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x6cc
0x1002dad08: mov      x22, x0
0x1002dad0c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002dad10: add      x2, x2, #0x648  ; cf@"MobileEquipmentIdentifier"
0x1002dad14: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_ucrt+0x6dc
0x1002dad18: mov      x26, x0
0x1002dad1c: mov      x0, x22
0x1002dad20: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x6e8
0x1002dad24: mov      x0, x26
0x1002dad28: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0x6f0
0x1002dad2c: mov      x29, x29
0x1002dad30: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x6f8
0x1002dad34: cbz      x0, #0x1002dad58
0x1002dad38: mov      x22, x0
0x1002dad3c: mov      x0, x26
0x1002dad40: ldr      x2, [sp, #0x68]
0x1002dad44: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_ucrt+0x70c
0x1002dad48: mov      x23, x0
0x1002dad4c: mov      x0, x22
0x1002dad50: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x718
0x1002dad54: tbnz     w23, #0, #0x1002db258
0x1002dad58: str      x26, [sp, #0x28]
0x1002dad5c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dad60: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002dad64: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002dad68: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002dad6c: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dad70: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002dad74: add      x5, x5, #0x668  ; cf@"Invalid MEID."
0x1002dad78: mov      w1, #0xd81
0x1002dad7c: mov      x3, #-1
0x1002dad80: mov      x4, #0
0x1002dad84: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0x74c
0x1002dad88: mov      x29, x29
0x1002dad8c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x754
0x1002dad90: str      x0, [sp, #0x10]
0x1002dad94: mov      x0, x21
0x1002dad98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x760
0x1002dad9c: b        #0x1002db1a4
0x1002dada0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dada4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002dada8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002dadac: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002dadb0: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dadb4: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002dadb8: add      x5, x5, #0x588  ; cf@"Failed to load UCRT root CA certificate."
0x1002dadbc: mov      w1, #0xd4b
0x1002dadc0: mov      x3, #-1
0x1002dadc4: mov      x4, x23
0x1002dadc8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0x790
0x1002dadcc: mov      x29, x29
0x1002dadd0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0x798
0x1002dadd4: mov      x21, x0
0x1002dadd8: mov      x0, x23
0x1002daddc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0x7a4
0x1002dade0: b        #0x1002dae2c
0x1002dade4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dade8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002dadec: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002dadf0: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002dadf4: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002dadf8: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002dadfc: add      x5, x5, #0x548  ; cf@"Failed to create intermediate certificate from pem data."