0x1002f20f4: pacibsp  
0x1002f20f8: sub      sp, sp, #0x60
0x1002f20fc: stp      x22, x21, [sp, #0x30]
0x1002f2100: stp      x20, x19, [sp, #0x40]
0x1002f2104: stp      x29, x30, [sp, #0x50]
0x1002f2108: add      x29, sp, #0x50
0x1002f210c: mov      x19, x1
0x1002f2110: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _performMigration+0x1c
0x1002f2114: add      x8, sp, #8
0x1002f2118: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f211c: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f2120: mov      x17, x8
0x1002f2124: movk     x17, #0x6ae1, lsl #48
0x1002f2128: pacda    x16, x17
0x1002f212c: str      x16, [sp, #8]
0x1002f2130: adrp     x9, #0x100353000  ; page 0x100353000
0x1002f2134: ldr      d0, [x9, #0x8a0]
0x1002f2138: str      d0, [sp, #0x10]
0x1002f213c: add      x8, x8, #0x10
0x1002f2140: adrp     x16, #0x1002f2000  ; page 0x1002f2000
0x1002f2144: add      x16, x16, #0x1d4  ; ___performMigration_block_invoke+0x0
0x1002f2148: pacia    x16, x8
0x1002f214c: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002f2150: add      x8, x8, #0x40  ; ___block_descriptor_40_e8_32s_e5_v8?0l+0x0
0x1002f2154: stp      x16, x8, [sp, #0x18]
0x1002f2158: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _performMigration+0x64
0x1002f215c: mov      x20, x0
0x1002f2160: str      x0, [sp, #0x28]
0x1002f2164: adrp     x8, #0x100400000  ; page 0x100400000
0x1002f2168: ldr      x8, [x8, #0xc38]  ; -> __mh_execute_header+0x0
0x1002f216c: cmn      x8, #1
0x1002f2170: b.ne     #0x1002f21c0
0x1002f2174: adrp     x22, #0x100400000  ; page 0x100400000
0x1002f2178: ldrb     w21, [x22, #0xc30]  ; -> __mh_execute_header+0x0
0x1002f217c: cbz      x19, #0x1002f2198
0x1002f2180: tbnz     w21, #0, #0x1002f2198
0x1002f2184: adrp     x8, #0x100400000  ; page 0x100400000
0x1002f2188: ldr      x0, [x8, #0xc40]  ; -> __mh_execute_header+0x0
0x1002f218c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _performMigration+0x98
0x1002f2190: str      x0, [x19]
0x1002f2194: ldrb     w21, [x22, #0xc30]  ; -> __mh_execute_header+0x0
0x1002f2198: ldr      x0, [sp, #0x28]
0x1002f219c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _performMigration+0xa8
0x1002f21a0: mov      x0, x20
0x1002f21a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _performMigration+0xb0
0x1002f21a8: mov      x0, x21
0x1002f21ac: ldp      x29, x30, [sp, #0x50]
0x1002f21b0: ldp      x20, x19, [sp, #0x40]
0x1002f21b4: ldp      x22, x21, [sp, #0x30]
0x1002f21b8: add      sp, sp, #0x60
0x1002f21bc: retab    
0x1002f21c0: adrp     x0, #0x100400000  ; page 0x100400000
0x1002f21c4: add      x0, x0, #0xc38  ; _performMigration.onceToken+0x0
0x1002f21c8: add      x1, sp, #8
0x1002f21cc: bl       #0x10034ecdc  ; __merge_dict_cb.cold.1+0xb1c  ; _performMigration+0xd8
0x1002f21d0: b        #0x1002f2174
0x1002f21d4: pacibsp  
0x1002f21d8: stp      d9, d8, [sp, #-0x70]!
0x1002f21dc: stp      x28, x27, [sp, #0x10]
0x1002f21e0: stp      x26, x25, [sp, #0x20]
0x1002f21e4: stp      x24, x23, [sp, #0x30]
0x1002f21e8: stp      x22, x21, [sp, #0x40]
0x1002f21ec: stp      x20, x19, [sp, #0x50]
0x1002f21f0: stp      x29, x30, [sp, #0x60]
0x1002f21f4: add      x29, sp, #0x60
0x1002f21f8: sub      sp, sp, #0x350
0x1002f21fc: mov      x21, x0
0x1002f2200: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f2204: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002f2208: ldr      x8, [x8]
0x1002f220c: stur     x8, [x29, #-0x78]
0x1002f2210: mov      x25, #-0x1111111111111112
0x1002f2214: movk     x25, #0xb2b2, lsl #16
0x1002f2218: movk     x25, #0xb0b5, lsl #32
0x1002f221c: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; ___performMigration_block_invoke+0x48
0x1002f2220: mov      x29, x29
0x1002f2224: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x50
0x1002f2228: mov      x19, x0
0x1002f222c: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; ___performMigration_block_invoke+0x58
0x1002f2230: cbz      w0, #0x1002f2268
0x1002f2234: strh     wzr, [sp, #0x220]
0x1002f2238: adrp     x0, #0x100000000  ; page 0x100000000
0x1002f223c: add      x0, x0, #0  ; __mh_execute_header+0x0
0x1002f2240: adrp     x4, #0x1003c7000  ; page 0x1003c7000
0x1002f2244: add      x4, x4, #0x6b7  ; c@"PerformMigration"
0x1002f2248: adrp     x5, #0x1003c7000  ; page 0x1003c7000
0x1002f224c: add      x5, x5, #0x6b6  ; 0x1003c76b6
0x1002f2250: add      x6, sp, #0x220
0x1002f2254: mov      x1, x19
0x1002f2258: mov      w2, #1
0x1002f225c: mov      x3, x25
0x1002f2260: mov      w7, #2
0x1002f2264: bl       #0x10034e87c  ; __merge_dict_cb.cold.1+0x6bc  ; ___performMigration_block_invoke+0x90
0x1002f2268: mov      x0, x19
0x1002f226c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x98
0x1002f2270: ldr      x0, [x21, #0x20]  ; -> __mh_execute_header+0x0
0x1002f2274: cbz      x0, #0x1002f231c
0x1002f2278: str      x21, [sp, #0x88]
0x1002f227c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0xa8
0x1002f2280: mov      x23, x0
0x1002f2284: adrp     x20, #0x1003fb000  ; page 0x1003fb000
0x1002f2288: ldr      x0, [x20, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1002f228c: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; ___performMigration_block_invoke+0xb8
0x1002f2290: mov      x29, x29
0x1002f2294: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xc0
0x1002f2298: mov      x21, x0
0x1002f229c: adrp     x19, #0x1003ec000  ; page 0x1003ec000
0x1002f22a0: add      x19, x19, #0xbe8  ; cf@"BuildVersion"
0x1002f22a4: mov      x2, x19
0x1002f22a8: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; ___performMigration_block_invoke+0xd4
0x1002f22ac: mov      x22, x0
0x1002f22b0: mov      x0, x21
0x1002f22b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xe0
0x1002f22b8: mov      x0, x22
0x1002f22bc: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0xe8
0x1002f22c0: mov      x29, x29
0x1002f22c4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xf0
0x1002f22c8: mov      x21, x0
0x1002f22cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xf8
0x1002f22d0: cbz      x21, #0x1002f2358
0x1002f22d4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f22d8: add      x8, x8, #0x680  ; _kMABuildVersion+0x0
0x1002f22dc: ldr      x2, [x8]  ; -> cf@"BuildVersion"
0x1002f22e0: mov      x0, x23
0x1002f22e4: mov      x1, #0
0x1002f22e8: str      x2, [sp, #0x68]
0x1002f22ec: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; ___performMigration_block_invoke+0x118
0x1002f22f0: mov      x29, x29
0x1002f22f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x120
0x1002f22f8: mov      x21, x0
0x1002f22fc: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0x128
0x1002f2300: mov      x29, x29
0x1002f2304: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x130
0x1002f2308: mov      x19, x0
0x1002f230c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x138
0x1002f2310: cbz      x19, #0x1002f239c
0x1002f2314: str      x21, [sp, #0x80]
0x1002f2318: b        #0x1002f23b0
0x1002f231c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2320: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2324: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2328: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f232c: add      x0, x0, #0x18c  ; c@"performMigration_block_invoke"
0x1002f2330: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002f2334: add      x5, x5, #0xea8  ; cf@"Invalid input(s)."
0x1002f2338: mov      w1, #0x932
0x1002f233c: mov      x3, #-1
0x1002f2340: mov      x4, #0
0x1002f2344: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0x170
0x1002f2348: mov      x29, x29
0x1002f234c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x178
0x1002f2350: mov      x23, x0
0x1002f2354: b        #0x1002f2da0
0x1002f2358: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f235c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2360: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2364: str      x19, [sp]
0x1002f2368: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f236c: add      x0, x0, #0x45c  ; c@"perform_data_migration"
0x1002f2370: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f2374: add      x5, x5, #0xa88  ; cf@"Failed to retrieve %@."
0x1002f2378: mov      w1, #0x6e3
0x1002f237c: mov      x3, #-1
0x1002f2380: mov      x4, #0
0x1002f2384: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0x1b0
0x1002f2388: mov      x29, x29
0x1002f238c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x1b8
0x1002f2390: mov      x19, x0
0x1002f2394: stp      xzr, xzr, [sp, #0x78]
0x1002f2398: b        #0x1002f2484
0x1002f239c: mov      x0, x21
0x1002f23a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x1cc
0x1002f23a4: adrp     x8, #0x1003f0000  ; page 0x1003f0000
0x1002f23a8: add      x8, x8, #0x648  ; 0x1003f0648
0x1002f23ac: str      x8, [sp, #0x80]
0x1002f23b0: ldr      x0, [x20, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1002f23b4: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; ___performMigration_block_invoke+0x1e0
0x1002f23b8: mov      x29, x29
0x1002f23bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x1e8
0x1002f23c0: mov      x21, x0
0x1002f23c4: adrp     x19, #0x1003ed000  ; page 0x1003ed000
0x1002f23c8: add      x19, x19, #0x748  ; cf@"ProductVersion"
0x1002f23cc: mov      x2, x19
0x1002f23d0: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; ___performMigration_block_invoke+0x1fc
0x1002f23d4: mov      x24, x0
0x1002f23d8: mov      x0, x21
0x1002f23dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x208
0x1002f23e0: str      x24, [sp, #0x78]
0x1002f23e4: mov      x0, x24
0x1002f23e8: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0x214
0x1002f23ec: mov      x29, x29
0x1002f23f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x21c
0x1002f23f4: mov      x21, x0
0x1002f23f8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x224
0x1002f23fc: cbz      x21, #0x1002f2448
0x1002f2400: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2404: add      x8, x8, #0x688  ; _kMAProductVersion+0x0
0x1002f2408: ldr      x2, [x8]  ; -> cf@"ProductVersion"
0x1002f240c: mov      x0, x23
0x1002f2410: mov      x1, #0
0x1002f2414: str      x2, [sp, #0x60]
0x1002f2418: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; ___performMigration_block_invoke+0x244
0x1002f241c: mov      x29, x29
0x1002f2420: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x24c
0x1002f2424: mov      x21, x0
0x1002f2428: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0x254
0x1002f242c: mov      x29, x29
0x1002f2430: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x25c
0x1002f2434: mov      x19, x0
0x1002f2438: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x264
0x1002f243c: cbz      x19, #0x1002f2b50
0x1002f2440: str      x21, [sp, #0x70]
0x1002f2444: b        #0x1002f2b64
0x1002f2448: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f244c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2450: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2454: str      x19, [sp]
0x1002f2458: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f245c: add      x0, x0, #0x45c  ; c@"perform_data_migration"
0x1002f2460: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f2464: add      x5, x5, #0xa88  ; cf@"Failed to retrieve %@."
0x1002f2468: mov      w1, #0x6ee
0x1002f246c: mov      x3, #-1
0x1002f2470: mov      x4, #0
0x1002f2474: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0x2a0
0x1002f2478: mov      x29, x29
0x1002f247c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x2a8
0x1002f2480: mov      x19, x0
0x1002f2484: str      xzr, [sp, #0x70]
0x1002f2488: mov      x0, x19
0x1002f248c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___performMigration_block_invoke+0x2b8
0x1002f2490: mov      w20, #0
0x1002f2494: mov      x21, x19
0x1002f2498: mov      x0, x21
0x1002f249c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x2c8
0x1002f24a0: ldr      x21, [sp, #0x88]
0x1002f24a4: ldr      x0, [sp, #0x70]
0x1002f24a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x2d4
0x1002f24ac: ldr      x0, [sp, #0x78]
0x1002f24b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x2dc
0x1002f24b4: ldr      x0, [sp, #0x80]
0x1002f24b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x2e4
0x1002f24bc: mov      x0, x22
0x1002f24c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x2ec
0x1002f24c4: mov      x0, x23
0x1002f24c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x2f4
0x1002f24cc: mov      x0, x19
0x1002f24d0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x2fc
0x1002f24d4: mov      x19, x0
0x1002f24d8: tbz      w20, #0, #0x1002f25c4
0x1002f24dc: ldr      x22, [x21, #0x20]
0x1002f24e0: cbz      x22, #0x1002f2608
0x1002f24e4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f24e8: add      x8, x8, #0x6f8  ; c@"hF?"
0x1002f24ec: ldr      x20, [x8]  ; -> cf@"BrickState"
0x1002f24f0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f24f4: add      x8, x8, #0x418  ; _kNotificationBrickStateChanged+0x0
0x1002f24f8: ldr      x21, [x8]  ; -> cf@"com.apple.mobile.lockdown.brick_state"
0x1002f24fc: mov      x0, x22
0x1002f2500: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x32c
0x1002f2504: mov      x23, x0
0x1002f2508: mov      x1, #0
0x1002f250c: mov      x2, x20
0x1002f2510: mov      x3, x21
0x1002f2514: mov      w4, #8
0x1002f2518: bl       #0x1002e1308  ; _data_ark_register_set_notification+0x0  ; ___performMigration_block_invoke+0x344
0x1002f251c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2520: add      x8, x8, #0x668  ; c@"hD?"
0x1002f2524: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x1002f2528: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f252c: add      x8, x8, #0x410  ; _kNotificationActivationStateChanged+0x0
0x1002f2530: ldr      x3, [x8]  ; -> cf@"com.apple.mobile.lockdown.activation_state"
0x1002f2534: mov      x0, x23
0x1002f2538: mov      x1, #0
0x1002f253c: mov      w4, #8
0x1002f2540: bl       #0x1002e1308  ; _data_ark_register_set_notification+0x0  ; ___performMigration_block_invoke+0x36c
0x1002f2544: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2548: add      x8, x8, #0x7c8  ; _kMACollectionLastPerformed+0x0
0x1002f254c: ldr      x2, [x8]  ; -> cf@"CollectionLastPerformed"
0x1002f2550: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2554: add      x8, x8, #0x3f0  ; _kMANotificationCollectionPerformed+0x0
0x1002f2558: ldr      x3, [x8]  ; -> cf@"com.apple.mobile.activation.collection_performed"
0x1002f255c: mov      x0, x23
0x1002f2560: mov      x1, #0
0x1002f2564: mov      w4, #2
0x1002f2568: bl       #0x1002e1308  ; _data_ark_register_set_notification+0x0  ; ___performMigration_block_invoke+0x394
0x1002f256c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2570: add      x8, x8, #0x7e0  ; _kMAUCRTOOBLastPerformed+0x0
0x1002f2574: ldr      x2, [x8]  ; -> cf@"UCRTOOBLastPerformed"
0x1002f2578: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f257c: add      x8, x8, #0x3f8  ; c@"(;?"
0x1002f2580: ldr      x3, [x8]  ; -> cf@"com.apple.mobile.activation.ucrt_oob_performed"
0x1002f2584: mov      x0, x23
0x1002f2588: mov      x1, #0
0x1002f258c: mov      w4, #2
0x1002f2590: bl       #0x1002e1308  ; _data_ark_register_set_notification+0x0  ; ___performMigration_block_invoke+0x3bc
0x1002f2594: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2598: add      x8, x8, #0x7d0  ; _kMADCRTOOBLastPerformed+0x0
0x1002f259c: ldr      x2, [x8]  ; -> cf@"DCRTOOBLastPerformed"
0x1002f25a0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f25a4: add      x8, x8, #0x400  ; c@"H;?"
0x1002f25a8: ldr      x3, [x8]  ; -> cf@"com.apple.mobile.activation.dcrt_oob_performed"
0x1002f25ac: mov      x0, x23
0x1002f25b0: mov      x1, #0
0x1002f25b4: mov      w4, #2
0x1002f25b8: bl       #0x1002e1308  ; _data_ark_register_set_notification+0x0  ; ___performMigration_block_invoke+0x3e4
0x1002f25bc: mov      x21, x19
0x1002f25c0: b        #0x1002f2654
0x1002f25c4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f25c8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f25cc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f25d0: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f25d4: add      x0, x0, #0x18c  ; c@"performMigration_block_invoke"
0x1002f25d8: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f25dc: add      x5, x5, #0x8e8  ; cf@"Data migration failed."
0x1002f25e0: mov      w1, #0x937
0x1002f25e4: mov      x3, #-1
0x1002f25e8: mov      x4, x19
0x1002f25ec: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; ___performMigration_block_invoke+0x418
0x1002f25f0: mov      x29, x29
0x1002f25f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x420
0x1002f25f8: mov      x23, x0
0x1002f25fc: mov      x0, x19
0x1002f2600: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x42c
0x1002f2604: b        #0x1002f2da0
0x1002f2608: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f260c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2610: ldr      x20, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2614: mov      x0, x22
0x1002f2618: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x444
0x1002f261c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f2620: add      x0, x0, #0xcb0  ; c@"register_notifications"
0x1002f2624: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f2628: add      x5, x5, #0xd88  ; cf@"Invalid intput."
0x1002f262c: mov      w1, #0x733
0x1002f2630: mov      x2, x20
0x1002f2634: mov      x3, #-2
0x1002f2638: mov      x4, #0
0x1002f263c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0x468
0x1002f2640: mov      x29, x29
0x1002f2644: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x470
0x1002f2648: mov      x21, x0
0x1002f264c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___performMigration_block_invoke+0x478
0x1002f2650: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x47c
0x1002f2654: mov      x0, x22
0x1002f2658: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x484
0x1002f265c: mov      x0, x21
0x1002f2660: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x48c
0x1002f2664: mov      x21, x0
0x1002f2668: mov      x0, x19
0x1002f266c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x498
0x1002f2670: cbz      x22, #0x1002f2b0c
0x1002f2674: ldr      x8, [sp, #0x88]
0x1002f2678: ldr      x0, [x8, #0x20]  ; -> cf@"lockdown-identities"
0x1002f267c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x4a8
0x1002f2680: mov      x22, x0
0x1002f2684: cbz      x0, #0x1002f2cd8
0x1002f2688: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f268c: add      x8, x8, #0xca0  ; c@"h\?"
0x1002f2690: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.temporalactivation"
0x1002f2694: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x4c0
0x1002f2698: mov      x19, x0
0x1002f269c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f26a0: ldr      x8, [x8, #0x440]  ; -> __mh_execute_header+0x1ef
0x1002f26a4: ldr      x23, [x8]
0x1002f26a8: add      x8, sp, #0x220
0x1002f26ac: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f26b0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f26b4: mov      x17, x8
0x1002f26b8: movk     x17, #0x6ae1, lsl #48
0x1002f26bc: pacda    x16, x17
0x1002f26c0: str      x16, [sp, #0x220]
0x1002f26c4: adrp     x9, #0x100353000  ; page 0x100353000
0x1002f26c8: ldr      d8, [x9, #0x8a0]
0x1002f26cc: str      d8, [sp, #0x228]
0x1002f26d0: add      x8, x8, #0x10
0x1002f26d4: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f26d8: add      x16, x16, #0x63c  ; ___register_xpc_activities_block_invoke+0x0
0x1002f26dc: pacia    x16, x8
0x1002f26e0: adrp     x24, #0x1003d0000  ; page 0x1003d0000
0x1002f26e4: add      x24, x24, #0xb00  ; ___block_descriptor_40_e8_32s_e33_v16?0"NSObject<OS_xpc_object>"8l+0x0
0x1002f26e8: str      x16, [sp, #0x230]
0x1002f26ec: str      x24, [sp, #0x238]
0x1002f26f0: mov      x0, x22
0x1002f26f4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x520
0x1002f26f8: mov      x20, x0
0x1002f26fc: str      x0, [sp, #0x240]
0x1002f2700: add      x2, sp, #0x220
0x1002f2704: mov      x0, x19
0x1002f2708: mov      x1, x23
0x1002f270c: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x538
0x1002f2710: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2714: add      x8, x8, #0xc70  ; _kMACollectionActivityID+0x0
0x1002f2718: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.collection"
0x1002f271c: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x548
0x1002f2720: mov      x19, x0
0x1002f2724: add      x8, sp, #0x160
0x1002f2728: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f272c: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f2730: mov      x17, x8
0x1002f2734: movk     x17, #0x6ae1, lsl #48
0x1002f2738: pacda    x16, x17
0x1002f273c: str      x16, [sp, #0x160]
0x1002f2740: str      d8, [sp, #0x168]
0x1002f2744: add      x8, x8, #0x10
0x1002f2748: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f274c: add      x16, x16, #0x6e8  ; ___register_xpc_activities_block_invoke.729+0x0
0x1002f2750: pacia    x16, x8
0x1002f2754: stp      x16, x24, [sp, #0x170]
0x1002f2758: mov      x0, x20
0x1002f275c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x588
0x1002f2760: mov      x20, x0
0x1002f2764: str      x0, [sp, #0x180]
0x1002f2768: add      x2, sp, #0x160
0x1002f276c: mov      x0, x19
0x1002f2770: mov      x1, x23
0x1002f2774: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x5a0
0x1002f2778: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f277c: add      x8, x8, #0xc78  ; _kMAUCRTOOBActivityID+0x0
0x1002f2780: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.UCRT.OOB"
0x1002f2784: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x5b0
0x1002f2788: mov      x19, x0
0x1002f278c: add      x8, sp, #0x2a0
0x1002f2790: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f2794: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f2798: mov      x17, x8
0x1002f279c: movk     x17, #0x6ae1, lsl #48
0x1002f27a0: pacda    x16, x17
0x1002f27a4: str      x16, [sp, #0x2a0]
0x1002f27a8: str      d8, [sp, #0x2a8]
0x1002f27ac: add      x8, x8, #0x10
0x1002f27b0: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f27b4: add      x16, x16, #0x7b4  ; ___register_xpc_activities_block_invoke.730+0x0
0x1002f27b8: pacia    x16, x8
0x1002f27bc: str      x16, [sp, #0x2b0]
0x1002f27c0: str      x24, [sp, #0x2b8]
0x1002f27c4: mov      x0, x20
0x1002f27c8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x5f4
0x1002f27cc: mov      x20, x0
0x1002f27d0: str      x0, [sp, #0x2c0]
0x1002f27d4: add      x2, sp, #0x2a0
0x1002f27d8: mov      x0, x19
0x1002f27dc: mov      x1, x23
0x1002f27e0: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x60c
0x1002f27e4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f27e8: add      x8, x8, #0xc80  ; _kMADCRTOOBActivityID+0x0
0x1002f27ec: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.DCRT.OOB"
0x1002f27f0: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x61c
0x1002f27f4: mov      x19, x0
0x1002f27f8: add      x8, sp, #0x1e0
0x1002f27fc: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f2800: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f2804: mov      x17, x8
0x1002f2808: movk     x17, #0x6ae1, lsl #48
0x1002f280c: pacda    x16, x17
0x1002f2810: str      x16, [sp, #0x1e0]
0x1002f2814: str      d8, [sp, #0x1e8]
0x1002f2818: add      x8, x8, #0x10
0x1002f281c: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f2820: add      x16, x16, #0x880  ; ___register_xpc_activities_block_invoke.731+0x0
0x1002f2824: pacia    x16, x8
0x1002f2828: stp      x16, x24, [sp, #0x1f0]
0x1002f282c: mov      x0, x20
0x1002f2830: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x65c
0x1002f2834: mov      x20, x0
0x1002f2838: str      x0, [sp, #0x200]
0x1002f283c: add      x2, sp, #0x1e0
0x1002f2840: mov      x0, x19
0x1002f2844: mov      x1, x23
0x1002f2848: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x674
0x1002f284c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2850: add      x8, x8, #0xc88  ; _kMASDCRTOOBActivityID+0x0
0x1002f2854: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.SDCRT.OOB"
0x1002f2858: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x684
0x1002f285c: mov      x19, x0
0x1002f2860: add      x8, sp, #0x130
0x1002f2864: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f2868: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f286c: mov      x17, x8
0x1002f2870: movk     x17, #0x6ae1, lsl #48
0x1002f2874: pacda    x16, x17
0x1002f2878: str      x16, [sp, #0x130]
0x1002f287c: str      d8, [sp, #0x138]
0x1002f2880: add      x8, x8, #0x10
0x1002f2884: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f2888: add      x16, x16, #0x970  ; ___register_xpc_activities_block_invoke.732+0x0
0x1002f288c: pacia    x16, x8
0x1002f2890: stp      x16, x24, [sp, #0x140]
0x1002f2894: mov      x0, x20
0x1002f2898: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x6c4
0x1002f289c: mov      x20, x0
0x1002f28a0: str      x0, [sp, #0x150]
0x1002f28a4: add      x2, sp, #0x130
0x1002f28a8: mov      x0, x19
0x1002f28ac: mov      x1, x23
0x1002f28b0: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x6dc
0x1002f28b4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f28b8: add      x8, x8, #0xc90  ; c@"(\?"
0x1002f28bc: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.DCRT.OOB.LoadSpreading"
0x1002f28c0: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x6ec
0x1002f28c4: mov      x19, x0
0x1002f28c8: sub      x8, x29, #0xa0
0x1002f28cc: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f28d0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f28d4: mov      x17, x8
0x1002f28d8: movk     x17, #0x6ae1, lsl #48
0x1002f28dc: pacda    x16, x17
0x1002f28e0: stur     x16, [x29, #-0xa0]
0x1002f28e4: stur     d8, [x29, #-0x98]
0x1002f28e8: add      x8, x8, #0x10
0x1002f28ec: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f28f0: add      x16, x16, #0xa60  ; ___register_xpc_activities_block_invoke.733+0x0
0x1002f28f4: pacia    x16, x8
0x1002f28f8: stp      x16, x24, [x29, #-0x90]
0x1002f28fc: mov      x0, x20
0x1002f2900: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x72c
0x1002f2904: mov      x20, x0
0x1002f2908: stur     x0, [x29, #-0x80]
0x1002f290c: sub      x2, x29, #0xa0
0x1002f2910: mov      x0, x19
0x1002f2914: mov      x1, x23
0x1002f2918: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x744
0x1002f291c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2920: add      x8, x8, #0xc98  ; c@"H\?"
0x1002f2924: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.SDCRT.OOB.LoadSpreading"
0x1002f2928: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x754
0x1002f292c: mov      x19, x0
0x1002f2930: sub      x8, x29, #0xc8
0x1002f2934: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f2938: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f293c: mov      x17, x8
0x1002f2940: movk     x17, #0x6ae1, lsl #48
0x1002f2944: pacda    x16, x17
0x1002f2948: stur     x16, [x29, #-0xc8]
0x1002f294c: stur     d8, [x29, #-0xc0]
0x1002f2950: add      x8, x8, #0x10
0x1002f2954: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f2958: add      x16, x16, #0xb18  ; ___register_xpc_activities_block_invoke.734+0x0
0x1002f295c: pacia    x16, x8
0x1002f2960: stp      x16, x24, [x29, #-0xb8]
0x1002f2964: mov      x0, x20
0x1002f2968: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x794
0x1002f296c: mov      x20, x0
0x1002f2970: stur     x0, [x29, #-0xa8]
0x1002f2974: sub      x2, x29, #0xc8
0x1002f2978: mov      x0, x19
0x1002f297c: mov      x1, x23
0x1002f2980: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x7ac
0x1002f2984: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2988: add      x8, x8, #0xcd8  ; c@"H]?"
0x1002f298c: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.splunklogging"
0x1002f2990: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x7bc
0x1002f2994: mov      x19, x0
0x1002f2998: add      x8, sp, #0x108
0x1002f299c: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f29a0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f29a4: mov      x17, x8
0x1002f29a8: movk     x17, #0x6ae1, lsl #48
0x1002f29ac: pacda    x16, x17
0x1002f29b0: str      x16, [sp, #0x108]
0x1002f29b4: str      d8, [sp, #0x110]
0x1002f29b8: add      x8, x8, #0x10
0x1002f29bc: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f29c0: add      x16, x16, #0xbd0  ; ___register_xpc_activities_block_invoke.735+0x0
0x1002f29c4: pacia    x16, x8
0x1002f29c8: stp      x16, x24, [sp, #0x118]
0x1002f29cc: mov      x0, x20
0x1002f29d0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x7fc
0x1002f29d4: mov      x20, x0
0x1002f29d8: str      x0, [sp, #0x128]
0x1002f29dc: add      x2, sp, #0x108
0x1002f29e0: mov      x0, x19
0x1002f29e4: mov      x1, x23
0x1002f29e8: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x814
0x1002f29ec: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f29f0: add      x8, x8, #0xce0  ; c@"h]?"
0x1002f29f4: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.splunklogging.daily"
0x1002f29f8: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x824
0x1002f29fc: mov      x19, x0
0x1002f2a00: add      x8, sp, #0xe0
0x1002f2a04: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f2a08: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f2a0c: mov      x17, x8
0x1002f2a10: movk     x17, #0x6ae1, lsl #48
0x1002f2a14: pacda    x16, x17
0x1002f2a18: str      x16, [sp, #0xe0]
0x1002f2a1c: str      d8, [sp, #0xe8]
0x1002f2a20: add      x8, x8, #0x10
0x1002f2a24: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f2a28: add      x16, x16, #0xc9c  ; ___register_xpc_activities_block_invoke.736+0x0
0x1002f2a2c: pacia    x16, x8
0x1002f2a30: stp      x16, x24, [sp, #0xf0]
0x1002f2a34: mov      x0, x20
0x1002f2a38: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x864
0x1002f2a3c: mov      x20, x0
0x1002f2a40: str      x0, [sp, #0x100]
0x1002f2a44: add      x2, sp, #0xe0
0x1002f2a48: mov      x0, x19
0x1002f2a4c: mov      x1, x23
0x1002f2a50: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x87c
0x1002f2a54: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2a58: add      x8, x8, #0xcf0  ; _kMARollSplunkIdentifierActivityID+0x0
0x1002f2a5c: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.splunklogging.rollidentifier"
0x1002f2a60: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___performMigration_block_invoke+0x88c
0x1002f2a64: mov      x19, x0
0x1002f2a68: add      x8, sp, #0xb8
0x1002f2a6c: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f2a70: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f2a74: mov      x17, x8
0x1002f2a78: movk     x17, #0x6ae1, lsl #48
0x1002f2a7c: pacda    x16, x17
0x1002f2a80: str      x16, [sp, #0xb8]
0x1002f2a84: str      d8, [sp, #0xc0]
0x1002f2a88: add      x8, x8, #0x10
0x1002f2a8c: adrp     x16, #0x100307000  ; page 0x100307000
0x1002f2a90: add      x16, x16, #0xd48  ; ___register_xpc_activities_block_invoke.737+0x0
0x1002f2a94: pacia    x16, x8
0x1002f2a98: stp      x16, x24, [sp, #0xc8]
0x1002f2a9c: mov      x0, x20
0x1002f2aa0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x8cc
0x1002f2aa4: str      x0, [sp, #0xd8]
0x1002f2aa8: add      x2, sp, #0xb8
0x1002f2aac: mov      x0, x19
0x1002f2ab0: mov      x1, x23
0x1002f2ab4: bl       #0x10034f34c  ; __merge_dict_cb.cold.1+0x118c  ; ___performMigration_block_invoke+0x8e0
0x1002f2ab8: ldr      x0, [sp, #0xd8]
0x1002f2abc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x8e8
0x1002f2ac0: ldr      x0, [sp, #0x100]
0x1002f2ac4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x8f0
0x1002f2ac8: ldr      x0, [sp, #0x128]
0x1002f2acc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x8f8
0x1002f2ad0: ldur     x0, [x29, #-0xa8]
0x1002f2ad4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x900
0x1002f2ad8: ldur     x0, [x29, #-0x80]
0x1002f2adc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x908
0x1002f2ae0: ldr      x0, [sp, #0x150]
0x1002f2ae4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x910
0x1002f2ae8: ldr      x0, [sp, #0x200]
0x1002f2aec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x918
0x1002f2af0: ldr      x0, [sp, #0x2c0]
0x1002f2af4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x920
0x1002f2af8: ldr      x0, [sp, #0x180]
0x1002f2afc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x928
0x1002f2b00: ldr      x0, [sp, #0x240]
0x1002f2b04: mov      x19, x21
0x1002f2b08: b        #0x1002f2d14
0x1002f2b0c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2b10: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2b14: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2b18: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f2b1c: add      x0, x0, #0x18c  ; c@"performMigration_block_invoke"
0x1002f2b20: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002f2b24: add      x5, x5, #0x908  ; cf@"Failed to register notifications."
0x1002f2b28: mov      w1, #0x93c
0x1002f2b2c: mov      x3, #-1
0x1002f2b30: mov      x4, x21
0x1002f2b34: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; ___performMigration_block_invoke+0x960
0x1002f2b38: mov      x29, x29
0x1002f2b3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0x968
0x1002f2b40: mov      x23, x0
0x1002f2b44: mov      x0, x21
0x1002f2b48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x974
0x1002f2b4c: b        #0x1002f2d9c
0x1002f2b50: mov      x0, x21
0x1002f2b54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0x980
0x1002f2b58: adrp     x8, #0x1003f0000  ; page 0x1003f0000
0x1002f2b5c: add      x8, x8, #0x648  ; 0x1003f0648
0x1002f2b60: str      x8, [sp, #0x70]
0x1002f2b64: ldp      x19, x21, [sp, #0x80]
0x1002f2b68: mov      x0, x22
0x1002f2b6c: mov      x2, x19
0x1002f2b70: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___performMigration_block_invoke+0x99c
0x1002f2b74: tbz      w0, #0, #0x1002f2b84
0x1002f2b78: mov      x19, #0
0x1002f2b7c: mov      w20, #1
0x1002f2b80: b        #0x1002f24a4
0x1002f2b84: ldp      x8, x9, [sp, #0x70]
0x1002f2b88: stp      x22, x9, [sp, #0x10]
0x1002f2b8c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f2b90: add      x0, x0, #0x45c  ; c@"perform_data_migration"
0x1002f2b94: stp      x19, x8, [sp]
0x1002f2b98: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f2b9c: add      x2, x2, #0x668  ; cf@"Upgrade from %@ (%@) to %@ (%@) detected."
0x1002f2ba0: mov      w1, #0
0x1002f2ba4: bl       #0x1002d7aec  ; _maLog+0x0  ; ___performMigration_block_invoke+0x9d0
0x1002f2ba8: str      xzr, [sp, #0xb0]
0x1002f2bac: add      x1, sp, #0xb0
0x1002f2bb0: mov      x0, x23
0x1002f2bb4: bl       #0x100304c9c  ; _perform_sydro_data_migration_tasks+0x0  ; ___performMigration_block_invoke+0x9e0
0x1002f2bb8: mov      x19, x0
0x1002f2bbc: ldr      x0, [sp, #0xb0]
0x1002f2bc0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x9ec
0x1002f2bc4: mov      x28, x0
0x1002f2bc8: tbz      w19, #0, #0x1002f2e7c
0x1002f2bcc: mov      x0, x23
0x1002f2bd0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0x9fc
0x1002f2bd4: mov      x26, x0
0x1002f2bd8: ldr      x0, [x20, #0x40]
0x1002f2bdc: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; ___performMigration_block_invoke+0xa08
0x1002f2be0: mov      x29, x29
0x1002f2be4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xa10
0x1002f2be8: mov      x21, x0
0x1002f2bec: adrp     x19, #0x1003ec000  ; page 0x1003ec000
0x1002f2bf0: add      x19, x19, #0xbe8  ; cf@"BuildVersion"
0x1002f2bf4: mov      x2, x19
0x1002f2bf8: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; ___performMigration_block_invoke+0xa24
0x1002f2bfc: mov      x24, x0
0x1002f2c00: mov      x0, x21
0x1002f2c04: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xa30
0x1002f2c08: mov      x0, x24
0x1002f2c0c: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0xa38
0x1002f2c10: mov      x29, x29
0x1002f2c14: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xa40
0x1002f2c18: mov      x21, x0
0x1002f2c1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xa48
0x1002f2c20: str      x24, [sp, #0x40]
0x1002f2c24: cbz      x21, #0x1002f2ebc
0x1002f2c28: mov      x0, x26
0x1002f2c2c: mov      x1, #0
0x1002f2c30: ldr      x2, [sp, #0x68]
0x1002f2c34: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; ___performMigration_block_invoke+0xa60
0x1002f2c38: mov      x29, x29
0x1002f2c3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xa68
0x1002f2c40: mov      x27, x0
0x1002f2c44: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0xa70
0x1002f2c48: mov      x29, x29
0x1002f2c4c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xa78
0x1002f2c50: mov      x19, x0
0x1002f2c54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xa80
0x1002f2c58: cbnz     x19, #0x1002f2c6c
0x1002f2c5c: mov      x0, x27
0x1002f2c60: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xa8c
0x1002f2c64: adrp     x27, #0x1003f0000  ; page 0x1003f0000
0x1002f2c68: add      x27, x27, #0x648  ; 0x1003f0648
0x1002f2c6c: ldr      x0, [x20, #0x40]
0x1002f2c70: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; ___performMigration_block_invoke+0xa9c
0x1002f2c74: mov      x29, x29
0x1002f2c78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xaa4
0x1002f2c7c: mov      x21, x0
0x1002f2c80: adrp     x19, #0x1003ed000  ; page 0x1003ed000
0x1002f2c84: add      x19, x19, #0x748  ; cf@"ProductVersion"
0x1002f2c88: mov      x2, x19
0x1002f2c8c: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; ___performMigration_block_invoke+0xab8
0x1002f2c90: mov      x20, x0
0x1002f2c94: mov      x0, x21
0x1002f2c98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xac4
0x1002f2c9c: mov      x0, x20
0x1002f2ca0: bl       #0x100002480  ; _isNSString+0x0  ; ___performMigration_block_invoke+0xacc
0x1002f2ca4: mov      x29, x29
0x1002f2ca8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xad4
0x1002f2cac: mov      x21, x0
0x1002f2cb0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xadc
0x1002f2cb4: str      x20, [sp, #0x50]
0x1002f2cb8: cbz      x21, #0x1002f2f0c
0x1002f2cbc: mov      x0, x24
0x1002f2cc0: mov      x2, x27
0x1002f2cc4: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___performMigration_block_invoke+0xaf0
0x1002f2cc8: tbz      w0, #0, #0x1002f2f68
0x1002f2ccc: str      xzr, [sp, #0xa8]
0x1002f2cd0: str      xzr, [sp, #0x90]
0x1002f2cd4: b        #0x1002f3218
0x1002f2cd8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f2cdc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f2ce0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f2ce4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f2ce8: add      x0, x0, #0xcd7  ; c@"register_xpc_activities"
0x1002f2cec: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f2cf0: add      x5, x5, #0xda8  ; cf@"Invalid intput(s)."
0x1002f2cf4: mov      w1, #0x74f
0x1002f2cf8: mov      x3, #-2
0x1002f2cfc: mov      x4, #0
0x1002f2d00: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___performMigration_block_invoke+0xb2c
0x1002f2d04: mov      x29, x29
0x1002f2d08: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___performMigration_block_invoke+0xb34
0x1002f2d0c: mov      x19, x0
0x1002f2d10: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; ___performMigration_block_invoke+0xb3c
0x1002f2d14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xb40
0x1002f2d18: mov      x0, x22
0x1002f2d1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xb48
0x1002f2d20: mov      x0, x19
0x1002f2d24: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___performMigration_block_invoke+0xb50
0x1002f2d28: mov      x23, x0
0x1002f2d2c: mov      x0, x21
0x1002f2d30: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___performMigration_block_invoke+0xb5c
0x1002f2d34: cbz      x22, #0x1002f2d58
0x1002f2d38: ldr      x21, [sp, #0x88]
0x1002f2d3c: ldr      x0, [x21, #0x20]
0x1002f2d40: mov      x1, #0