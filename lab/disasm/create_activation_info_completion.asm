0x10032c7d0: pacibsp  
0x10032c7d4: sub      sp, sp, #0xc0
0x10032c7d8: stp      x24, x23, [sp, #0x80]
0x10032c7dc: stp      x22, x21, [sp, #0x90]
0x10032c7e0: stp      x20, x19, [sp, #0xa0]
0x10032c7e4: stp      x29, x30, [sp, #0xb0]
0x10032c7e8: add      x29, sp, #0xb0
0x10032c7ec: mov      x20, x0
0x10032c7f0: mov      x0, x2
0x10032c7f4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x24
0x10032c7f8: mov      x21, x0
0x10032c7fc: mov      x0, x20
0x10032c800: bl       #0x10034fb00  ; objc_msgSend$callingProcessName  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x30
0x10032c804: mov      x29, x29
0x10032c808: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x38
0x10032c80c: mov      x19, x0
0x10032c810: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x40
0x10032c814: mov      x29, x29
0x10032c818: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x48
0x10032c81c: mov      x22, x0
0x10032c820: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x50
0x10032c824: mov      x23, x0
0x10032c828: mov      x0, x22
0x10032c82c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x5c
0x10032c830: adrp     x24, #0x100353000  ; page 0x100353000
0x10032c834: cbz      w23, #0x10032c92c
0x10032c838: mov      x22, #-0x1111111111111112
0x10032c83c: movk     x22, #0xb2b2, lsl #16
0x10032c840: movk     x22, #0xb0b5, lsl #32
0x10032c844: cmp      x21, x22
0x10032c848: b.eq     #0x10032c870
0x10032c84c: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x7c
0x10032c850: mov      x29, x29
0x10032c854: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x84
0x10032c858: mov      x23, x0
0x10032c85c: mov      x1, x21
0x10032c860: bl       #0x10034f12c  ; __merge_dict_cb.cold.1+0xf6c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x90
0x10032c864: mov      x22, x0
0x10032c868: mov      x0, x23
0x10032c86c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x9c
0x10032c870: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0xa0
0x10032c874: mov      x29, x29
0x10032c878: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0xa8
0x10032c87c: mov      x23, x0
0x10032c880: sub      x8, x22, #1
0x10032c884: cmn      x8, #3
0x10032c888: b.hi     #0x10032c8cc
0x10032c88c: mov      x0, x23
0x10032c890: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0xc0
0x10032c894: cbz      w0, #0x10032c8cc
0x10032c898: sturh    wzr, [x29, #-0x40]
0x10032c89c: adrp     x0, #0x100000000  ; page 0x100000000
0x10032c8a0: add      x0, x0, #0  ; __mh_execute_header+0x0
0x10032c8a4: adrp     x4, #0x1003c8000  ; page 0x1003c8000
0x10032c8a8: add      x4, x4, #0x245  ; c@"CreateActivationInfoLegacyXPC"
0x10032c8ac: adrp     x5, #0x1003c8000  ; page 0x1003c8000
0x10032c8b0: add      x5, x5, #0x1ec  ; c@" enableTelemetry=YES "
0x10032c8b4: sub      x6, x29, #0x40
0x10032c8b8: mov      x1, x23
0x10032c8bc: mov      w2, #1
0x10032c8c0: mov      x3, x22
0x10032c8c4: mov      w7, #2
0x10032c8c8: bl       #0x10034e87c  ; __merge_dict_cb.cold.1+0x6bc  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0xf8
0x10032c8cc: mov      x0, x23
0x10032c8d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x100
0x10032c8d4: add      x8, sp, #0x40
0x10032c8d8: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10032c8dc: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10032c8e0: mov      x17, x8
0x10032c8e4: movk     x17, #0x6ae1, lsl #48
0x10032c8e8: pacda    x16, x17
0x10032c8ec: str      x16, [sp, #0x40]
0x10032c8f0: ldr      d0, [x24, #0x8a0]
0x10032c8f4: str      d0, [sp, #0x48]
0x10032c8f8: add      x8, x8, #0x10
0x10032c8fc: adrp     x9, #0x1003d2000  ; page 0x1003d2000
0x10032c900: add      x9, x9, #0x278  ; ___block_descriptor_48_e8_32bs_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x10032c904: adrp     x16, #0x10032c000  ; page 0x10032c000
0x10032c908: add      x16, x16, #0xa50  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0x0
0x10032c90c: pacia    x16, x8
0x10032c910: stp      x16, x9, [sp, #0x50]
0x10032c914: stp      x21, x22, [sp, #0x60]
0x10032c918: add      x0, sp, #0x40
0x10032c91c: bl       #0x10034f05c  ; __merge_dict_cb.cold.1+0xe9c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x14c
0x10032c920: mov      x21, x0
0x10032c924: ldr      x0, [sp, #0x60]
0x10032c928: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x158
0x10032c92c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032c930: ldr      x0, [x8, #0x260]  ; -> c@"EXT"
0x10032c934: bl       #0x10034f5e0  ; objc_msgSend$UUID  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x164
0x10032c938: mov      x29, x29
0x10032c93c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x16c
0x10032c940: mov      x22, x0
0x10032c944: bl       #0x10034f600  ; objc_msgSend$UUIDString  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x174
0x10032c948: mov      x29, x29
0x10032c94c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x17c
0x10032c950: mov      x23, x0
0x10032c954: mov      x0, x22
0x10032c958: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x188
0x10032c95c: mov      x0, x20
0x10032c960: mov      x2, x23
0x10032c964: bl       #0x100351aa0  ; objc_msgSend$setActivationNonce:  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x194
0x10032c968: mov      x0, x20
0x10032c96c: mov      x2, x19
0x10032c970: bl       #0x100351ac0  ; objc_msgSend$setActivationSessionClientName:  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x1a0
0x10032c974: mov      x0, x20
0x10032c978: bl       #0x100350100  ; objc_msgSend$creationQueue  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x1a8
0x10032c97c: mov      x29, x29
0x10032c980: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x1b0
0x10032c984: mov      x22, x0
0x10032c988: mov      x8, sp
0x10032c98c: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10032c990: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10032c994: mov      x17, x8
0x10032c998: movk     x17, #0x6ae1, lsl #48
0x10032c99c: pacda    x16, x17
0x10032c9a0: str      x16, [sp]
0x10032c9a4: ldr      d0, [x24, #0x8a0]
0x10032c9a8: str      d0, [sp, #8]
0x10032c9ac: add      x8, x8, #0x10
0x10032c9b0: adrp     x16, #0x10032c000  ; page 0x10032c000
0x10032c9b4: add      x16, x16, #0xb30  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x0
0x10032c9b8: pacia    x16, x8
0x10032c9bc: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x10032c9c0: add      x8, x8, #0x580  ; ___block_descriptor_64_e8_32s40s48s56bs_e5_v8?0l+0x0
0x10032c9c4: stp      x16, x8, [sp, #0x10]
0x10032c9c8: stp      x19, x20, [sp, #0x20]
0x10032c9cc: stp      x23, x21, [sp, #0x30]
0x10032c9d0: mov      x0, x21
0x10032c9d4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x204
0x10032c9d8: mov      x20, x0
0x10032c9dc: mov      x0, x23
0x10032c9e0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x210
0x10032c9e4: mov      x21, x0
0x10032c9e8: mov      x0, x19
0x10032c9ec: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x21c
0x10032c9f0: mov      x19, x0
0x10032c9f4: mov      x1, sp
0x10032c9f8: mov      x0, x22
0x10032c9fc: bl       #0x10034ec8c  ; __merge_dict_cb.cold.1+0xacc  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x22c
0x10032ca00: mov      x0, x22
0x10032ca04: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x234
0x10032ca08: ldr      x0, [sp, #0x38]
0x10032ca0c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x23c
0x10032ca10: ldr      x0, [sp, #0x30]
0x10032ca14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x244
0x10032ca18: ldr      x0, [sp, #0x20]
0x10032ca1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x24c
0x10032ca20: mov      x0, x20
0x10032ca24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x254
0x10032ca28: mov      x0, x21
0x10032ca2c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x25c
0x10032ca30: mov      x0, x19
0x10032ca34: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon createActivationInfoWithCompletionBlock:]+0x264
0x10032ca38: ldp      x29, x30, [sp, #0xb0]
0x10032ca3c: ldp      x20, x19, [sp, #0xa0]
0x10032ca40: ldp      x22, x21, [sp, #0x90]
0x10032ca44: ldp      x24, x23, [sp, #0x80]
0x10032ca48: add      sp, sp, #0xc0
0x10032ca4c: retab    
0x10032ca50: pacibsp  
0x10032ca54: sub      sp, sp, #0x40
0x10032ca58: stp      x22, x21, [sp, #0x10]
0x10032ca5c: stp      x20, x19, [sp, #0x20]
0x10032ca60: stp      x29, x30, [sp, #0x30]
0x10032ca64: add      x29, sp, #0x30
0x10032ca68: mov      x20, x2
0x10032ca6c: mov      x22, x0
0x10032ca70: mov      x0, x1
0x10032ca74: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0x24
0x10032ca78: mov      x19, x0
0x10032ca7c: mov      x0, x20
0x10032ca80: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0x30
0x10032ca84: mov      x20, x0
0x10032ca88: ldr      x0, [x22, #0x20]
0x10032ca8c: cbz      x0, #0x10032caa4
0x10032ca90: mov      x8, x0
0x10032ca94: ldr      x9, [x8, #0x10]!
0x10032ca98: mov      x1, x19
0x10032ca9c: mov      x2, x20
0x10032caa0: blraa    x9, x8
0x10032caa4: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0x54
0x10032caa8: mov      x29, x29
0x10032caac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0x5c
0x10032cab0: mov      x21, x0
0x10032cab4: ldr      x22, [x22, #0x28]
0x10032cab8: sub      x8, x22, #1
0x10032cabc: cmn      x8, #3
0x10032cac0: b.hi     #0x10032cb04
0x10032cac4: mov      x0, x21
0x10032cac8: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0x78
0x10032cacc: cbz      w0, #0x10032cb04
0x10032cad0: strh     wzr, [sp]
0x10032cad4: adrp     x0, #0x100000000  ; page 0x100000000
0x10032cad8: add      x0, x0, #0  ; __mh_execute_header+0x0
0x10032cadc: adrp     x4, #0x1003c8000  ; page 0x1003c8000
0x10032cae0: add      x4, x4, #0x245  ; c@"CreateActivationInfoLegacyXPC"
0x10032cae4: adrp     x5, #0x1003c8000  ; page 0x1003c8000
0x10032cae8: add      x5, x5, #0x1ec  ; c@" enableTelemetry=YES "
0x10032caec: mov      x6, sp
0x10032caf0: mov      x1, x21
0x10032caf4: mov      w2, #2
0x10032caf8: mov      x3, x22
0x10032cafc: mov      w7, #2
0x10032cb00: bl       #0x10034e87c  ; __merge_dict_cb.cold.1+0x6bc  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0xb0
0x10032cb04: mov      x0, x21
0x10032cb08: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0xb8
0x10032cb0c: mov      x0, x20
0x10032cb10: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0xc0
0x10032cb14: mov      x0, x19
0x10032cb18: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke+0xc8
0x10032cb1c: ldp      x29, x30, [sp, #0x30]
0x10032cb20: ldp      x20, x19, [sp, #0x20]
0x10032cb24: ldp      x22, x21, [sp, #0x10]
0x10032cb28: add      sp, sp, #0x40
0x10032cb2c: retab    
0x10032cb30: pacibsp  
0x10032cb34: sub      sp, sp, #0x70
0x10032cb38: stp      x24, x23, [sp, #0x30]
0x10032cb3c: stp      x22, x21, [sp, #0x40]
0x10032cb40: stp      x20, x19, [sp, #0x50]
0x10032cb44: stp      x29, x30, [sp, #0x60]
0x10032cb48: add      x29, sp, #0x60
0x10032cb4c: mov      x19, x0
0x10032cb50: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032cb54: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032cb58: ldr      x8, [x8]
0x10032cb5c: str      x8, [sp, #0x28]
0x10032cb60: ldr      x8, [x0, #0x20]
0x10032cb64: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032cb68: add      x0, x0, #0x993  ; c@"-[MobileActivationDaemon createActivationInfoWithCompletionB"
0x10032cb6c: str      x8, [sp]
0x10032cb70: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x10032cb74: add      x2, x2, #0x728  ; cf@"Activation info creation requested by %@"
0x10032cb78: mov      w1, #1
0x10032cb7c: bl       #0x1002d7aec  ; _maLog+0x0  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x4c
0x10032cb80: ldr      x0, [x19, #0x28]
0x10032cb84: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x54
0x10032cb88: mov      x29, x29
0x10032cb8c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x5c
0x10032cb90: mov      x20, x0
0x10032cb94: bl       #0x100002290  ; _dataMigrationCompleted+0x0  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x64
0x10032cb98: mov      x21, x0
0x10032cb9c: mov      x0, x20
0x10032cba0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x70
0x10032cba4: tbz      w21, #0, #0x10032cc68
0x10032cba8: ldr      x8, [x19, #0x30]
0x10032cbac: cbz      x8, #0x10032cc8c
0x10032cbb0: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x10032cbb4: add      x9, x9, #0x9b0  ; c@"HQ?"
0x10032cbb8: ldr      x9, [x9]  ; -> cf@"ActivationRandomness"
0x10032cbbc: stp      x9, x8, [sp, #0x18]
0x10032cbc0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032cbc4: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10032cbc8: add      x2, sp, #0x20
0x10032cbcc: add      x3, sp, #0x18
0x10032cbd0: mov      w4, #1
0x10032cbd4: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0xa4
0x10032cbd8: mov      x29, x29
0x10032cbdc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0xac
0x10032cbe0: mov      x20, x0
0x10032cbe4: ldr      x0, [x19, #0x28]
0x10032cbe8: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0xb8
0x10032cbec: mov      x29, x29
0x10032cbf0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0xc0
0x10032cbf4: mov      x23, x0
0x10032cbf8: str      xzr, [sp, #0x10]
0x10032cbfc: add      x2, sp, #0x10
0x10032cc00: mov      x1, x20
0x10032cc04: bl       #0x1002df33c  ; _create_activation_info_legacy+0x0  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0xd4
0x10032cc08: mov      x29, x29
0x10032cc0c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0xdc
0x10032cc10: mov      x22, x0
0x10032cc14: ldr      x0, [sp, #0x10]
0x10032cc18: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0xe8
0x10032cc1c: mov      x21, x0
0x10032cc20: mov      x0, x23
0x10032cc24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0xf4
0x10032cc28: cbz      x22, #0x10032cd30
0x10032cc2c: mov      x0, x22
0x10032cc30: bl       #0x10033a34c  ; _dictionary_to_xml+0x0  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x100
0x10032cc34: mov      x29, x29
0x10032cc38: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x108
0x10032cc3c: mov      x23, x0
0x10032cc40: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032cc44: add      x0, x0, #0x993  ; c@"-[MobileActivationDaemon createActivationInfoWithCompletionB"
0x10032cc48: str      x23, [sp]
0x10032cc4c: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x10032cc50: add      x2, x2, #0x628  ; 0x1003f7628
0x10032cc54: mov      w1, #0
0x10032cc58: bl       #0x1002d7aec  ; _maLog+0x0  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x128
0x10032cc5c: mov      x0, x23
0x10032cc60: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x130
0x10032cc64: b        #0x10032cccc
0x10032cc68: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032cc6c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032cc70: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032cc74: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032cc78: add      x0, x0, #0x993  ; c@"-[MobileActivationDaemon createActivationInfoWithCompletionB"
0x10032cc7c: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032cc80: add      x5, x5, #0x508  ; cf@"Data Migration not complete."
0x10032cc84: mov      w1, #0x3f8
0x10032cc88: b        #0x10032ccac
0x10032cc8c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032cc90: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032cc94: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032cc98: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032cc9c: add      x0, x0, #0x993  ; c@"-[MobileActivationDaemon createActivationInfoWithCompletionB"
0x10032cca0: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032cca4: add      x5, x5, #0x548  ; cf@"Failed to create activation nonce."
0x10032cca8: mov      w1, #0x3fd
0x10032ccac: mov      x3, #-1
0x10032ccb0: mov      x4, #0
0x10032ccb4: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x184
0x10032ccb8: mov      x29, x29
0x10032ccbc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x18c
0x10032ccc0: mov      x21, x0
0x10032ccc4: mov      x22, #0
0x10032ccc8: mov      x20, #0
0x10032cccc: ldr      x0, [x19, #0x38]
0x10032ccd0: cbz      x0, #0x10032cce8
0x10032ccd4: mov      x8, x0
0x10032ccd8: ldr      x9, [x8, #0x10]!
0x10032ccdc: mov      x1, x22
0x10032cce0: mov      x2, x21
0x10032cce4: blraa    x9, x8
0x10032cce8: mov      x0, x21
0x10032ccec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x1bc
0x10032ccf0: mov      x0, x20
0x10032ccf4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x1c4
0x10032ccf8: mov      x0, x22
0x10032ccfc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x1cc
0x10032cd00: ldr      x8, [sp, #0x28]
0x10032cd04: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x10032cd08: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032cd0c: ldr      x9, [x9]
0x10032cd10: cmp      x9, x8
0x10032cd14: b.ne     #0x10032cdc0
0x10032cd18: ldp      x29, x30, [sp, #0x60]
0x10032cd1c: ldp      x20, x19, [sp, #0x50]
0x10032cd20: ldp      x22, x21, [sp, #0x40]
0x10032cd24: ldp      x24, x23, [sp, #0x30]
0x10032cd28: add      sp, sp, #0x70
0x10032cd2c: retab    
0x10032cd30: ldr      x0, [x19, #0x28]
0x10032cd34: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x204
0x10032cd38: mov      x29, x29
0x10032cd3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___66-[MobileActivationDaemon createActivationInfoWithCompletionBlock:]_block_invoke.280+0x20c