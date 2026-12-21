0x1002fd0e0: b        #0x1002fd7a4
0x1002fd0e4: str      xzr, [sp, #0x68]
0x1002fd0e8: str      xzr, [sp, #0x98]
0x1002fd0ec: mov      w20, #0
0x1002fd0f0: b        #0x1002fd160
0x1002fd0f4: mov      w20, #0
0x1002fd0f8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fd0fc: add      x8, x8, #0x840  ; _kMADSPExpirationDate+0x0
0x1002fd100: ldr      x21, [x8]  ; -> cf@"DSPExpirationDate"
0x1002fd104: mov      x0, x19
0x1002fd108: mov      x2, x21
0x1002fd10c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_activate+0x2dc
0x1002fd110: mov      x29, x29
0x1002fd114: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x2e4
0x1002fd118: mov      x22, x0
0x1002fd11c: bl       #0x100002480  ; _isNSString+0x0  ; _handle_activate+0x2ec
0x1002fd120: mov      x29, x29
0x1002fd124: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x2f4
0x1002fd128: mov      x23, x0
0x1002fd12c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x2fc
0x1002fd130: mov      x0, x22
0x1002fd134: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x304
0x1002fd138: str      x19, [sp, #0x68]
0x1002fd13c: cbz      x23, #0x1002fd15c
0x1002fd140: mov      x0, x19
0x1002fd144: mov      x2, x21
0x1002fd148: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_activate+0x318
0x1002fd14c: mov      x29, x29
0x1002fd150: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x320
0x1002fd154: str      x0, [sp, #0x98]
0x1002fd158: b        #0x1002fd160
0x1002fd15c: str      xzr, [sp, #0x98]
0x1002fd160: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fd164: add      x8, x8, #0x6a0  ; _kMAUseFactoryCertificates+0x0
0x1002fd168: ldr      x21, [x8]  ; -> cf@"UseFactoryCertificates"
0x1002fd16c: mov      x0, x27
0x1002fd170: mov      x2, x21
0x1002fd174: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_activate+0x344
0x1002fd178: mov      x29, x29
0x1002fd17c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x34c
0x1002fd180: mov      x22, x0
0x1002fd184: bl       #0x10000240c  ; _isNSNumber+0x0  ; _handle_activate+0x354
0x1002fd188: mov      x29, x29
0x1002fd18c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x35c
0x1002fd190: adrp     x28, #0x1003d1000  ; page 0x1003d1000
0x1002fd194: add      x28, x28, #0x6a8  ; c@"(E?"
0x1002fd198: adrp     x19, #0x1003d1000  ; page 0x1003d1000
0x1002fd19c: add      x19, x19, #0x6c0  ; _kMAUseEnhancedValidationWithVersionCheck+0x0
0x1002fd1a0: cbz      x0, #0x1002fd348
0x1002fd1a4: mov      x23, x0
0x1002fd1a8: mov      x0, x27
0x1002fd1ac: mov      x2, x21
0x1002fd1b0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_activate+0x380
0x1002fd1b4: mov      x29, x29
0x1002fd1b8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x388
0x1002fd1bc: mov      x24, x0
0x1002fd1c0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _handle_activate+0x390
0x1002fd1c4: mov      x25, x0
0x1002fd1c8: mov      x0, x24
0x1002fd1cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x39c
0x1002fd1d0: mov      x0, x23
0x1002fd1d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x3a4
0x1002fd1d8: mov      x0, x22
0x1002fd1dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x3ac
0x1002fd1e0: ldr      x23, [x26]
0x1002fd1e4: cbz      w25, #0x1002fd358
0x1002fd1e8: adrp     x2, #0x1003fb000  ; page 0x1003fb000
0x1002fd1ec: ldr      x2, [x2, #0x190]  ; -> __mh_execute_header+0x199
0x1002fd1f0: mov      x0, x27
0x1002fd1f4: mov      x3, x23
0x1002fd1f8: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_activate+0x3c8
0x1002fd1fc: ldr      x3, [x28]  ; -> cf@"UseEnhancedValidation"
0x1002fd200: adrp     x22, #0x1003fb000  ; page 0x1003fb000
0x1002fd204: ldr      x22, [x22, #0x198]  ; -> __mh_execute_header+0x19a
0x1002fd208: mov      x0, x27
0x1002fd20c: mov      x2, x22
0x1002fd210: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_activate+0x3e0
0x1002fd214: ldr      x3, [x19]  ; -> cf@"UseEnhancedValidationWithVersionCheck"
0x1002fd218: mov      x0, x27
0x1002fd21c: mov      x2, x22
0x1002fd220: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_activate+0x3f0
0x1002fd224: stur     xzr, [x29, #-0x98]
0x1002fd228: sub      x3, x29, #0x98
0x1002fd22c: ldr      x0, [sp, #0x60]
0x1002fd230: ldr      x1, [sp, #0xb8]
0x1002fd234: mov      x2, x27
0x1002fd238: bl       #0x100325068  ; _verify_activation_record+0x0  ; _handle_activate+0x408
0x1002fd23c: mov      x24, x0
0x1002fd240: ldur     x0, [x29, #-0x98]
0x1002fd244: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x414
0x1002fd248: mov      x22, x0
0x1002fd24c: cmp      x24, #2
0x1002fd250: b.eq     #0x1002fd45c
0x1002fd254: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fd258: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fd25c: ldr      x24, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fd260: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fd264: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fd268: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fd26c: add      x5, x5, #0x268  ; cf@"Failed to validate activation record with factory certificates."
0x1002fd270: mov      w1, #0xfe0
0x1002fd274: mov      x2, x24
0x1002fd278: mov      x3, #-1
0x1002fd27c: mov      x4, x22
0x1002fd280: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x450
0x1002fd284: mov      x29, x29
0x1002fd288: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x458
0x1002fd28c: mov      x25, x0
0x1002fd290: mov      x0, x22
0x1002fd294: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x464
0x1002fd298: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _handle_activate+0x468
0x1002fd29c: cbz      w0, #0x1002fd458