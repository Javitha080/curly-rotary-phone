0x1002eda4c: pacibsp  
0x1002eda50: sub      sp, sp, #0x60
0x1002eda54: stp      x26, x25, [sp, #0x10]
0x1002eda58: stp      x24, x23, [sp, #0x20]
0x1002eda5c: stp      x22, x21, [sp, #0x30]
0x1002eda60: stp      x20, x19, [sp, #0x40]
0x1002eda64: stp      x29, x30, [sp, #0x50]
0x1002eda68: add      x29, sp, #0x50
0x1002eda6c: mov      x20, x5
0x1002eda70: mov      x21, x3
0x1002eda74: mov      x23, x2
0x1002eda78: mov      x22, x1
0x1002eda7c: mov      x24, x0
0x1002eda80: mov      x0, x4
0x1002eda84: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _evaluateUCRTTrustWithCerts+0x38
0x1002eda88: mov      x19, x0
0x1002eda8c: str      xzr, [sp, #8]
0x1002eda90: cbz      x24, #0x1002edaa8
0x1002eda94: cbz      x22, #0x1002edaa8
0x1002eda98: cbz      x23, #0x1002edaa8
0x1002eda9c: cbz      x19, #0x1002edad0
0x1002edaa0: cbnz     w21, #0x1002edaec
0x1002edaa4: b        #0x1002edb14
0x1002edaa8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edaac: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edab0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edab4: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002edab8: add      x0, x0, #0x617  ; c@"evaluateUCRTTrustWithCerts"
0x1002edabc: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002edac0: add      x5, x5, #0xea8  ; cf@"Invalid input(s)."
0x1002edac4: mov      w1, #0xb4
0x1002edac8: mov      x3, #-2
0x1002edacc: b        #0x1002edc04
0x1002edad0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002edad4: ldr      x0, [x8, #0x130]  ; -> __mh_execute_header+0x18d
0x1002edad8: bl       #0x100350320  ; objc_msgSend$date  ; _evaluateUCRTTrustWithCerts+0x8c
0x1002edadc: mov      x29, x29
0x1002edae0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrustWithCerts+0x94
0x1002edae4: mov      x19, x0
0x1002edae8: cbz      w21, #0x1002edb14
0x1002edaec: mov      x0, x19
0x1002edaf0: bl       #0x100352520  ; objc_msgSend$timeIntervalSinceReferenceDate  ; _evaluateUCRTTrustWithCerts+0xa4
0x1002edaf4: mov      x0, x24
0x1002edaf8: bl       #0x10034e4cc  ; __merge_dict_cb.cold.1+0x30c  ; _evaluateUCRTTrustWithCerts+0xac
0x1002edafc: cbz      w0, #0x1002edbe0
0x1002edb00: mov      x0, x19
0x1002edb04: bl       #0x100352520  ; objc_msgSend$timeIntervalSinceReferenceDate  ; _evaluateUCRTTrustWithCerts+0xb8
0x1002edb08: mov      x0, x22
0x1002edb0c: bl       #0x10034e4cc  ; __merge_dict_cb.cold.1+0x30c  ; _evaluateUCRTTrustWithCerts+0xc0
0x1002edb10: tbz      w0, #0, #0x1002edbe0
0x1002edb14: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002edb18: ldr      x0, [x8, #0x158]  ; -> __mh_execute_header+0x192
0x1002edb1c: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _evaluateUCRTTrustWithCerts+0xd0
0x1002edb20: mov      x21, x0
0x1002edb24: cbz      x0, #0x1002edca4
0x1002edb28: mov      x0, x24
0x1002edb2c: bl       #0x10034e45c  ; __merge_dict_cb.cold.1+0x29c  ; _evaluateUCRTTrustWithCerts+0xe0
0x1002edb30: mov      x25, x0
0x1002edb34: cbz      x0, #0x1002edce0
0x1002edb38: mov      x0, x21
0x1002edb3c: mov      x2, x25
0x1002edb40: bl       #0x10034f920  ; objc_msgSend$appendData:  ; _evaluateUCRTTrustWithCerts+0xf4
0x1002edb44: mov      x0, x22
0x1002edb48: bl       #0x10034e45c  ; __merge_dict_cb.cold.1+0x29c  ; _evaluateUCRTTrustWithCerts+0xfc
0x1002edb4c: mov      x24, x0
0x1002edb50: mov      x0, x25
0x1002edb54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrustWithCerts+0x108
0x1002edb58: cbz      x24, #0x1002edd20
0x1002edb5c: mov      x0, x21
0x1002edb60: mov      x2, x24
0x1002edb64: bl       #0x10034f920  ; objc_msgSend$appendData:  ; _evaluateUCRTTrustWithCerts+0x118
0x1002edb68: mov      x0, x23
0x1002edb6c: bl       #0x10034e45c  ; __merge_dict_cb.cold.1+0x29c  ; _evaluateUCRTTrustWithCerts+0x120
0x1002edb70: mov      x22, x0
0x1002edb74: mov      x0, x24
0x1002edb78: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrustWithCerts+0x12c
0x1002edb7c: cbz      x22, #0x1002edd60
0x1002edb80: mov      x0, x21
0x1002edb84: mov      x2, x22
0x1002edb88: bl       #0x10034f920  ; objc_msgSend$appendData:  ; _evaluateUCRTTrustWithCerts+0x13c
0x1002edb8c: mov      x0, x23
0x1002edb90: bl       #0x10034e48c  ; __merge_dict_cb.cold.1+0x2cc  ; _evaluateUCRTTrustWithCerts+0x144
0x1002edb94: mov      x24, x0
0x1002edb98: cbz      x0, #0x1002edd9c
0x1002edb9c: add      x1, sp, #8
0x1002edba0: mov      x0, x24
0x1002edba4: bl       #0x10034e58c  ; __merge_dict_cb.cold.1+0x3cc  ; _evaluateUCRTTrustWithCerts+0x158
0x1002edba8: mov      x25, x0
0x1002edbac: cbz      x0, #0x1002edddc
0x1002edbb0: str      xzr, [sp]
0x1002edbb4: mov      x2, sp
0x1002edbb8: mov      x0, x21
0x1002edbbc: mov      x1, x25
0x1002edbc0: bl       #0x1002ed908  ; _evaluateUCRTTrust+0x0  ; _evaluateUCRTTrustWithCerts+0x174
0x1002edbc4: mov      x26, x0
0x1002edbc8: ldr      x0, [sp]
0x1002edbcc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _evaluateUCRTTrustWithCerts+0x180
0x1002edbd0: mov      x23, x0
0x1002edbd4: tbz      w26, #0, #0x1002ede18
0x1002edbd8: mov      w26, #1
0x1002edbdc: b        #0x1002edc44
0x1002edbe0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edbe4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edbe8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edbec: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002edbf0: add      x0, x0, #0x617  ; c@"evaluateUCRTTrustWithCerts"
0x1002edbf4: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002edbf8: add      x5, x5, #0x128  ; cf@"Certificate is expired."
0x1002edbfc: mov      w1, #0xc4
0x1002edc00: mov      x3, #-1
0x1002edc04: mov      x4, #0
0x1002edc08: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateUCRTTrustWithCerts+0x1bc
0x1002edc0c: mov      x29, x29
0x1002edc10: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrustWithCerts+0x1c4
0x1002edc14: mov      x23, x0
0x1002edc18: mov      x21, #0
0x1002edc1c: mov      x22, #0
0x1002edc20: mov      x25, #0
0x1002edc24: mov      x24, #0
0x1002edc28: cbz      x20, #0x1002edc38
0x1002edc2c: mov      x0, x23
0x1002edc30: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _evaluateUCRTTrustWithCerts+0x1e4
0x1002edc34: str      x23, [x20]
0x1002edc38: mov      w26, #0
0x1002edc3c: mov      w20, #0
0x1002edc40: cbz      x24, #0x1002edc50
0x1002edc44: mov      x0, x24
0x1002edc48: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _evaluateUCRTTrustWithCerts+0x1fc
0x1002edc4c: mov      x20, x26
0x1002edc50: ldr      x0, [sp, #8]
0x1002edc54: cbz      x0, #0x1002edc5c
0x1002edc58: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _evaluateUCRTTrustWithCerts+0x20c
0x1002edc5c: mov      x0, x25
0x1002edc60: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrustWithCerts+0x214
0x1002edc64: mov      x0, x22
0x1002edc68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrustWithCerts+0x21c
0x1002edc6c: mov      x0, x23
0x1002edc70: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrustWithCerts+0x224
0x1002edc74: mov      x0, x21
0x1002edc78: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrustWithCerts+0x22c
0x1002edc7c: mov      x0, x19