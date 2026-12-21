0x1002e92e4: pacibsp  
0x1002e92e8: sub      sp, sp, #0x60
0x1002e92ec: stp      x24, x23, [sp, #0x20]
0x1002e92f0: stp      x22, x21, [sp, #0x30]
0x1002e92f4: stp      x20, x19, [sp, #0x40]
0x1002e92f8: stp      x29, x30, [sp, #0x50]
0x1002e92fc: add      x29, sp, #0x50
0x1002e9300: mov      x20, x1
0x1002e9304: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_extract_public_with_intermediate+0x20
0x1002e9308: mov      x19, x0
0x1002e930c: str      xzr, [sp, #0x18]
0x1002e9310: str      wzr, [sp, #0x14]
0x1002e9314: cbz      x0, #0x1002e935c
0x1002e9318: bl       #0x10034e68c  ; __merge_dict_cb.cold.1+0x4cc  ; _lockcrypto_extract_public_with_intermediate+0x34
0x1002e931c: mov      x21, x0
0x1002e9320: cbz      x0, #0x1002e93a0
0x1002e9324: add      x2, sp, #0x18
0x1002e9328: mov      x0, x19
0x1002e932c: mov      x1, x21
0x1002e9330: bl       #0x10034e6ec  ; __merge_dict_cb.cold.1+0x52c  ; _lockcrypto_extract_public_with_intermediate+0x4c
0x1002e9334: cbz      w0, #0x1002e93f0
0x1002e9338: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e933c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e9340: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e9344: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e9348: add      x0, x0, #0xa52  ; c@"lockcrypto_extract_public_with_intermediate"
0x1002e934c: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e9350: add      x5, x5, #0x628  ; cf@"Failed to create trust."
0x1002e9354: mov      w1, #0x445
0x1002e9358: b        #0x1002e93c0
0x1002e935c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e9360: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e9364: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e9368: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e936c: add      x0, x0, #0xa52  ; c@"lockcrypto_extract_public_with_intermediate"
0x1002e9370: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002e9374: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002e9378: mov      w1, #0x43a
0x1002e937c: mov      x3, #-2
0x1002e9380: mov      x4, #0
0x1002e9384: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_extract_public_with_intermediate+0xa0
0x1002e9388: mov      x29, x29
0x1002e938c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_extract_public_with_intermediate+0xa8
0x1002e9390: mov      x22, x0
0x1002e9394: mov      x21, #0
0x1002e9398: cbnz     x20, #0x1002e93dc
0x1002e939c: b        #0x1002e945c
0x1002e93a0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e93a4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e93a8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e93ac: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e93b0: add      x0, x0, #0xa52  ; c@"lockcrypto_extract_public_with_intermediate"
0x1002e93b4: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e93b8: add      x5, x5, #0x608  ; cf@"Failed to create policy."
0x1002e93bc: mov      w1, #0x440
0x1002e93c0: mov      x3, #-1
0x1002e93c4: mov      x4, #0
0x1002e93c8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_extract_public_with_intermediate+0xe4
0x1002e93cc: mov      x29, x29
0x1002e93d0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_extract_public_with_intermediate+0xec
0x1002e93d4: mov      x22, x0
0x1002e93d8: cbz      x20, #0x1002e945c
0x1002e93dc: mov      x0, x22
0x1002e93e0: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_extract_public_with_intermediate+0xfc
0x1002e93e4: mov      x23, #0
0x1002e93e8: str      x22, [x20]
0x1002e93ec: b        #0x1002e9460
0x1002e93f0: ldr      x0, [sp, #0x18]
0x1002e93f4: add      x1, sp, #0x14
0x1002e93f8: bl       #0x10034e6fc  ; __merge_dict_cb.cold.1+0x53c  ; _lockcrypto_extract_public_with_intermediate+0x114
0x1002e93fc: ldr      w24, [sp, #0x14]
0x1002e9400: cbz      w0, #0x1002e94a8
0x1002e9404: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e9408: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e940c: ldr      x22, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e9410: ldr      x0, [sp, #0x18]
0x1002e9414: bl       #0x10034e6cc  ; __merge_dict_cb.cold.1+0x50c  ; _lockcrypto_extract_public_with_intermediate+0x130
0x1002e9418: mov      x23, x0
0x1002e941c: stp      x24, x0, [sp]
0x1002e9420: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e9424: add      x0, x0, #0xa52  ; c@"lockcrypto_extract_public_with_intermediate"
0x1002e9428: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e942c: add      x5, x5, #0x648  ; cf@"Failed to evaluate trust: %d (%@)"
0x1002e9430: mov      w1, #0x44d
0x1002e9434: mov      x2, x22
0x1002e9438: mov      x3, #-1
0x1002e943c: mov      x4, #0
0x1002e9440: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_extract_public_with_intermediate+0x15c
0x1002e9444: mov      x29, x29
0x1002e9448: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_extract_public_with_intermediate+0x164
0x1002e944c: mov      x22, x0
0x1002e9450: mov      x0, x23
0x1002e9454: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_extract_public_with_intermediate+0x170
0x1002e9458: cbnz     x20, #0x1002e93dc
0x1002e945c: mov      x23, #0
0x1002e9460: ldr      x0, [sp, #0x18]
0x1002e9464: cbz      x0, #0x1002e946c
0x1002e9468: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _lockcrypto_extract_public_with_intermediate+0x184
0x1002e946c: str      xzr, [sp, #0x18]
0x1002e9470: cbz      x21, #0x1002e947c
0x1002e9474: mov      x0, x21
0x1002e9478: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _lockcrypto_extract_public_with_intermediate+0x194
0x1002e947c: mov      x0, x22
0x1002e9480: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_extract_public_with_intermediate+0x19c
0x1002e9484: mov      x0, x19
0x1002e9488: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_extract_public_with_intermediate+0x1a4
0x1002e948c: mov      x0, x23
0x1002e9490: ldp      x29, x30, [sp, #0x50]
0x1002e9494: ldp      x20, x19, [sp, #0x40]
0x1002e9498: ldp      x22, x21, [sp, #0x30]
0x1002e949c: ldp      x24, x23, [sp, #0x20]
0x1002e94a0: add      sp, sp, #0x60
0x1002e94a4: retab    
0x1002e94a8: cmp      w24, #1
0x1002e94ac: b.eq     #0x1002e94b8
0x1002e94b0: cmp      w24, #4
0x1002e94b4: b.ne     #0x1002e9404
0x1002e94b8: ldr      x0, [sp, #0x18]
0x1002e94bc: bl       #0x10034e6dc  ; __merge_dict_cb.cold.1+0x51c  ; _lockcrypto_extract_public_with_intermediate+0x1d8
0x1002e94c0: cbz      x0, #0x1002e94d0
0x1002e94c4: mov      x23, x0
0x1002e94c8: mov      x22, #0
0x1002e94cc: b        #0x1002e9460
0x1002e94d0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e94d4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e94d8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e94dc: adrp     x0, #0x1003b6000  ; page 0x1003b6000