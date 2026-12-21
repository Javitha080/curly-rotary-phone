0x1003292c4: pacibsp  
0x1003292c8: stp      d9, d8, [sp, #-0x70]!
0x1003292cc: stp      x28, x27, [sp, #0x10]
0x1003292d0: stp      x26, x25, [sp, #0x20]
0x1003292d4: stp      x24, x23, [sp, #0x30]
0x1003292d8: stp      x22, x21, [sp, #0x40]
0x1003292dc: stp      x20, x19, [sp, #0x50]
0x1003292e0: stp      x29, x30, [sp, #0x60]
0x1003292e4: add      x29, sp, #0x60
0x1003292e8: sub      sp, sp, #0x190
0x1003292ec: str      x3, [sp, #0x20]
0x1003292f0: mov      x24, x0
0x1003292f4: mov      x0, x2
0x1003292f8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x34
0x1003292fc: mov      x19, x0
0x100329300: sub      x8, x29, #0x98
0x100329304: stp      xzr, x8, [x29, #-0x98]
0x100329308: adrp     x9, #0x100353000  ; page 0x100353000
0x10032930c: ldr      d0, [x9, #0x8c8]
0x100329310: stur     d0, [x29, #-0x88]
0x100329314: add      x9, x8, #0x18
0x100329318: adrp     x16, #0x100329000  ; page 0x100329000
0x10032931c: add      x16, x16, #0xa6c  ; ___Block_byref_object_copy_+0x0
0x100329320: pacia    x16, x9
0x100329324: stur     x16, [x29, #-0x80]
0x100329328: add      x8, x8, #0x20
0x10032932c: adrp     x16, #0x100006000  ; page 0x100006000
0x100329330: add      x16, x16, #0x578  ; ___Block_byref_object_dispose_+0x0
0x100329334: pacia    x16, x8
0x100329338: stp      x16, xzr, [x29, #-0x78]
0x10032933c: sub      x8, x29, #0xc8
0x100329340: stp      xzr, x8, [x29, #-0xc8]
0x100329344: stur     d0, [x29, #-0xb8]
0x100329348: add      x9, x8, #0x18
0x10032934c: adrp     x16, #0x100329000  ; page 0x100329000
0x100329350: add      x16, x16, #0xa6c  ; ___Block_byref_object_copy_+0x0
0x100329354: pacia    x16, x9
0x100329358: stur     x16, [x29, #-0xb0]
0x10032935c: add      x8, x8, #0x20
0x100329360: adrp     x16, #0x100006000  ; page 0x100006000
0x100329364: add      x16, x16, #0x578  ; ___Block_byref_object_dispose_+0x0
0x100329368: pacia    x16, x8
0x10032936c: stp      x16, xzr, [x29, #-0xa8]
0x100329370: add      x8, sp, #0xf8
0x100329374: stp      xzr, x8, [sp, #0xf8]
0x100329378: str      d0, [sp, #0x108]
0x10032937c: add      x9, x8, #0x18
0x100329380: adrp     x16, #0x100329000  ; page 0x100329000
0x100329384: add      x16, x16, #0xa6c  ; ___Block_byref_object_copy_+0x0
0x100329388: pacia    x16, x9
0x10032938c: str      x16, [sp, #0x110]
0x100329390: add      x8, x8, #0x20
0x100329394: adrp     x16, #0x100006000  ; page 0x100006000
0x100329398: add      x16, x16, #0x578  ; ___Block_byref_object_dispose_+0x0
0x10032939c: pacia    x16, x8
0x1003293a0: stp      x16, xzr, [sp, #0x118]
0x1003293a4: add      x8, sp, #0xd8
0x1003293a8: stp      xzr, x8, [sp, #0xd8]
0x1003293ac: adrp     x8, #0x100353000  ; page 0x100353000
0x1003293b0: ldr      d0, [x8, #0xf40]
0x1003293b4: str      d0, [sp, #0xe8]
0x1003293b8: str      wzr, [sp, #0xf0]
0x1003293bc: mov      x0, x24
0x1003293c0: bl       #0x100352740  ; objc_msgSend$xpcQueue  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0xfc
0x1003293c4: mov      x29, x29
0x1003293c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x104
0x1003293cc: mov      x20, x0
0x1003293d0: bl       #0x10034ec7c  ; __merge_dict_cb.cold.1+0xabc  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x10c
0x1003293d4: mov      x0, x20
0x1003293d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x114
0x1003293dc: cbz      x19, #0x1003297b4
0x1003293e0: adrp     x8, #0x1003fe000  ; page 0x1003fe000
0x1003293e4: add      x0, x8, #0xb98  ; _OBJC_CLASS_$_MACollectionInterface+0x0
0x1003293e8: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x124
0x1003293ec: mov      x21, x0
0x1003293f0: mov      x0, x24
0x1003293f4: bl       #0x1003501c0  ; objc_msgSend$dark  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x130
0x1003293f8: mov      x29, x29
0x1003293fc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x138
0x100329400: mov      x20, x0
0x100329404: mov      x0, x21
0x100329408: mov      x2, x20
0x10032940c: bl       #0x100350b40  ; objc_msgSend$initWithContext:  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x148
0x100329410: mov      x22, x0
0x100329414: mov      x0, x20
0x100329418: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x154
0x10032941c: cbz      x22, #0x1003297ec
0x100329420: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100329424: ldr      x0, [x8, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x100329428: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x164
0x10032942c: mov      x29, x29
0x100329430: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x16c
0x100329434: mov      x23, x0
0x100329438: adrp     x20, #0x1003ec000  ; page 0x1003ec000
0x10032943c: add      x20, x20, #0xbe8  ; cf@"BuildVersion"
0x100329440: mov      x2, x20
0x100329444: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x180
0x100329448: mov      x21, x0
0x10032944c: mov      x0, x23
0x100329450: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x18c
0x100329454: mov      x0, x21
0x100329458: bl       #0x100002480  ; _isNSString+0x0  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x194
0x10032945c: mov      x29, x29
0x100329460: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x19c
0x100329464: mov      x23, x0
0x100329468: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x1a4
0x10032946c: cbz      x23, #0x100329914
0x100329470: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100329474: ldr      x0, [x8, #0x248]  ; -> c@"__TEXT"
0x100329478: ldur     x20, [x29, #-0x90]
0x10032947c: str      xzr, [sp, #0xd0]
0x100329480: add      x5, sp, #0xd0
0x100329484: mov      x2, x19
0x100329488: mov      x3, #0
0x10032948c: mov      x4, #0
0x100329490: bl       #0x100351740  ; objc_msgSend$propertyListWithData:options:format:error:  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x1cc
0x100329494: mov      x29, x29
0x100329498: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x1d4
0x10032949c: mov      x23, x0
0x1003294a0: ldr      x1, [sp, #0xd0]
0x1003294a4: add      x0, x20, #0x28
0x1003294a8: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x1e4
0x1003294ac: mov      x0, x23
0x1003294b0: bl       #0x10033a108  ; _isNSDictionary+0x0  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x1ec
0x1003294b4: mov      x29, x29
0x1003294b8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x1f4
0x1003294bc: mov      x20, x0
0x1003294c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x1fc
0x1003294c4: cbz      x20, #0x100329970
0x1003294c8: bl       #0x1002eca14  ; _is_internal_build+0x0  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x204
0x1003294cc: cbz      w0, #0x100329508
0x1003294d0: mov      x0, x23
0x1003294d4: bl       #0x10033a34c  ; _dictionary_to_xml+0x0  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x210
0x1003294d8: mov      x29, x29
0x1003294dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x218
0x1003294e0: mov      x20, x0
0x1003294e4: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x1003294e8: add      x0, x0, #0xcd  ; c@"-[MobileActivationDaemon handleSessionResponse:withError:]"
0x1003294ec: str      x20, [sp]
0x1003294f0: adrp     x2, #0x1003f7000  ; page 0x1003f7000
0x1003294f4: add      x2, x2, #0x328  ; 0x1003f7328
0x1003294f8: mov      w1, #0
0x1003294fc: bl       #0x1002d7aec  ; _maLog+0x0  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x238
0x100329500: mov      x0, x20
0x100329504: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x240
0x100329508: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032950c: add      x8, x8, #0xb90  ; c@"hX?"
0x100329510: ldr      x2, [x8]  ; -> cf@"HandshakeResponseMessage"
0x100329514: mov      x0, x23
0x100329518: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x254
0x10032951c: mov      x29, x29
0x100329520: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x25c
0x100329524: mov      x26, x0
0x100329528: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032952c: add      x8, x8, #0xb78  ; _kMAServerSessionKey+0x0
0x100329530: ldr      x2, [x8]  ; -> cf@"serverKP"
0x100329534: mov      x0, x23
0x100329538: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x274
0x10032953c: mov      x29, x29
0x100329540: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x27c
0x100329544: mov      x25, x0
0x100329548: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032954c: add      x8, x8, #0xb98  ; _kMASessionSUInfo+0x0
0x100329550: ldr      x2, [x8]  ; -> cf@"SUInfo"
0x100329554: mov      x0, x23
0x100329558: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x294
0x10032955c: mov      x29, x29
0x100329560: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x29c
0x100329564: mov      x27, x0
0x100329568: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032956c: add      x8, x8, #0xba0  ; _kMASessionPCRTReceipt+0x0
0x100329570: ldr      x2, [x8]  ; -> cf@"FDRBlob"
0x100329574: mov      x0, x23
0x100329578: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x2b4
0x10032957c: mov      x29, x29
0x100329580: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x2bc
0x100329584: ldur     x9, [x29, #-0xc0]
0x100329588: ldr      x8, [x9, #0x28]
0x10032958c: str      x0, [x9, #0x28]
0x100329590: mov      x0, x8
0x100329594: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x2d0
0x100329598: mov      x0, x26
0x10032959c: bl       #0x10033a1f0  ; _isNSData+0x0  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x2d8
0x1003295a0: mov      x29, x29
0x1003295a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x2e0
0x1003295a8: mov      x28, x0
0x1003295ac: cbz      x0, #0x1003299e0
0x1003295b0: mov      x0, x25
0x1003295b4: bl       #0x10033a1f0  ; _isNSData+0x0  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x2f0
0x1003295b8: mov      x29, x29
0x1003295bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x2f8
0x1003295c0: mov      x20, x0
0x1003295c4: cbz      x0, #0x1003299d8
0x1003295c8: mov      x0, x27
0x1003295cc: bl       #0x10033a1f0  ; _isNSData+0x0  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x308
0x1003295d0: mov      x29, x29
0x1003295d4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x310
0x1003295d8: cbz      x0, #0x1003299d0
0x1003295dc: ldur     x8, [x29, #-0xc0]
0x1003295e0: str      x0, [sp, #0x18]
0x1003295e4: ldr      x0, [x8, #0x28]
0x1003295e8: bl       #0x10033a1f0  ; _isNSData+0x0  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x324
0x1003295ec: mov      x29, x29
0x1003295f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x32c
0x1003295f4: str      x0, [sp, #0x10]
0x1003295f8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x334
0x1003295fc: ldr      x0, [sp, #0x18]
0x100329600: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x33c
0x100329604: mov      x0, x20
0x100329608: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x344
0x10032960c: mov      x0, x28
0x100329610: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x34c
0x100329614: ldr      x8, [sp, #0x10]
0x100329618: cbz      x8, #0x1003299e0
0x10032961c: mov      x0, x24
0x100329620: bl       #0x100352740  ; objc_msgSend$xpcQueue  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x35c
0x100329624: mov      x29, x29
0x100329628: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x364
0x10032962c: mov      x28, x0
0x100329630: add      x8, sp, #0x70
0x100329634: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x100329638: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10032963c: mov      x17, x8
0x100329640: movk     x17, #0x6ae1, lsl #48
0x100329644: pacda    x16, x17
0x100329648: str      x16, [sp, #0x70]
0x10032964c: adrp     x9, #0x100353000  ; page 0x100353000
0x100329650: ldr      d8, [x9, #0x8a0]
0x100329654: str      d8, [sp, #0x78]
0x100329658: add      x8, x8, #0x10
0x10032965c: adrp     x16, #0x100329000  ; page 0x100329000
0x100329660: add      x16, x16, #0xa7c  ; ___58-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke+0x0
0x100329664: pacia    x16, x8
0x100329668: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x10032966c: add      x8, x8, #0x218  ; ___block_descriptor_96_e8_32s40s48s56s64r72r80r88r_e5_v8?0l+0x0
0x100329670: stp      x16, x8, [sp, #0x80]
0x100329674: add      x8, sp, #0xf8
0x100329678: sub      x9, x29, #0xc8
0x10032967c: stp      x8, x9, [sp, #0xb0]
0x100329680: sub      x8, x29, #0x98
0x100329684: str      x8, [sp, #0xc0]
0x100329688: mov      x0, x22
0x10032968c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x3c8
0x100329690: mov      x22, x0
0x100329694: str      x0, [sp, #0x90]
0x100329698: mov      x0, x27
0x10032969c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x3d8
0x1003296a0: mov      x27, x0
0x1003296a4: stp      x0, x24, [sp, #0x98]
0x1003296a8: add      x8, sp, #0xd8
0x1003296ac: str      x8, [sp, #0xc8]
0x1003296b0: mov      x0, x21
0x1003296b4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x3f0
0x1003296b8: mov      x21, x0
0x1003296bc: str      x0, [sp, #0xa8]
0x1003296c0: add      x1, sp, #0x70
0x1003296c4: mov      x0, x28
0x1003296c8: bl       #0x10034ed4c  ; __merge_dict_cb.cold.1+0xb8c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x404
0x1003296cc: mov      x0, x28
0x1003296d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x40c
0x1003296d4: ldr      x0, [sp, #0xa8]
0x1003296d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x414
0x1003296dc: ldr      x0, [sp, #0x98]
0x1003296e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x41c
0x1003296e4: ldr      x0, [sp, #0x90]
0x1003296e8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x424
0x1003296ec: ldur     x8, [x29, #-0x90]
0x1003296f0: ldr      x8, [x8, #0x28]
0x1003296f4: cbnz     x8, #0x100329a28
0x1003296f8: mov      x0, x24
0x1003296fc: bl       #0x100351a60  ; objc_msgSend$sessionQueue  ; -[MobileActivationDaemon handleSessionResponse:withError:]+0x438