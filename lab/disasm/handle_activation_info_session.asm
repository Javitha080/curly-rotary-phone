0x10032f218: pacibsp  
0x10032f21c: sub      sp, sp, #0x120
0x10032f220: stp      x28, x27, [sp, #0xc0]
0x10032f224: stp      x26, x25, [sp, #0xd0]
0x10032f228: stp      x24, x23, [sp, #0xe0]
0x10032f22c: stp      x22, x21, [sp, #0xf0]
0x10032f230: stp      x20, x19, [sp, #0x100]
0x10032f234: stp      x29, x30, [sp, #0x110]
0x10032f238: add      x29, sp, #0x110
0x10032f23c: mov      x20, x4
0x10032f240: mov      x21, x3
0x10032f244: mov      x24, x0
0x10032f248: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032f24c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032f250: ldr      x8, [x8]
0x10032f254: stur     x8, [x29, #-0x60]
0x10032f258: mov      x0, x2
0x10032f25c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x44
0x10032f260: mov      x19, x0
0x10032f264: mov      x0, x21
0x10032f268: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x50
0x10032f26c: mov      x26, x0
0x10032f270: mov      x0, x20
0x10032f274: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x5c
0x10032f278: mov      x21, x0
0x10032f27c: mov      x0, x24
0x10032f280: bl       #0x10034fb00  ; objc_msgSend$callingProcessName  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x68
0x10032f284: mov      x29, x29
0x10032f288: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x70
0x10032f28c: mov      x22, x0
0x10032f290: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x78
0x10032f294: mov      x29, x29
0x10032f298: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x80
0x10032f29c: mov      x20, x0
0x10032f2a0: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x88
0x10032f2a4: mov      x23, x0
0x10032f2a8: mov      x0, x20
0x10032f2ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x94
0x10032f2b0: cbz      w23, #0x10032f3ac
0x10032f2b4: mov      x20, #-0x1111111111111112
0x10032f2b8: movk     x20, #0xb2b2, lsl #16
0x10032f2bc: movk     x20, #0xb0b5, lsl #32
0x10032f2c0: cmp      x19, x20
0x10032f2c4: b.eq     #0x10032f2ec
0x10032f2c8: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0xb0
0x10032f2cc: mov      x29, x29
0x10032f2d0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0xb8
0x10032f2d4: mov      x23, x0
0x10032f2d8: mov      x1, x19
0x10032f2dc: bl       #0x10034f12c  ; __merge_dict_cb.cold.1+0xf6c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0xc4
0x10032f2e0: mov      x20, x0
0x10032f2e4: mov      x0, x23
0x10032f2e8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0xd0
0x10032f2ec: bl       #0x100338cec  ; _copySignpostLoggingHandle+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0xd4
0x10032f2f0: mov      x29, x29
0x10032f2f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0xdc
0x10032f2f8: mov      x23, x0
0x10032f2fc: sub      x8, x20, #1
0x10032f300: cmn      x8, #3
0x10032f304: b.hi     #0x10032f348
0x10032f308: mov      x0, x23
0x10032f30c: bl       #0x10034f11c  ; __merge_dict_cb.cold.1+0xf5c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0xf4
0x10032f310: cbz      w0, #0x10032f348
0x10032f314: strh     wzr, [sp, #0x80]
0x10032f318: adrp     x0, #0x100000000  ; page 0x100000000
0x10032f31c: add      x0, x0, #0  ; __mh_execute_header+0x0
0x10032f320: adrp     x4, #0x1003c8000  ; page 0x1003c8000
0x10032f324: add      x4, x4, #0x2d3  ; c@"HandleActivationInfoXPCV2"
0x10032f328: adrp     x5, #0x1003c8000  ; page 0x1003c8000
0x10032f32c: add      x5, x5, #0x1ec  ; c@" enableTelemetry=YES "
0x10032f330: add      x6, sp, #0x80
0x10032f334: mov      x1, x23
0x10032f338: mov      w2, #1
0x10032f33c: mov      x3, x20
0x10032f340: mov      w7, #2
0x10032f344: bl       #0x10034e87c  ; __merge_dict_cb.cold.1+0x6bc  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x12c
0x10032f348: mov      x0, x23
0x10032f34c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x134
0x10032f350: add      x8, sp, #0x50
0x10032f354: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10032f358: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10032f35c: mov      x17, x8
0x10032f360: movk     x17, #0x6ae1, lsl #48
0x10032f364: pacda    x16, x17
0x10032f368: str      x16, [sp, #0x50]
0x10032f36c: adrp     x9, #0x100353000  ; page 0x100353000
0x10032f370: ldr      d0, [x9, #0x8a0]
0x10032f374: str      d0, [sp, #0x58]
0x10032f378: add      x8, x8, #0x10
0x10032f37c: adrp     x9, #0x1003d2000  ; page 0x1003d2000
0x10032f380: add      x9, x9, #0x278  ; ___block_descriptor_48_e8_32bs_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x10032f384: adrp     x16, #0x10032f000  ; page 0x10032f000
0x10032f388: add      x16, x16, #0xaa8  ; ___94-[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]_block_invoke+0x0
0x10032f38c: pacia    x16, x8
0x10032f390: stp      x16, x9, [sp, #0x60]
0x10032f394: stp      x21, x20, [sp, #0x70]
0x10032f398: add      x0, sp, #0x50
0x10032f39c: bl       #0x10034f05c  ; __merge_dict_cb.cold.1+0xe9c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x184
0x10032f3a0: mov      x21, x0
0x10032f3a4: ldr      x0, [sp, #0x70]
0x10032f3a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x190
0x10032f3ac: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032f3b0: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032f3b4: str      x22, [sp]
0x10032f3b8: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x10032f3bc: add      x2, x2, #0x968  ; cf@"Activation (session) requested by %@"
0x10032f3c0: mov      w1, #1
0x10032f3c4: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x1ac
0x10032f3c8: str      x26, [sp, #0x30]
0x10032f3cc: cbz      x19, #0x10032f774
0x10032f3d0: mov      x0, x24
0x10032f3d4: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x1bc
0x10032f3d8: mov      x29, x29
0x10032f3dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x1c4
0x10032f3e0: mov      x20, x0
0x10032f3e4: bl       #0x100002290  ; _dataMigrationCompleted+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x1cc
0x10032f3e8: mov      x23, x0
0x10032f3ec: mov      x0, x20
0x10032f3f0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x1d8
0x10032f3f4: tbz      w23, #0, #0x10032f79c
0x10032f3f8: mov      x0, x24
0x10032f3fc: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x1e4
0x10032f400: mov      x29, x29
0x10032f404: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x1ec
0x10032f408: mov      x20, x0
0x10032f40c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f410: add      x8, x8, #0x668  ; c@"hD?"
0x10032f414: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x10032f418: mov      x1, #0
0x10032f41c: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x204
0x10032f420: mov      x29, x29
0x10032f424: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x20c
0x10032f428: mov      x25, x0
0x10032f42c: bl       #0x100002480  ; _isNSString+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x214
0x10032f430: mov      x29, x29
0x10032f434: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x21c
0x10032f438: mov      x23, x0
0x10032f43c: mov      x0, x25
0x10032f440: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x228
0x10032f444: mov      x0, x20
0x10032f448: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x230
0x10032f44c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f450: add      x8, x8, #0x340  ; c@"H8?"
0x10032f454: ldr      x20, [x8]  ; -> cf@"Unactivated"
0x10032f458: cbnz     x23, #0x10032f468
0x10032f45c: mov      x0, x20
0x10032f460: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x248
0x10032f464: mov      x23, x0
0x10032f468: mov      x0, x23
0x10032f46c: mov      x2, x20
0x10032f470: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x258
0x10032f474: tbz      w0, #0, #0x10032f7e4
0x10032f478: cbz      x26, #0x10032f824
0x10032f47c: str      xzr, [sp, #0x48]
0x10032f480: add      x4, sp, #0x48
0x10032f484: mov      x0, x24
0x10032f488: mov      x2, x19
0x10032f48c: mov      x3, x26
0x10032f490: bl       #0x100352680  ; objc_msgSend$validateActivationDataSignature:activationSignature:withError:  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x278
0x10032f494: mov      x25, x0
0x10032f498: ldr      x0, [sp, #0x48]
0x10032f49c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x284
0x10032f4a0: mov      x20, x0
0x10032f4a4: tbz      w25, #0, #0x10032f828
0x10032f4a8: str      x20, [sp, #0x40]
0x10032f4ac: add      x1, sp, #0x40
0x10032f4b0: mov      x0, x19
0x10032f4b4: bl       #0x1003213fc  ; _getSessionActivationRecordFromData+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x29c
0x10032f4b8: mov      x29, x29
0x10032f4bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x2a4
0x10032f4c0: mov      x25, x0
0x10032f4c4: ldr      x0, [sp, #0x40]
0x10032f4c8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x2b0
0x10032f4cc: mov      x27, x0
0x10032f4d0: mov      x0, x20
0x10032f4d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x2bc
0x10032f4d8: cbz      x25, #0x10032f91c
0x10032f4dc: mov      x0, x24
0x10032f4e0: bl       #0x10034f700  ; objc_msgSend$activationNonce  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x2c8
0x10032f4e4: mov      x29, x29
0x10032f4e8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x2d0
0x10032f4ec: mov      x26, x0
0x10032f4f0: cbz      x0, #0x10032f968
0x10032f4f4: str      x27, [sp, #0x28]
0x10032f4f8: mov      x0, x24
0x10032f4fc: mov      x2, #0
0x10032f500: bl       #0x100351aa0  ; objc_msgSend$setActivationNonce:  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x2e8
0x10032f504: mov      x0, x24
0x10032f508: bl       #0x10034f720  ; objc_msgSend$activationSessionClientName  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x2f0
0x10032f50c: mov      x29, x29
0x10032f510: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x2f8
0x10032f514: mov      x20, x0
0x10032f518: mov      x2, x22
0x10032f51c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x304
0x10032f520: mov      x27, x0
0x10032f524: mov      x0, x20
0x10032f528: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x310
0x10032f52c: tbz      w27, #0, #0x10032f9a8
0x10032f530: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f534: add      x8, x8, #0x9b0  ; c@"HQ?"
0x10032f538: ldr      x8, [x8]  ; -> cf@"ActivationRandomness"
0x10032f53c: stp      x8, x26, [x29, #-0x70]
0x10032f540: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032f544: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10032f548: sub      x2, x29, #0x68
0x10032f54c: sub      x3, x29, #0x70
0x10032f550: mov      w4, #1
0x10032f554: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x33c
0x10032f558: mov      x29, x29
0x10032f55c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x344
0x10032f560: mov      x20, x0
0x10032f564: bl       #0x100351360  ; objc_msgSend$mutableCopy  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x34c
0x10032f568: mov      x27, x0
0x10032f56c: mov      x0, x20
0x10032f570: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x358
0x10032f574: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032f578: ldr      x20, [x8, #0x240]  ; -> __mh_execute_header+0x1af
0x10032f57c: mov      x0, x24
0x10032f580: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x368
0x10032f584: mov      x29, x29
0x10032f588: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x370
0x10032f58c: str      x0, [sp, #0x20]
0x10032f590: bl       #0x100002b04  ; _copy_activation_record+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x378
0x10032f594: mov      x29, x29
0x10032f598: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x380
0x10032f59c: mov      x28, x0
0x10032f5a0: cmp      x0, #0
0x10032f5a4: cset     w2, ne
0x10032f5a8: mov      x0, x20
0x10032f5ac: bl       #0x100351420  ; objc_msgSend$numberWithInt:  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x394
0x10032f5b0: mov      x29, x29
0x10032f5b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x39c
0x10032f5b8: mov      x20, x0
0x10032f5bc: mov      x0, x28
0x10032f5c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x3a8
0x10032f5c4: ldr      x0, [sp, #0x20]
0x10032f5c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x3b0
0x10032f5cc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f5d0: add      x8, x8, #0x450  ; _kMAOptionsUseCommittedUIK+0x0
0x10032f5d4: ldr      x3, [x8]  ; -> cf@"UseCommittedUIK"
0x10032f5d8: mov      x0, x27
0x10032f5dc: mov      x2, x20
0x10032f5e0: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x3c8
0x10032f5e4: mov      x0, x25
0x10032f5e8: bl       #0x10033a34c  ; _dictionary_to_xml+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x3d0
0x10032f5ec: mov      x29, x29
0x10032f5f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x3d8
0x10032f5f4: mov      x28, x0
0x10032f5f8: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x10032f5fc: add      x0, x0, #0xee7  ; c@"-[MobileActivationDaemon handleActivationInfoWithSession:act"
0x10032f600: str      x28, [sp]
0x10032f604: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x10032f608: add      x2, x2, #0x7c8  ; 0x1003f77c8
0x10032f60c: mov      w1, #0
0x10032f610: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x3f8
0x10032f614: mov      x0, x28
0x10032f618: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x400
0x10032f61c: mov      x0, x24
0x10032f620: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x408
0x10032f624: mov      x29, x29
0x10032f628: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x410
0x10032f62c: mov      x28, x0
0x10032f630: str      x0, [sp, #0x20]
0x10032f634: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f638: add      x8, x8, #0x618  ; c@"hC?"
0x10032f63c: ldr      x8, [x8]  ; -> cf@"ActivationRecord"
0x10032f640: stp      x8, x25, [x29, #-0x80]
0x10032f644: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10032f648: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10032f64c: sub      x2, x29, #0x78
0x10032f650: sub      x3, x29, #0x80
0x10032f654: mov      w4, #1
0x10032f658: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x440
0x10032f65c: mov      x29, x29
0x10032f660: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x448
0x10032f664: mov      x1, x0
0x10032f668: str      x0, [sp, #0x10]
0x10032f66c: ldr      x8, [sp, #0x28]
0x10032f670: str      x8, [sp, #0x38]
0x10032f674: add      x3, sp, #0x38
0x10032f678: mov      x0, x28
0x10032f67c: mov      x2, x27
0x10032f680: bl       #0x1002fce30  ; _handle_activate+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x468
0x10032f684: str      w0, [sp, #0x1c]
0x10032f688: ldr      x0, [sp, #0x38]
0x10032f68c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x474
0x10032f690: mov      x28, x0
0x10032f694: ldr      x0, [sp, #0x28]
0x10032f698: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x480
0x10032f69c: ldr      x0, [sp, #0x10]
0x10032f6a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x488
0x10032f6a4: ldr      x0, [sp, #0x20]
0x10032f6a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x490
0x10032f6ac: ldr      w8, [sp, #0x1c]
0x10032f6b0: tbz      w8, #0, #0x10032fa18
0x10032f6b4: bl       #0x1002ec69c  ; _device_supports_dcrt_oob+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x49c
0x10032f6b8: cbz      w0, #0x10032f878
0x10032f6bc: mov      x0, x24
0x10032f6c0: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x4a8
0x10032f6c4: mov      x29, x29
0x10032f6c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x4b0
0x10032f6cc: str      x0, [sp, #0x28]
0x10032f6d0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f6d4: add      x8, x8, #0xc80  ; _kMADCRTOOBActivityID+0x0
0x10032f6d8: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.DCRT.OOB"
0x10032f6dc: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x4c4
0x10032f6e0: mov      x1, x0
0x10032f6e4: adrp     x8, #0x100353000  ; page 0x100353000
0x10032f6e8: add      x8, x8, #0x8e8  ; _XPC_AVERAGE_DCRT_REQUEST_BYTES+0x0
0x10032f6ec: ldr      w4, [x8]  ; -> _copyDCRT+0x278
0x10032f6f0: str      w4, [sp, #0x20]
0x10032f6f4: adrp     x8, #0x100353000  ; page 0x100353000
0x10032f6f8: add      x8, x8, #0x8ec  ; _XPC_AVERAGE_DCRT_RESPONSE_BYTES+0x0
0x10032f6fc: ldr      w5, [x8]  ; -> c@"/System/Library/PrivateFrameworks/FindMyDevice.framework/Fin"
0x10032f700: str      w5, [sp, #0x1c]
0x10032f704: adrp     x6, #0x1003d2000  ; page 0x1003d2000
0x10032f708: add      x6, x6, #0x3f8  ; ___block_literal_global+0x0
0x10032f70c: ldr      x0, [sp, #0x28]
0x10032f710: mov      w2, #5
0x10032f714: mov      w3, #1
0x10032f718: bl       #0x1002d82d0  ; _scheduleXPCActivity+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x500
0x10032f71c: ldr      x0, [sp, #0x28]
0x10032f720: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x508
0x10032f724: mov      x0, x24
0x10032f728: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x510
0x10032f72c: mov      x29, x29
0x10032f730: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x518
0x10032f734: mov      x24, x0
0x10032f738: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f73c: add      x8, x8, #0xc88  ; _kMASDCRTOOBActivityID+0x0
0x10032f740: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.SDCRT.OOB"
0x10032f744: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x52c
0x10032f748: mov      x1, x0
0x10032f74c: adrp     x6, #0x1003d2000  ; page 0x1003d2000
0x10032f750: add      x6, x6, #0x418  ; ___block_literal_global.366+0x0
0x10032f754: mov      x0, x24
0x10032f758: mov      w2, #5
0x10032f75c: mov      w3, #1
0x10032f760: ldp      w5, w4, [sp, #0x1c]
0x10032f764: bl       #0x1002d82d0  ; _scheduleXPCActivity+0x0  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x54c
0x10032f768: mov      x0, x24
0x10032f76c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x554
0x10032f770: b        #0x10032f878
0x10032f774: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032f778: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032f77c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"