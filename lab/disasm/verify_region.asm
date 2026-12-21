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
0x1002fd2a0: bl       #0x100323940  ; _is_virtual_machine+0x0  ; _handle_activate+0x470
0x1002fd2a4: cbz      w0, #0x1002fd458
0x1002fd2a8: adrp     x2, #0x1003fb000  ; page 0x1003fb000
0x1002fd2ac: ldr      x2, [x2, #0x190]  ; -> __mh_execute_header+0x199
0x1002fd2b0: mov      x0, x27
0x1002fd2b4: mov      x3, x21
0x1002fd2b8: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_activate+0x488
0x1002fd2bc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fd2c0: ldr      x0, [x8, #0x240]  ; -> __mh_execute_header+0x1af
0x1002fd2c4: mov      x2, x20
0x1002fd2c8: bl       #0x1003513e0  ; objc_msgSend$numberWithBool:  ; _handle_activate+0x498
0x1002fd2cc: mov      x29, x29
0x1002fd2d0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x4a0
0x1002fd2d4: mov      x20, x0
0x1002fd2d8: mov      x0, x27
0x1002fd2dc: mov      x2, x20
0x1002fd2e0: mov      x3, x23
0x1002fd2e4: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_activate+0x4b4
0x1002fd2e8: mov      x0, x20
0x1002fd2ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x4bc
0x1002fd2f0: stur     x25, [x29, #-0xa0]
0x1002fd2f4: sub      x3, x29, #0xa0
0x1002fd2f8: ldr      x0, [sp, #0x60]
0x1002fd2fc: ldr      x1, [sp, #0xb8]
0x1002fd300: mov      x2, x27
0x1002fd304: bl       #0x100325068  ; _verify_activation_record+0x0  ; _handle_activate+0x4d4
0x1002fd308: mov      x21, x0
0x1002fd30c: ldur     x0, [x29, #-0xa0]
0x1002fd310: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x4e0
0x1002fd314: mov      x20, x0
0x1002fd318: mov      x0, x25
0x1002fd31c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x4ec
0x1002fd320: cmp      x21, #1
0x1002fd324: b.ne     #0x1002fe2c4
0x1002fd328: mov      x0, x20
0x1002fd32c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x4fc
0x1002fd330: mov      x21, #0
0x1002fd334: mov      w27, #0
0x1002fd338: ldr      x24, [sp, #0xb8]
0x1002fd33c: adrp     x25, #0x1003d1000  ; page 0x1003d1000
0x1002fd340: add      x25, x25, #0x668  ; c@"hD?"
0x1002fd344: b        #0x1002fd4a0
0x1002fd348: mov      x0, x22
0x1002fd34c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x51c
0x1002fd350: ldr      x23, [x26]
0x1002fd354: b        #0x1002fd364
0x1002fd358: ldr      x24, [sp, #0xb8]
0x1002fd35c: adrp     x25, #0x1003d1000  ; page 0x1003d1000
0x1002fd360: add      x25, x25, #0x668  ; c@"hD?"
0x1002fd364: adrp     x2, #0x1003fb000  ; page 0x1003fb000
0x1002fd368: ldr      x2, [x2, #0x190]  ; -> __mh_execute_header+0x199
0x1002fd36c: ldr      x22, [sp, #0xb0]
0x1002fd370: mov      x0, x22
0x1002fd374: mov      x3, x21
0x1002fd378: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_activate+0x548
0x1002fd37c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fd380: ldr      x0, [x8, #0x240]  ; -> __mh_execute_header+0x1af
0x1002fd384: mov      x2, x20
0x1002fd388: bl       #0x1003513e0  ; objc_msgSend$numberWithBool:  ; _handle_activate+0x558
0x1002fd38c: mov      x29, x29
0x1002fd390: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x560
0x1002fd394: mov      x20, x0
0x1002fd398: mov      x0, x22
0x1002fd39c: mov      x2, x20
0x1002fd3a0: mov      x3, x23
0x1002fd3a4: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_activate+0x574
0x1002fd3a8: mov      x0, x20
0x1002fd3ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x57c
0x1002fd3b0: ldr      x3, [x28]
0x1002fd3b4: adrp     x20, #0x1003fb000  ; page 0x1003fb000
0x1002fd3b8: ldr      x20, [x20, #0x198]  ; -> __mh_execute_header+0x19a
0x1002fd3bc: mov      x0, x22
0x1002fd3c0: mov      x2, x20
0x1002fd3c4: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_activate+0x594
0x1002fd3c8: ldr      x3, [x19]
0x1002fd3cc: mov      x0, x22
0x1002fd3d0: mov      x2, x20
0x1002fd3d4: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_activate+0x5a4
0x1002fd3d8: stur     xzr, [x29, #-0xa8]
0x1002fd3dc: sub      x3, x29, #0xa8
0x1002fd3e0: ldr      x0, [sp, #0x60]
0x1002fd3e4: mov      x1, x24
0x1002fd3e8: mov      x2, x22
0x1002fd3ec: bl       #0x100325068  ; _verify_activation_record+0x0  ; _handle_activate+0x5bc
0x1002fd3f0: mov      x20, x0
0x1002fd3f4: ldur     x0, [x29, #-0xa8]
0x1002fd3f8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x5c8
0x1002fd3fc: mov      x21, x0
0x1002fd400: sub      x8, x20, #1
0x1002fd404: cmp      x8, #2
0x1002fd408: b.hs     #0x1002fd418
0x1002fd40c: cmp      x20, #2
0x1002fd410: cset     w27, eq
0x1002fd414: b        #0x1002fd4a0
0x1002fd418: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fd41c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fd420: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fd424: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fd428: add      x0, x0, #0xdb2  ; c@"handle_activate"
0x1002fd42c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fd430: add      x5, x5, #0x288  ; cf@"Failed to validate activation record with production certificates."
0x1002fd434: mov      w1, #0x1001
0x1002fd438: mov      x3, #-1
0x1002fd43c: mov      x4, x21
0x1002fd440: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0x610
0x1002fd444: mov      x29, x29
0x1002fd448: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x618
0x1002fd44c: mov      x22, x0
0x1002fd450: mov      x0, x21
0x1002fd454: b        #0x1002fd780
0x1002fd458: mov      x22, x25
0x1002fd45c: mov      x21, #0