0x100325284: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100325288: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032528c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100325290: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100325294: add      x0, x0, #0xfd8  ; c@"verify_activation_record"
0x100325298: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x10032529c: add      x5, x5, #0x2a8  ; cf@"Failed to retrieve account token."
0x1003252a0: mov      w1, #0x197
0x1003252a4: mov      x3, #-1
0x1003252a8: mov      x4, x19
0x1003252ac: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record+0x244
0x1003252b0: mov      x29, x29
0x1003252b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x24c
0x1003252b8: mov      x28, x0
0x1003252bc: mov      x0, x19
0x1003252c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x258
0x1003252c4: stp      xzr, xzr, [sp, #0x50]
0x1003252c8: stp      xzr, xzr, [sp, #0x68]
0x1003252cc: mov      x20, #0
0x1003252d0: mov      x22, #0
0x1003252d4: mov      x27, #0
0x1003252d8: str      xzr, [sp, #0x48]
0x1003252dc: mov      x24, #0
0x1003252e0: mov      x25, #0
0x1003252e4: mov      w19, #3
0x1003252e8: b        #0x100325598
0x1003252ec: str      xzr, [sp, #0x58]
0x1003252f0: adrp     x28, #0x1003fb000  ; page 0x1003fb000
0x1003252f4: ldr      x0, [x28, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1003252f8: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_activation_record+0x290
0x1003252fc: mov      x29, x29
0x100325300: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x298
0x100325304: mov      x24, x0
0x100325308: adrp     x25, #0x1003ed000  ; page 0x1003ed000
0x10032530c: add      x25, x25, #0x5c8  ; cf@"SerialNumber"
0x100325310: mov      x2, x25
0x100325314: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_activation_record+0x2ac
0x100325318: mov      x20, x0
0x10032531c: mov      x0, x24
0x100325320: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x2b8
0x100325324: ldr      x0, [x28, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x100325328: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_activation_record+0x2c0
0x10032532c: mov      x29, x29
0x100325330: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x2c8
0x100325334: mov      x24, x0
0x100325338: adrp     x27, #0x1003ed000  ; page 0x1003ed000
0x10032533c: add      x27, x27, #0x608  ; cf@"UniqueDeviceID"
0x100325340: mov      x2, x27
0x100325344: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_activation_record+0x2dc
0x100325348: mov      x22, x0
0x10032534c: mov      x0, x24
0x100325350: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x2e8
0x100325354: mov      x0, x23
0x100325358: mov      x2, x19
0x10032535c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x2f4
0x100325360: mov      x29, x29
0x100325364: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x2fc
0x100325368: str      x0, [sp, #0x28]
0x10032536c: mov      x0, x23
0x100325370: mov      x2, x25
0x100325374: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x30c
0x100325378: mov      x29, x29
0x10032537c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x314
0x100325380: mov      x19, x0
0x100325384: mov      x0, x23
0x100325388: mov      x2, x27
0x10032538c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x324
0x100325390: mov      x29, x29
0x100325394: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x32c
0x100325398: str      x0, [sp, #0x70]
0x10032539c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1003253a0: add      x2, x2, #0x648  ; cf@"MobileEquipmentIdentifier"
0x1003253a4: mov      x0, x23
0x1003253a8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x340
0x1003253ac: mov      x29, x29
0x1003253b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x348
0x1003253b4: str      x0, [sp, #0x20]
0x1003253b8: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1003253bc: add      x2, x2, #0x48  ; cf@"InternationalMobileEquipmentIdentity"
0x1003253c0: mov      x0, x23
0x1003253c4: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x35c
0x1003253c8: mov      x29, x29
0x1003253cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x364
0x1003253d0: str      x0, [sp, #0x30]
0x1003253d4: str      x20, [sp, #0x68]
0x1003253d8: mov      x0, x20
0x1003253dc: bl       #0x100002480  ; _isNSString+0x0  ; _verify_activation_record+0x374
0x1003253e0: mov      x29, x29
0x1003253e4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x37c
0x1003253e8: mov      x24, x0
0x1003253ec: str      x19, [sp, #0x48]
0x1003253f0: cbz      x0, #0x100325430
0x1003253f4: mov      x0, x19
0x1003253f8: bl       #0x100002480  ; _isNSString+0x0  ; _verify_activation_record+0x390
0x1003253fc: mov      x29, x29
0x100325400: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x398
0x100325404: mov      x25, x0
0x100325408: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x3a0
0x10032540c: mov      x0, x24
0x100325410: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x3a8
0x100325414: cbz      x25, #0x10032542c
0x100325418: ldr      x0, [sp, #0x68]
0x10032541c: mov      x2, x19
0x100325420: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_activation_record+0x3b8
0x100325424: mov      x24, x0
0x100325428: b        #0x100325430
0x10032542c: mov      w24, #0
0x100325430: mov      x20, x22
0x100325434: mov      x0, x22
0x100325438: bl       #0x100002480  ; _isNSString+0x0  ; _verify_activation_record+0x3d0
0x10032543c: mov      x29, x29
0x100325440: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x3d8
0x100325444: cbz      x0, #0x100325544
0x100325448: mov      x25, x0
0x10032544c: ldr      x0, [sp, #0x70]
0x100325450: bl       #0x100002480  ; _isNSString+0x0  ; _verify_activation_record+0x3e8
0x100325454: mov      x29, x29
0x100325458: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x3f0
0x10032545c: mov      x27, x0
0x100325460: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x3f8
0x100325464: mov      x0, x25
0x100325468: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x400
0x10032546c: cbz      x27, #0x100325544
0x100325470: mov      x0, x20
0x100325474: ldr      x2, [sp, #0x70]
0x100325478: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_activation_record+0x410
0x10032547c: and      w8, w24, w0
0x100325480: tbz      w8, #0, #0x100325544
0x100325484: cbz      w26, #0x100325654
0x100325488: ldr      x0, [x28, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x10032548c: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_activation_record+0x424
0x100325490: mov      x29, x29
0x100325494: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x42c
0x100325498: mov      x22, x0
0x10032549c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1003254a0: add      x2, x2, #0x648  ; cf@"MobileEquipmentIdentifier"
0x1003254a4: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_activation_record+0x43c
0x1003254a8: str      x0, [sp, #0x38]
0x1003254ac: mov      x0, x22
0x1003254b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x448
0x1003254b4: ldr      x0, [x28, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1003254b8: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_activation_record+0x450
0x1003254bc: mov      x29, x29
0x1003254c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x458
0x1003254c4: mov      x22, x0
0x1003254c8: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1003254cc: add      x2, x2, #0x48  ; cf@"InternationalMobileEquipmentIdentity"
0x1003254d0: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_activation_record+0x468
0x1003254d4: mov      x24, x0
0x1003254d8: mov      x0, x22
0x1003254dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x474
0x1003254e0: ldr      x19, [sp, #0x30]
0x1003254e4: orr      x8, x24, x19
0x1003254e8: str      x24, [sp, #0x50]
0x1003254ec: cbz      x8, #0x100325664
0x1003254f0: mov      x0, x24
0x1003254f4: bl       #0x100002480  ; _isNSString+0x0  ; _verify_activation_record+0x48c
0x1003254f8: mov      x29, x29
0x1003254fc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x494
0x100325500: ldp      x24, x27, [sp, #0x20]
0x100325504: cbz      x0, #0x100325670
0x100325508: mov      x22, x0
0x10032550c: mov      x0, x19
0x100325510: bl       #0x100002480  ; _isNSString+0x0  ; _verify_activation_record+0x4a8
0x100325514: mov      x29, x29
0x100325518: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x4b0
0x10032551c: mov      x25, x0
0x100325520: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x4b8
0x100325524: mov      x0, x22
0x100325528: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x4c0
0x10032552c: cbz      x25, #0x100325670
0x100325530: ldr      x0, [sp, #0x50]
0x100325534: mov      x2, x19
0x100325538: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_activation_record+0x4d0
0x10032553c: mov      x19, x0
0x100325540: b        #0x100325674
0x100325544: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100325548: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032554c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100325550: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100325554: add      x0, x0, #0xfd8  ; c@"verify_activation_record"
0x100325558: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x10032555c: add      x5, x5, #0x568  ; cf@"Invalid Serial/UDID."
0x100325560: mov      w1, #0x1ba
0x100325564: mov      x3, #-1
0x100325568: mov      x4, #0
0x10032556c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record+0x504
0x100325570: mov      x29, x29
0x100325574: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x50c
0x100325578: mov      x28, x0
0x10032557c: ldr      x0, [sp, #0x18]
0x100325580: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x518
0x100325584: mov      x22, #0
0x100325588: str      xzr, [sp, #0x50]
0x10032558c: mov      w19, #4
0x100325590: ldp      x24, x27, [sp, #0x20]
0x100325594: ldr      x25, [sp, #0x30]
0x100325598: ldr      x8, [sp, #0x40]
0x10032559c: cbz      x8, #0x1003255b8
0x1003255a0: mov      x0, x28
0x1003255a4: str      x22, [sp, #0x38]
0x1003255a8: mov      x26, x8
0x1003255ac: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _verify_activation_record+0x544
0x1003255b0: str      x28, [x26]
0x1003255b4: ldr      x22, [sp, #0x38]
0x1003255b8: mov      x0, x25
0x1003255bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x554
0x1003255c0: mov      x0, x24
0x1003255c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x55c
0x1003255c8: ldr      x0, [sp, #0x70]
0x1003255cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x564
0x1003255d0: ldr      x0, [sp, #0x48]
0x1003255d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x56c
0x1003255d8: mov      x0, x27
0x1003255dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x574
0x1003255e0: ldr      x0, [sp, #0x50]
0x1003255e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x57c
0x1003255e8: mov      x0, x22
0x1003255ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x584
0x1003255f0: mov      x0, x20
0x1003255f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x58c
0x1003255f8: ldr      x0, [sp, #0x68]
0x1003255fc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x594
0x100325600: ldr      x0, [sp, #0x58]
0x100325604: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x59c
0x100325608: mov      x0, x23
0x10032560c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x5a4
0x100325610: mov      x0, x28
0x100325614: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x5ac
0x100325618: mov      x0, x21
0x10032561c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x5b4
0x100325620: ldur     x0, [x29, #-0x68]
0x100325624: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x5bc
0x100325628: ldr      x0, [sp, #0x60]
0x10032562c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x5c4
0x100325630: mov      x0, x19
0x100325634: ldp      x29, x30, [sp, #0xe0]
0x100325638: ldp      x20, x19, [sp, #0xd0]
0x10032563c: ldp      x22, x21, [sp, #0xc0]
0x100325640: ldp      x24, x23, [sp, #0xb0]
0x100325644: ldp      x26, x25, [sp, #0xa0]
0x100325648: ldp      x28, x27, [sp, #0x90]
0x10032564c: add      sp, sp, #0xf0
0x100325650: retab    
0x100325654: str      xzr, [sp, #0x38]
0x100325658: str      xzr, [sp, #0x50]
0x10032565c: ldp      x24, x27, [sp, #0x20]
0x100325660: b        #0x1003256e0
0x100325664: mov      w19, #1
0x100325668: ldp      x24, x27, [sp, #0x20]
0x10032566c: b        #0x100325674
0x100325670: mov      w19, #0
0x100325674: ldr      x0, [sp, #0x38]
0x100325678: orr      x8, x0, x24
0x10032567c: cbz      x8, #0x1003256cc
0x100325680: bl       #0x100002480  ; _isNSString+0x0  ; _verify_activation_record+0x618
0x100325684: mov      x29, x29
0x100325688: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x620
0x10032568c: mov      x25, x0
0x100325690: cbz      x0, #0x1003256d0
0x100325694: mov      x0, x24
0x100325698: bl       #0x100002480  ; _isNSString+0x0  ; _verify_activation_record+0x630
0x10032569c: mov      x29, x29
0x1003256a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x638
0x1003256a4: mov      x22, x0
0x1003256a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x640
0x1003256ac: mov      x0, x25
0x1003256b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x648
0x1003256b4: cbz      x22, #0x100325818
0x1003256b8: ldr      x0, [sp, #0x38]
0x1003256bc: mov      x2, x24
0x1003256c0: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_activation_record+0x658
0x1003256c4: mov      x25, x0
0x1003256c8: b        #0x1003256d0
0x1003256cc: mov      w25, #1
0x1003256d0: ldr      w8, [sp, #0x14]
0x1003256d4: tbz      w8, #0, #0x100325768
0x1003256d8: and      w8, w19, w25
0x1003256dc: tbz      w8, #0, #0x1003257c8
0x1003256e0: ldr      x25, [sp, #0x30]
0x1003256e4: ldr      x22, [sp, #0x18]
0x1003256e8: stur     x22, [x29, #-0x60]
0x1003256ec: sub      x3, x29, #0x60
0x1003256f0: ldr      x0, [sp, #0x60]
0x1003256f4: ldur     x1, [x29, #-0x68]
0x1003256f8: mov      x2, x21
0x1003256fc: bl       #0x100324014  ; _verify_activation_record_certificates+0x0  ; _verify_activation_record+0x694
0x100325700: mov      x19, x0
0x100325704: ldur     x0, [x29, #-0x60]
0x100325708: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record+0x6a0
0x10032570c: mov      x28, x0
0x100325710: mov      x0, x22
0x100325714: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x6ac
0x100325718: cmp      x19, #3
0x10032571c: b.lo     #0x1003255b4