0x1002ed908: pacibsp  
0x1002ed90c: sub      sp, sp, #0x50
0x1002ed910: stp      x24, x23, [sp, #0x10]
0x1002ed914: stp      x22, x21, [sp, #0x20]
0x1002ed918: stp      x20, x19, [sp, #0x30]
0x1002ed91c: stp      x29, x30, [sp, #0x40]
0x1002ed920: add      x29, sp, #0x40
0x1002ed924: mov      x21, x2
0x1002ed928: mov      x20, x1
0x1002ed92c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _evaluateUCRTTrust+0x24
0x1002ed930: mov      x19, x0
0x1002ed934: mov      x0, x20
0x1002ed938: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _evaluateUCRTTrust+0x30
0x1002ed93c: mov      x20, x0
0x1002ed940: cbz      x19, #0x1002ed9c4
0x1002ed944: mov      x0, x19
0x1002ed948: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _evaluateUCRTTrust+0x40
0x1002ed94c: bl       #0x10034fae0  ; objc_msgSend$bytes  ; _evaluateUCRTTrust+0x44
0x1002ed950: mov      x22, x0
0x1002ed954: mov      x0, x19
0x1002ed958: bl       #0x1003511c0  ; objc_msgSend$length  ; _evaluateUCRTTrust+0x50
0x1002ed95c: mov      x23, x0
0x1002ed960: mov      x0, x20
0x1002ed964: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _evaluateUCRTTrust+0x5c
0x1002ed968: bl       #0x10034fae0  ; objc_msgSend$bytes  ; _evaluateUCRTTrust+0x60
0x1002ed96c: mov      x24, x0
0x1002ed970: mov      x0, x20
0x1002ed974: bl       #0x1003511c0  ; objc_msgSend$length  ; _evaluateUCRTTrust+0x6c
0x1002ed978: mov      x3, x0
0x1002ed97c: mov      x0, x22
0x1002ed980: mov      x1, x23
0x1002ed984: mov      x2, x24
0x1002ed988: mov      x4, #0
0x1002ed98c: mov      x5, #0
0x1002ed990: bl       #0x10034710c  ; _CTEvaluateUcrtTestRoot+0x0  ; _evaluateUCRTTrust+0x88
0x1002ed994: cbz      w0, #0x1002eda14
0x1002ed998: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed99c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ed9a0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ed9a4: str      x0, [sp]
0x1002ed9a8: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed9ac: add      x0, x0, #0x5e4  ; c@"evaluateUCRTTrust"
0x1002ed9b0: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002ed9b4: add      x5, x5, #0x108  ; cf@"Failed to evaluate trust: 0x%08x"
0x1002ed9b8: mov      w1, #0x99
0x1002ed9bc: mov      x3, #-1
0x1002ed9c0: b        #0x1002ed9e8
0x1002ed9c4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed9c8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ed9cc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ed9d0: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed9d4: add      x0, x0, #0x5e4  ; c@"evaluateUCRTTrust"
0x1002ed9d8: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002ed9dc: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002ed9e0: mov      w1, #0x93
0x1002ed9e4: mov      x3, #-2
0x1002ed9e8: mov      x4, #0
0x1002ed9ec: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateUCRTTrust+0xe4
0x1002ed9f0: mov      x29, x29
0x1002ed9f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrust+0xec
0x1002ed9f8: cbz      x21, #0x1002eda0c
0x1002ed9fc: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _evaluateUCRTTrust+0xf4
0x1002eda00: mov      w22, #0
0x1002eda04: str      x0, [x21]
0x1002eda08: b        #0x1002eda1c
0x1002eda0c: mov      w22, #0
0x1002eda10: b        #0x1002eda1c
0x1002eda14: mov      x0, #0
0x1002eda18: mov      w22, #1
0x1002eda1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrust+0x114
0x1002eda20: mov      x0, x20
0x1002eda24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrust+0x11c
0x1002eda28: mov      x0, x19
0x1002eda2c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrust+0x124
0x1002eda30: mov      x0, x22
0x1002eda34: ldp      x29, x30, [sp, #0x40]
0x1002eda38: ldp      x20, x19, [sp, #0x30]
0x1002eda3c: ldp      x22, x21, [sp, #0x20]
0x1002eda40: ldp      x24, x23, [sp, #0x10]
0x1002eda44: add      sp, sp, #0x50
0x1002eda48: retab    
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
0x1002edc80: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrustWithCerts+0x234
0x1002edc84: mov      x0, x20
0x1002edc88: ldp      x29, x30, [sp, #0x50]
0x1002edc8c: ldp      x20, x19, [sp, #0x40]
0x1002edc90: ldp      x22, x21, [sp, #0x30]
0x1002edc94: ldp      x24, x23, [sp, #0x20]
0x1002edc98: ldp      x26, x25, [sp, #0x10]
0x1002edc9c: add      sp, sp, #0x60
0x1002edca0: retab    
0x1002edca4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edca8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edcac: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edcb0: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002edcb4: add      x0, x0, #0x617  ; c@"evaluateUCRTTrustWithCerts"
0x1002edcb8: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002edcbc: add      x5, x5, #0x148  ; cf@"Failed to allocate data."
0x1002edcc0: mov      w1, #0xcd
0x1002edcc4: mov      x3, #-1
0x1002edcc8: mov      x4, #0
0x1002edccc: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateUCRTTrustWithCerts+0x280
0x1002edcd0: mov      x29, x29
0x1002edcd4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrustWithCerts+0x288
0x1002edcd8: mov      x23, x0
0x1002edcdc: b        #0x1002edc1c
0x1002edce0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edce4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edce8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edcec: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002edcf0: add      x0, x0, #0x617  ; c@"evaluateUCRTTrustWithCerts"
0x1002edcf4: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002edcf8: add      x5, x5, #0x168  ; cf@"Failed to copy certificate."
0x1002edcfc: mov      w1, #0xd3
0x1002edd00: mov      x3, #-1
0x1002edd04: mov      x4, #0
0x1002edd08: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateUCRTTrustWithCerts+0x2bc
0x1002edd0c: mov      x29, x29
0x1002edd10: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrustWithCerts+0x2c4
0x1002edd14: mov      x23, x0
0x1002edd18: mov      x22, #0
0x1002edd1c: b        #0x1002edc24
0x1002edd20: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edd24: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edd28: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edd2c: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002edd30: add      x0, x0, #0x617  ; c@"evaluateUCRTTrustWithCerts"
0x1002edd34: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002edd38: add      x5, x5, #0x168  ; cf@"Failed to copy certificate."
0x1002edd3c: mov      w1, #0xdb
0x1002edd40: mov      x3, #-1
0x1002edd44: mov      x4, #0
0x1002edd48: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateUCRTTrustWithCerts+0x2fc
0x1002edd4c: mov      x29, x29
0x1002edd50: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrustWithCerts+0x304
0x1002edd54: mov      x23, x0
0x1002edd58: mov      x22, #0
0x1002edd5c: b        #0x1002eddd4
0x1002edd60: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edd64: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edd68: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edd6c: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002edd70: add      x0, x0, #0x617  ; c@"evaluateUCRTTrustWithCerts"
0x1002edd74: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002edd78: add      x5, x5, #0x168  ; cf@"Failed to copy certificate."
0x1002edd7c: mov      w1, #0xe3
0x1002edd80: mov      x3, #-1
0x1002edd84: mov      x4, #0
0x1002edd88: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateUCRTTrustWithCerts+0x33c
0x1002edd8c: mov      x29, x29
0x1002edd90: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrustWithCerts+0x344
0x1002edd94: mov      x23, x0
0x1002edd98: b        #0x1002edc20
0x1002edd9c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edda0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edda4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edda8: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002eddac: add      x0, x0, #0x617  ; c@"evaluateUCRTTrustWithCerts"
0x1002eddb0: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eddb4: add      x5, x5, #0x5c8  ; cf@"Failed to copy public key."
0x1002eddb8: mov      w1, #0xf1
0x1002eddbc: mov      x3, #-1
0x1002eddc0: mov      x4, #0
0x1002eddc4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateUCRTTrustWithCerts+0x378
0x1002eddc8: mov      x29, x29
0x1002eddcc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrustWithCerts+0x380
0x1002eddd0: mov      x23, x0
0x1002eddd4: mov      x25, #0
0x1002eddd8: b        #0x1002edc28
0x1002edddc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edde0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edde4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edde8: ldr      x4, [sp, #8]
0x1002eddec: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002eddf0: add      x0, x0, #0x617  ; c@"evaluateUCRTTrustWithCerts"
0x1002eddf4: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eddf8: add      x5, x5, #0x5e8  ; cf@"Failed to copy public key data."
0x1002eddfc: mov      w1, #0xf7
0x1002ede00: mov      x3, #-1
0x1002ede04: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateUCRTTrustWithCerts+0x3b8
0x1002ede08: mov      x29, x29
0x1002ede0c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrustWithCerts+0x3c0
0x1002ede10: mov      x23, x0
0x1002ede14: b        #0x1002edc28
0x1002ede18: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ede1c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ede20: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ede24: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ede28: add      x0, x0, #0x617  ; c@"evaluateUCRTTrustWithCerts"
0x1002ede2c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002ede30: add      x5, x5, #0xb28  ; cf@"Failed to verify UCRT."
0x1002ede34: mov      w1, #0xfe
0x1002ede38: mov      x3, #-1
0x1002ede3c: mov      x4, x23
0x1002ede40: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateUCRTTrustWithCerts+0x3f4
0x1002ede44: mov      x29, x29
0x1002ede48: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateUCRTTrustWithCerts+0x3fc
0x1002ede4c: mov      x26, x0
0x1002ede50: mov      x0, x23
0x1002ede54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateUCRTTrustWithCerts+0x408
0x1002ede58: mov      x23, x26
0x1002ede5c: b        #0x1002edc28
0x1002ede60: pacibsp  
0x1002ede64: sub      sp, sp, #0x60
0x1002ede68: stp      x26, x25, [sp, #0x10]
0x1002ede6c: stp      x24, x23, [sp, #0x20]
0x1002ede70: stp      x22, x21, [sp, #0x30]
0x1002ede74: stp      x20, x19, [sp, #0x40]
0x1002ede78: stp      x29, x30, [sp, #0x50]
0x1002ede7c: add      x29, sp, #0x50
0x1002ede80: mov      x21, x3
0x1002ede84: mov      x22, x2
0x1002ede88: mov      x20, x1
0x1002ede8c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _evaluateBAATrust+0x2c
0x1002ede90: mov      x19, x0
0x1002ede94: mov      x0, x20
0x1002ede98: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _evaluateBAATrust+0x38
0x1002ede9c: mov      x20, x0
0x1002edea0: cbz      x19, #0x1002edf2c
0x1002edea4: mov      x0, x19
0x1002edea8: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _evaluateBAATrust+0x48
0x1002edeac: bl       #0x10034fae0  ; objc_msgSend$bytes  ; _evaluateBAATrust+0x4c
0x1002edeb0: mov      x23, x0
0x1002edeb4: mov      x0, x19
0x1002edeb8: bl       #0x1003511c0  ; objc_msgSend$length  ; _evaluateBAATrust+0x58
0x1002edebc: mov      x24, x0
0x1002edec0: mov      x0, x20
0x1002edec4: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _evaluateBAATrust+0x64
0x1002edec8: bl       #0x10034fae0  ; objc_msgSend$bytes  ; _evaluateBAATrust+0x68
0x1002edecc: mov      x25, x0
0x1002eded0: mov      x0, x20
0x1002eded4: bl       #0x1003511c0  ; objc_msgSend$length  ; _evaluateBAATrust+0x74
0x1002eded8: mov      x3, x0
0x1002ededc: mov      x0, x23
0x1002edee0: mov      x1, x24
0x1002edee4: mov      x2, x25
0x1002edee8: mov      x4, #0
0x1002edeec: mov      x5, #0
0x1002edef0: mov      x6, #0
0x1002edef4: cbz      w22, #0x1002edf74
0x1002edef8: bl       #0x100342e34  ; _CTEvaluateBAASystemTestRoot+0x0  ; _evaluateBAATrust+0x98
0x1002edefc: cbz      w0, #0x1002edf7c
0x1002edf00: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edf04: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edf08: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edf0c: str      x0, [sp]
0x1002edf10: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002edf14: add      x0, x0, #0x67f  ; c@"evaluateBAATrust"
0x1002edf18: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002edf1c: add      x5, x5, #0x108  ; cf@"Failed to evaluate trust: 0x%08x"
0x1002edf20: mov      w1, #0x122
0x1002edf24: mov      x3, #-1
0x1002edf28: b        #0x1002edf50
0x1002edf2c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002edf30: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002edf34: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002edf38: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002edf3c: add      x0, x0, #0x67f  ; c@"evaluateBAATrust"
0x1002edf40: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002edf44: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002edf48: mov      w1, #0x118
0x1002edf4c: mov      x3, #-2
0x1002edf50: mov      x4, #0
0x1002edf54: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _evaluateBAATrust+0xf4
0x1002edf58: mov      x29, x29
0x1002edf5c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateBAATrust+0xfc
0x1002edf60: cbz      x21, #0x1002edf88
0x1002edf64: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _evaluateBAATrust+0x104
0x1002edf68: mov      w22, #0
0x1002edf6c: str      x0, [x21]
0x1002edf70: b        #0x1002edf8c
0x1002edf74: bl       #0x100342f74  ; _CTEvaluateBAAUserTestRoot+0x0  ; _evaluateBAATrust+0x114
0x1002edf78: cbnz     w0, #0x1002edf00
0x1002edf7c: mov      x0, #0
0x1002edf80: mov      w22, #1
0x1002edf84: b        #0x1002edf8c
0x1002edf88: mov      w22, #0
0x1002edf8c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateBAATrust+0x12c
0x1002edf90: mov      x0, x20
0x1002edf94: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateBAATrust+0x134
0x1002edf98: mov      x0, x19
0x1002edf9c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateBAATrust+0x13c
0x1002edfa0: mov      x0, x22
0x1002edfa4: ldp      x29, x30, [sp, #0x50]
0x1002edfa8: ldp      x20, x19, [sp, #0x40]
0x1002edfac: ldp      x22, x21, [sp, #0x30]
0x1002edfb0: ldp      x24, x23, [sp, #0x20]
0x1002edfb4: ldp      x26, x25, [sp, #0x10]
0x1002edfb8: add      sp, sp, #0x60
0x1002edfbc: retab    
0x1002edfc0: pacibsp  
0x1002edfc4: sub      sp, sp, #0x60
0x1002edfc8: stp      x26, x25, [sp, #0x10]
0x1002edfcc: stp      x24, x23, [sp, #0x20]
0x1002edfd0: stp      x22, x21, [sp, #0x30]
0x1002edfd4: stp      x20, x19, [sp, #0x40]
0x1002edfd8: stp      x29, x30, [sp, #0x50]
0x1002edfdc: add      x29, sp, #0x50
0x1002edfe0: mov      x20, x6
0x1002edfe4: mov      x21, x4
0x1002edfe8: mov      x23, x3
0x1002edfec: mov      x24, x2
0x1002edff0: mov      x22, x1
0x1002edff4: mov      x25, x0
0x1002edff8: mov      x0, x5
0x1002edffc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _evaluateBAATrustWithCerts+0x3c
0x1002ee000: mov      x19, x0
0x1002ee004: str      xzr, [sp, #8]
0x1002ee008: cbz      x25, #0x1002ee020
0x1002ee00c: cbz      x22, #0x1002ee020
0x1002ee010: cbz      x24, #0x1002ee020
0x1002ee014: cbz      x19, #0x1002ee048
0x1002ee018: cbnz     w21, #0x1002ee064
0x1002ee01c: b        #0x1002ee08c
0x1002ee020: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ee024: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ee028: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ee02c: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ee030: add      x0, x0, #0x690  ; c@"evaluateBAATrustWithCerts"
0x1002ee034: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002ee038: add      x5, x5, #0xea8  ; cf@"Invalid input(s)."
0x1002ee03c: mov      w1, #0x13d
0x1002ee040: mov      x3, #-2
0x1002ee044: b        #0x1002ee180
0x1002ee048: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ee04c: ldr      x0, [x8, #0x130]  ; -> __mh_execute_header+0x18d
0x1002ee050: bl       #0x100350320  ; objc_msgSend$date  ; _evaluateBAATrustWithCerts+0x90
0x1002ee054: mov      x29, x29
0x1002ee058: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _evaluateBAATrustWithCerts+0x98
0x1002ee05c: mov      x19, x0
0x1002ee060: cbz      w21, #0x1002ee08c
0x1002ee064: mov      x0, x19
0x1002ee068: bl       #0x100352520  ; objc_msgSend$timeIntervalSinceReferenceDate  ; _evaluateBAATrustWithCerts+0xa8
0x1002ee06c: mov      x0, x25
0x1002ee070: bl       #0x10034e4cc  ; __merge_dict_cb.cold.1+0x30c  ; _evaluateBAATrustWithCerts+0xb0
0x1002ee074: cbz      w0, #0x1002ee15c
0x1002ee078: mov      x0, x19
0x1002ee07c: bl       #0x100352520  ; objc_msgSend$timeIntervalSinceReferenceDate  ; _evaluateBAATrustWithCerts+0xbc
0x1002ee080: mov      x0, x22
0x1002ee084: bl       #0x10034e4cc  ; __merge_dict_cb.cold.1+0x30c  ; _evaluateBAATrustWithCerts+0xc4
0x1002ee088: tbz      w0, #0, #0x1002ee15c
0x1002ee08c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ee090: ldr      x0, [x8, #0x158]  ; -> __mh_execute_header+0x192
0x1002ee094: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _evaluateBAATrustWithCerts+0xd4
0x1002ee098: mov      x21, x0
0x1002ee09c: cbz      x0, #0x1002ee19c
0x1002ee0a0: mov      x0, x25
0x1002ee0a4: bl       #0x10034e45c  ; __merge_dict_cb.cold.1+0x29c  ; _evaluateBAATrustWithCerts+0xe4
0x1002ee0a8: cbz      x0, #0x1002ee1c0
0x1002ee0ac: mov      x26, x0
0x1002ee0b0: mov      x0, x21
0x1002ee0b4: mov      x2, x26
0x1002ee0b8: bl       #0x10034f920  ; objc_msgSend$appendData:  ; _evaluateBAATrustWithCerts+0xf8
0x1002ee0bc: mov      x0, x22
0x1002ee0c0: bl       #0x10034e45c  ; __merge_dict_cb.cold.1+0x29c  ; _evaluateBAATrustWithCerts+0x100
0x1002ee0c4: mov      x25, x0
0x1002ee0c8: mov      x0, x26
0x1002ee0cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateBAATrustWithCerts+0x10c
0x1002ee0d0: cbz      x25, #0x1002ee280
0x1002ee0d4: mov      x0, x21
0x1002ee0d8: mov      x2, x25
0x1002ee0dc: bl       #0x10034f920  ; objc_msgSend$appendData:  ; _evaluateBAATrustWithCerts+0x11c
0x1002ee0e0: mov      x0, x24
0x1002ee0e4: bl       #0x10034e45c  ; __merge_dict_cb.cold.1+0x29c  ; _evaluateBAATrustWithCerts+0x124
0x1002ee0e8: mov      x22, x0
0x1002ee0ec: mov      x0, x25
0x1002ee0f0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _evaluateBAATrustWithCerts+0x130
0x1002ee0f4: cbz      x22, #0x1002ee2c0
0x1002ee0f8: mov      x0, x21
0x1002ee0fc: mov      x2, x22
0x1002ee100: bl       #0x10034f920  ; objc_msgSend$appendData:  ; _evaluateBAATrustWithCerts+0x140
0x1002ee104: mov      x0, x24
0x1002ee108: bl       #0x10034e48c  ; __merge_dict_cb.cold.1+0x2cc  ; _evaluateBAATrustWithCerts+0x148
0x1002ee10c: mov      x24, x0
0x1002ee110: cbz      x0, #0x1002ee2fc
0x1002ee114: add      x1, sp, #8
0x1002ee118: mov      x0, x24
0x1002ee11c: bl       #0x10034e58c  ; __merge_dict_cb.cold.1+0x3cc  ; _evaluateBAATrustWithCerts+0x15c
0x1002ee120: mov      x25, x0
0x1002ee124: cbz      x0, #0x1002ee33c
0x1002ee128: str      xzr, [sp]
0x1002ee12c: mov      x3, sp
0x1002ee130: mov      x0, x21
0x1002ee134: mov      x1, x25
0x1002ee138: mov      x2, x23
0x1002ee13c: bl       #0x1002ede60  ; _evaluateBAATrust+0x0  ; _evaluateBAATrustWithCerts+0x17c