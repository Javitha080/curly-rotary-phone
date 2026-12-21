0x10032e5fc: pacibsp  
0x10032e600: sub      sp, sp, #0x90
0x10032e604: stp      x24, x23, [sp, #0x50]
0x10032e608: stp      x22, x21, [sp, #0x60]
0x10032e60c: stp      x20, x19, [sp, #0x70]
0x10032e610: stp      x29, x30, [sp, #0x80]
0x10032e614: add      x29, sp, #0x80
0x10032e618: mov      x20, x0
0x10032e61c: mov      x0, x2
0x10032e620: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x24
0x10032e624: mov      x19, x0
0x10032e628: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x2c
0x10032e62c: mov      x29, x29
0x10032e630: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x34
0x10032e634: mov      x21, x0
0x10032e638: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x3c
0x10032e63c: mov      x22, x0
0x10032e640: mov      x0, x21
0x10032e644: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x48
0x10032e648: cbz      w22, #0x10032e744
0x10032e64c: mov      x21, #-0x1111111111111112
0x10032e650: movk     x21, #0xb2b2, lsl #16
0x10032e654: movk     x21, #0xb0b5, lsl #32
0x10032e658: cmp      x19, x21
0x10032e65c: b.eq     #0x10032e684
0x10032e660: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x64
0x10032e664: mov      x29, x29
0x10032e668: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x6c
0x10032e66c: mov      x22, x0
0x10032e670: mov      x1, x19
0x10032e674: bl       #0x10034f12c  ; __merge_dict_cb.cold.1+0xf6c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x78
0x10032e678: mov      x21, x0
0x10032e67c: mov      x0, x22
0x10032e680: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x84
0x10032e684: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x88
0x10032e688: mov      x29, x29
0x10032e68c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x90
0x10032e690: mov      x22, x0
0x10032e694: sub      x8, x21, #1
0x10032e698: cmn      x8, #3
0x10032e69c: b.hi     #0x10032e6e0
0x10032e6a0: mov      x0, x22
0x10032e6a4: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0xa8
0x10032e6a8: cbz      w0, #0x10032e6e0
0x10032e6ac: strh     wzr, [sp, #0x40]
0x10032e6b0: adrp     x0, #0x100000000  ; page 0x100000000
0x10032e6b4: add      x0, x0, #0  ; __mh_execute_header+0x0
0x10032e6b8: adrp     x4, #0x1003c8000  ; page 0x1003c8000
0x10032e6bc: add      x4, x4, #0x2b0  ; c@"UnbrickDeviceXPC"
0x10032e6c0: adrp     x5, #0x1003c7000  ; page 0x1003c7000
0x10032e6c4: add      x5, x5, #0x6b6  ; 0x1003c76b6
0x10032e6c8: add      x6, sp, #0x40
0x10032e6cc: mov      x1, x22
0x10032e6d0: mov      w2, #1
0x10032e6d4: mov      x3, x21
0x10032e6d8: mov      w7, #2
0x10032e6dc: bl       #0x10034e87c  ; __merge_dict_cb.cold.1+0x6bc  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0xe0
0x10032e6e0: mov      x0, x22
0x10032e6e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0xe8
0x10032e6e8: add      x8, sp, #0x10
0x10032e6ec: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10032e6f0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10032e6f4: mov      x17, x8
0x10032e6f8: movk     x17, #0x6ae1, lsl #48
0x10032e6fc: pacda    x16, x17
0x10032e700: str      x16, [sp, #0x10]
0x10032e704: adrp     x9, #0x100353000  ; page 0x100353000
0x10032e708: ldr      d0, [x9, #0x8a0]
0x10032e70c: str      d0, [sp, #0x18]
0x10032e710: add      x8, x8, #0x10
0x10032e714: adrp     x9, #0x1003d2000  ; page 0x1003d2000
0x10032e718: add      x9, x9, #0x278  ; ___block_descriptor_48_e8_32bs_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x10032e71c: adrp     x16, #0x10032e000  ; page 0x10032e000
0x10032e720: add      x16, x16, #0x940  ; ___59-[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]_block_invoke+0x0
0x10032e724: pacia    x16, x8
0x10032e728: stp      x16, x9, [sp, #0x20]
0x10032e72c: stp      x19, x21, [sp, #0x30]
0x10032e730: add      x0, sp, #0x10
0x10032e734: bl       #0x10034f05c  ; __merge_dict_cb.cold.1+0xe9c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x138
0x10032e738: mov      x19, x0
0x10032e73c: ldr      x0, [sp, #0x30]
0x10032e740: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x144
0x10032e744: mov      x0, x20
0x10032e748: bl       #0x10034fb00  ; objc_msgSend$callingProcessName  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x14c
0x10032e74c: mov      x29, x29
0x10032e750: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x154
0x10032e754: mov      x21, x0
0x10032e758: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032e75c: add      x0, x0, #0xd99  ; c@"-[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]"
0x10032e760: str      x21, [sp]
0x10032e764: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x10032e768: add      x2, x2, #0x8c8  ; cf@"Unbrick requested by %@"
0x10032e76c: mov      w1, #1
0x10032e770: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x174
0x10032e774: mov      x0, x21
0x10032e778: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x17c
0x10032e77c: mov      x0, x20
0x10032e780: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x184
0x10032e784: mov      x29, x29
0x10032e788: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x18c
0x10032e78c: mov      x21, x0
0x10032e790: bl       #0x100002290  ; _dataMigrationCompleted+0x0  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x194
0x10032e794: mov      x22, x0
0x10032e798: mov      x0, x21
0x10032e79c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x1a0
0x10032e7a0: tbz      w22, #0, #0x10032e8ac
0x10032e7a4: mov      x0, x20
0x10032e7a8: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x1ac
0x10032e7ac: mov      x29, x29
0x10032e7b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x1b4
0x10032e7b4: mov      x22, x0
0x10032e7b8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032e7bc: add      x8, x8, #0x668  ; c@"hD?"
0x10032e7c0: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x10032e7c4: mov      x1, #0
0x10032e7c8: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x1cc
0x10032e7cc: mov      x29, x29
0x10032e7d0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x1d4
0x10032e7d4: mov      x23, x0
0x10032e7d8: bl       #0x100002480  ; _isNSString+0x0  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x1dc
0x10032e7dc: mov      x29, x29
0x10032e7e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x1e4
0x10032e7e4: mov      x21, x0
0x10032e7e8: mov      x0, x23
0x10032e7ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x1f0
0x10032e7f0: mov      x0, x22
0x10032e7f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x1f8
0x10032e7f8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032e7fc: add      x8, x8, #0x340  ; c@"H8?"
0x10032e800: ldr      x22, [x8]  ; -> cf@"Unactivated"
0x10032e804: cbnz     x21, #0x10032e814
0x10032e808: mov      x0, x22
0x10032e80c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x210
0x10032e810: mov      x21, x0
0x10032e814: mov      x0, x21
0x10032e818: mov      x2, x22
0x10032e81c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x220
0x10032e820: cbz      w0, #0x10032e934
0x10032e824: mov      x0, x20
0x10032e828: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x22c
0x10032e82c: mov      x29, x29
0x10032e830: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon unbrickDeviceWithCompletionBlock:]+0x234
0x10032e834: mov      x22, x0
0x10032e838: str      xzr, [sp, #8]
0x10032e83c: add      x1, sp, #8