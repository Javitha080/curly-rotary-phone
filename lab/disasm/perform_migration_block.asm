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
0x1002f2270: ldr      x0, [x21, #0x20]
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