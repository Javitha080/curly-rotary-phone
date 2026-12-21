0x10032f760: ldp      w5, w4, [sp, #0x1c]
0x10032f764: bl       #0x1002d82d0  ; _scheduleXPCActivity+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x54c
0x10032f768: mov      x0, x24
0x10032f76c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x554
0x10032f770: b        #0x10032f878
0x10032f774: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f778: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032f77c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032f780: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032f784: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032f788: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x10032f78c: add      x5, x5, #0x608  ; cf@"Invalid input."
0x10032f790: mov      w1, #0x5d1
0x10032f794: mov      x3, #-2
0x10032f798: b        #0x10032f7c0
0x10032f79c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f7a0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032f7a4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032f7a8: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032f7ac: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032f7b0: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032f7b4: add      x5, x5, #0x508  ; cf@"Data Migration not complete."
0x10032f7b8: mov      w1, #0x5d6
0x10032f7bc: mov      x3, #-1
0x10032f7c0: mov      x4, #0
0x10032f7c4: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x5ac
0x10032f7c8: mov      x29, x29
0x10032f7cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x5b4
0x10032f7d0: mov      x28, x0
0x10032f7d4: mov      x27, #0
0x10032f7d8: mov      x26, #0
0x10032f7dc: mov      x23, #0
0x10032f7e0: b        #0x10032f870
0x10032f7e4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f7e8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032f7ec: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032f7f0: str      x23, [sp]
0x10032f7f4: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032f7f8: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032f7fc: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032f800: add      x5, x5, #0x768  ; cf@"Device is already activated (%@)."
0x10032f804: mov      w1, #0x5e0
0x10032f808: mov      x3, #-1
0x10032f80c: mov      x4, #0
0x10032f810: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x5f8
0x10032f814: mov      x29, x29
0x10032f818: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x600
0x10032f81c: mov      x28, x0
0x10032f820: b        #0x10032f868
0x10032f824: mov      x20, #0
0x10032f828: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f82c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032f830: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032f834: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032f838: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032f83c: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032f840: add      x5, x5, #0x988  ; cf@"Invalid activation signature."
0x10032f844: mov      w1, #0x5e5
0x10032f848: mov      x3, #-1
0x10032f84c: mov      x4, x20
0x10032f850: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x638
0x10032f854: mov      x29, x29
0x10032f858: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x640
0x10032f85c: mov      x28, x0
0x10032f860: mov      x0, x20
0x10032f864: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x64c
0x10032f868: mov      x27, #0
0x10032f86c: mov      x26, #0
0x10032f870: mov      x20, #0
0x10032f874: mov      x25, #0
0x10032f878: cbz      x21, #0x10032f894
0x10032f87c: mov      x8, x21
0x10032f880: ldr      x9, [x8, #0x10]!
0x10032f884: mov      x0, x21
0x10032f888: mov      x1, #0
0x10032f88c: mov      x2, x28
0x10032f890: blraa    x9, x8
0x10032f894: mov      x0, x20
0x10032f898: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x680
0x10032f89c: mov      x0, x22
0x10032f8a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x688
0x10032f8a4: mov      x0, x26
0x10032f8a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x690
0x10032f8ac: mov      x0, x27
0x10032f8b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x698
0x10032f8b4: mov      x0, x23
0x10032f8b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x6a0
0x10032f8bc: mov      x0, x25
0x10032f8c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x6a8
0x10032f8c4: mov      x0, x28
0x10032f8c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x6b0
0x10032f8cc: mov      x0, x21
0x10032f8d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x6b8
0x10032f8d4: ldr      x0, [sp, #0x30]
0x10032f8d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x6c0
0x10032f8dc: mov      x0, x19
0x10032f8e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x6c8
0x10032f8e4: ldur     x8, [x29, #-0x60]
0x10032f8e8: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x10032f8ec: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032f8f0: ldr      x9, [x9]
0x10032f8f4: cmp      x9, x8
0x10032f8f8: b.ne     #0x10032faa4
0x10032f8fc: ldp      x29, x30, [sp, #0x110]
0x10032f900: ldp      x20, x19, [sp, #0x100]
0x10032f904: ldp      x22, x21, [sp, #0xf0]
0x10032f908: ldp      x24, x23, [sp, #0xe0]
0x10032f90c: ldp      x26, x25, [sp, #0xd0]
0x10032f910: ldp      x28, x27, [sp, #0xc0]
0x10032f914: add      sp, sp, #0x120
0x10032f918: retab    
0x10032f91c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f920: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032f924: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032f928: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032f92c: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032f930: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x10032f934: add      x5, x5, #0x1c8  ; cf@"Failed to extract activation record."
0x10032f938: mov      w1, #0x5eb
0x10032f93c: mov      x3, #-2
0x10032f940: mov      x4, x27
0x10032f944: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x72c
0x10032f948: mov      x29, x29
0x10032f94c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x734
0x10032f950: mov      x28, x0
0x10032f954: mov      x0, x27
0x10032f958: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x740
0x10032f95c: mov      x27, #0
0x10032f960: mov      x26, #0
0x10032f964: b        #0x10032fa10
0x10032f968: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f96c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032f970: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032f974: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032f978: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032f97c: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032f980: add      x5, x5, #0x788  ; cf@"Invalid activation nonce."
0x10032f984: mov      w1, #0x5f1
0x10032f988: mov      x3, #-1
0x10032f98c: mov      x4, #0
0x10032f990: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x778
0x10032f994: mov      x29, x29
0x10032f998: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x780
0x10032f99c: mov      x28, x0
0x10032f9a0: mov      x0, x27
0x10032f9a4: b        #0x10032fa08
0x10032f9a8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f9ac: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032f9b0: ldr      x20, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032f9b4: mov      x0, x24
0x10032f9b8: bl       #0x10034f720  ; objc_msgSend$activationSessionClientName  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7a0
0x10032f9bc: mov      x29, x29
0x10032f9c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7a8
0x10032f9c4: mov      x24, x0
0x10032f9c8: stp      x22, x0, [sp]
0x10032f9cc: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032f9d0: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032f9d4: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x10032f9d8: add      x5, x5, #0x7a8  ; cf@"Invalid activation session (actual, expected): (%@, %@)"
0x10032f9dc: mov      w1, #0x5f8
0x10032f9e0: mov      x2, x20
0x10032f9e4: mov      x3, #-1
0x10032f9e8: mov      x4, #0
0x10032f9ec: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7d4
0x10032f9f0: mov      x29, x29
0x10032f9f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7dc
0x10032f9f8: mov      x28, x0
0x10032f9fc: ldr      x0, [sp, #0x28]
0x10032fa00: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7e8
0x10032fa04: mov      x0, x24
0x10032fa08: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7f0
0x10032fa0c: mov      x27, #0
0x10032fa10: mov      x20, #0
0x10032fa14: b        #0x10032f878
0x10032fa18: mov      x0, x24
0x10032fa1c: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x804
0x10032fa20: mov      x29, x29
0x10032fa24: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x80c
0x10032fa28: mov      x24, x0
0x10032fa2c: str      x28, [sp]
0x10032fa30: adrp     x3, #0x1003c0000  ; page 0x1003c0000
0x10032fa34: add      x3, x3, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032fa38: adrp     x6, #0x1003ec000  ; page 0x1003ec000
0x10032fa3c: add      x6, x6, #0x588  ; cf@"%@"
0x10032fa40: mov      w1, #4
0x10032fa44: mov      x2, #-1
0x10032fa48: mov      w4, #0x60a
0x10032fa4c: mov      x5, #0
0x10032fa50: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x838
0x10032fa54: mov      x0, x24
0x10032fa58: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x840
0x10032fa5c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032fa60: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032fa64: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032fa68: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x10032fa6c: add      x5, x5, #0x228  ; cf@"Failed to activate device."
0x10032fa70: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032fa74: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032fa78: mov      w1, #0x60b
0x10032fa7c: mov      x3, #-1
0x10032fa80: mov      x4, x28
0x10032fa84: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x86c
0x10032fa88: mov      x29, x29
0x10032fa8c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x874
0x10032fa90: mov      x24, x0
0x10032fa94: mov      x0, x28
0x10032fa98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x880
0x10032fa9c: mov      x28, x24
0x10032faa0: b        #0x10032f878
0x10032faa4: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x88c