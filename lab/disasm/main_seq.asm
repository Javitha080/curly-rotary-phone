0x10033b220: stp      x28, x27, [sp, #-0x60]!
0x10033b224: stp      x26, x25, [sp, #0x10]
0x10033b228: stp      x24, x23, [sp, #0x20]
0x10033b22c: stp      x22, x21, [sp, #0x30]
0x10033b230: stp      x20, x19, [sp, #0x40]
0x10033b234: stp      x29, x30, [sp, #0x50]
0x10033b238: add      x29, sp, #0x50
0x10033b23c: sub      sp, sp, #0x6d0
0x10033b240: add      x24, sp, #0xf0
0x10033b244: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033b248: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10033b24c: ldr      x8, [x8]
0x10033b250: stur     x8, [x29, #-0x68]
0x10033b254: bl       #0x10034ef4c  ; __merge_dict_cb.cold.1+0xd8c  ; _main+0x38
0x10033b258: mov      x19, x0
0x10033b25c: str      xzr, [sp, #0x180]
0x10033b260: movi     v0.2d, #0000000000000000
0x10033b264: stp      q0, q0, [x24, #0x70]
0x10033b268: stp      q0, q0, [x24, #0x50]
0x10033b26c: str      xzr, [sp, #0x138]
0x10033b270: add      x0, sp, #0x298
0x10033b274: mov      w1, #0x400
0x10033b278: bl       #0x10034e8ac  ; __merge_dict_cb.cold.1+0x6ec  ; _main+0x5c
0x10033b27c: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033b280: add      x0, x0, #0xb6f  ; c@"com.apple.mobileactivationd.startup"
0x10033b284: bl       #0x10034f13c  ; __merge_dict_cb.cold.1+0xf7c  ; _main+0x68
0x10033b288: mov      x20, x0
0x10033b28c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033b290: ldr      x0, [x8, #0x218]  ; -> c@"hlist"
0x10033b294: mov      w2, #0
0x10033b298: bl       #0x10034f680  ; objc_msgSend$_setFileNameLocalizationEnabled:  ; _main+0x7c
0x10033b29c: mov      w0, #9
0x10033b2a0: mov      w1, #0
0x10033b2a4: mov      w2, #1
0x10033b2a8: bl       #0x10034f21c  ; __merge_dict_cb.cold.1+0x105c  ; _main+0x8c
0x10033b2ac: cbnz     w0, #0x10033c710
0x10033b2b0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033b2b4: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x10033b2b8: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x10033b2bc: str      x0, [sp, #0x88]
0x10033b2c0: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _main+0xa4
0x10033b2c4: bl       #0x10034e88c  ; __merge_dict_cb.cold.1+0x6cc  ; _main+0xa8
0x10033b2c8: tbz      w0, #0, #0x10033c714
0x10033b2cc: mov      w0, #0x1e
0x10033b2d0: mov      w1, #1
0x10033b2d4: bl       #0x10034f22c  ; __merge_dict_cb.cold.1+0x106c  ; _main+0xb8
0x10033b2d8: bl       #0x100311710  ; _copy_system_container_path+0x0  ; _main+0xbc
0x10033b2dc: mov      x29, x29
0x10033b2e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xc4
0x10033b2e4: mov      x21, x0
0x10033b2e8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033b2ec: add      x8, x8, #0xcc0  ; _kMARegulatoryImagesContainerID+0x0
0x10033b2f0: ldr      x0, [x8]  ; -> cf@"systemgroup.com.apple.regulatory_images"
0x10033b2f4: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _main+0xd8
0x10033b2f8: bl       #0x1003117c8  ; _copy_group_container_path+0x0  ; _main+0xdc
0x10033b2fc: mov      x29, x29
0x10033b300: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xe4
0x10033b304: mov      x22, x0
0x10033b308: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033b30c: add      x8, x8, #0xcd0  ; c@"(]?"
0x10033b310: ldr      x0, [x8]  ; -> cf@"systemgroup.com.apple.pisco.suinfo"
0x10033b314: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _main+0xf8
0x10033b318: bl       #0x1003117c8  ; _copy_group_container_path+0x0  ; _main+0xfc
0x10033b31c: mov      x29, x29
0x10033b320: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x104
0x10033b324: mov      x23, x0
0x10033b328: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033b32c: add      x8, x8, #0xcc8  ; _kMAMobileActivationGroupContainerID+0x0
0x10033b330: ldr      x0, [x8]  ; -> cf@"systemgroup.com.apple.mobileactivationd"
0x10033b334: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _main+0x118
0x10033b338: bl       #0x1003117c8  ; _copy_group_container_path+0x0  ; _main+0x11c
0x10033b33c: mov      x29, x29
0x10033b340: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x124
0x10033b344: cbz      x21, #0x10033c718
0x10033b348: cbz      x22, #0x10033c718
0x10033b34c: cbz      x23, #0x10033c718
0x10033b350: cbz      x0, #0x10033c718
0x10033b354: stp      x20, x19, [sp, #0x60]
0x10033b358: stp      x22, x21, [sp, #0x78]
0x10033b35c: str      x21, [sp, #0x278]
0x10033b360: str      x22, [sp, #0x280]
0x10033b364: stp      x0, x23, [sp, #0x50]
0x10033b368: str      x23, [sp, #0x288]
0x10033b36c: str      x0, [sp, #0x290]
0x10033b370: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033b374: ldr      x0, [x8, #0x118]  ; -> __mh_execute_header+0x18a
0x10033b378: add      x2, sp, #0x278
0x10033b37c: mov      w3, #4
0x10033b380: bl       #0x10034f9c0  ; objc_msgSend$arrayWithObjects:count:  ; _main+0x164
0x10033b384: mov      x29, x29
0x10033b388: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x16c
0x10033b38c: movi     v0.2d, #0000000000000000
0x10033b390: stp      q0, q0, [sp, #0xf0]
0x10033b394: str      q0, [sp, #0x110]
0x10033b398: str      q0, [x24, #0x30]
0x10033b39c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x180
0x10033b3a0: add      x2, sp, #0xf0
0x10033b3a4: add      x3, sp, #0x1f8
0x10033b3a8: str      x0, [sp, #0x90]
0x10033b3ac: mov      w4, #0x10
0x10033b3b0: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _main+0x194
0x10033b3b4: cbz      x0, #0x10033b50c
0x10033b3b8: mov      x20, x0
0x10033b3bc: mov      x28, #0
0x10033b3c0: mov      x19, #0
0x10033b3c4: mov      x25, #0
0x10033b3c8: ldr      x8, [sp, #0x100]
0x10033b3cc: ldr      x26, [x8]  ; -> __mh_execute_header+0x16b
0x10033b3d0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033b3d4: ldr      x8, [x8, #0x108]  ; -> __mh_execute_header+0x188
0x10033b3d8: ldr      x21, [x8]  ; -> __mh_execute_header+0x0
0x10033b3dc: adrp     x22, #0x1003fb000  ; page 0x1003fb000
0x10033b3e0: mov      x27, #0
0x10033b3e4: mov      x23, x25
0x10033b3e8: ldr      x8, [sp, #0x100]
0x10033b3ec: ldr      x8, [x8]  ; -> __mh_execute_header+0x0
0x10033b3f0: cmp      x8, x26
0x10033b3f4: b.eq     #0x10033b400
0x10033b3f8: ldr      x0, [sp, #0x90]
0x10033b3fc: bl       #0x10034ef8c  ; __merge_dict_cb.cold.1+0xdcc  ; _main+0x1e0
0x10033b400: ldr      x8, [sp, #0xf8]
0x10033b404: ldr      x2, [x8, x27, lsl #3]
0x10033b408: ldr      x0, [x22, #0x178]  ; -> __mh_execute_header+0x196
0x10033b40c: bl       #0x1003506e0  ; objc_msgSend$fileURLWithPath:  ; _main+0x1f0
0x10033b410: mov      x29, x29
0x10033b414: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x1f8
0x10033b418: mov      x24, x0
0x10033b41c: mov      x0, x28
0x10033b420: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x204
0x10033b424: stp      xzr, xzr, [sp, #0xe0]
0x10033b428: add      x2, sp, #0xe8
0x10033b42c: add      x4, sp, #0xe0
0x10033b430: mov      x0, x24
0x10033b434: mov      x3, x21
0x10033b438: bl       #0x100350860  ; objc_msgSend$getResourceValue:forKey:error:  ; _main+0x21c
0x10033b43c: mov      x28, x0
0x10033b440: ldr      x0, [sp, #0xe8]
0x10033b444: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x228
0x10033b448: mov      x25, x0
0x10033b44c: mov      x0, x23
0x10033b450: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x234
0x10033b454: ldr      x0, [sp, #0xe0]
0x10033b458: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x23c
0x10033b45c: mov      x23, x0
0x10033b460: mov      x0, x19
0x10033b464: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x248
0x10033b468: tbz      w28, #0, #0x10033c6f8
0x10033b46c: mov      x28, x24
0x10033b470: mov      x0, x25
0x10033b474: bl       #0x10000240c  ; _isNSNumber+0x0  ; _main+0x258
0x10033b478: mov      x29, x29
0x10033b47c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x260
0x10033b480: cbz      x0, #0x10033b4a8
0x10033b484: mov      x19, x0
0x10033b488: mov      x0, x25
0x10033b48c: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _main+0x270
0x10033b490: mov      x24, x0
0x10033b494: mov      x0, x19
0x10033b498: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x27c
0x10033b49c: tbz      w24, #0, #0x10033b4a8
0x10033b4a0: mov      x19, x23
0x10033b4a4: b        #0x10033b4e0
0x10033b4a8: str      x23, [sp, #0xd8]
0x10033b4ac: add      x4, sp, #0xd8
0x10033b4b0: mov      x0, x28
0x10033b4b4: adrp     x2, #0x1003fb000  ; page 0x1003fb000
0x10033b4b8: ldr      x2, [x2, #0x198]  ; -> __mh_execute_header+0x19a
0x10033b4bc: mov      x3, x21
0x10033b4c0: bl       #0x100351f20  ; objc_msgSend$setResourceValue:forKey:error:  ; _main+0x2a4
0x10033b4c4: mov      x24, x0
0x10033b4c8: ldr      x0, [sp, #0xd8]
0x10033b4cc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x2b0
0x10033b4d0: mov      x19, x0
0x10033b4d4: mov      x0, x23
0x10033b4d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x2bc
0x10033b4dc: tbz      w24, #0, #0x10033c708
0x10033b4e0: add      x27, x27, #1  ; 0x1
0x10033b4e4: subs     x20, x20, #1
0x10033b4e8: b.ne     #0x10033b3e4
0x10033b4ec: add      x2, sp, #0xf0
0x10033b4f0: add      x3, sp, #0x1f8
0x10033b4f4: ldr      x0, [sp, #0x90]
0x10033b4f8: mov      w4, #0x10
0x10033b4fc: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _main+0x2e0
0x10033b500: mov      x20, x0
0x10033b504: cbnz     x0, #0x10033b3e0
0x10033b508: b        #0x10033b518
0x10033b50c: mov      x28, #0
0x10033b510: mov      x19, #0
0x10033b514: mov      x25, #0
0x10033b518: str      x25, [sp, #0x48]
0x10033b51c: ldr      x0, [sp, #0x90]
0x10033b520: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x304
0x10033b524: bl       #0x10034edfc  ; __merge_dict_cb.cold.1+0xc3c  ; _main+0x308
0x10033b528: add      x1, sp, #0x140
0x10033b52c: add      x2, sp, #0x298
0x10033b530: add      x4, sp, #0x138
0x10033b534: mov      w3, #0x400
0x10033b538: bl       #0x10034edec  ; __merge_dict_cb.cold.1+0xc2c  ; _main+0x31c
0x10033b53c: cbnz     w0, #0x10033c71c
0x10033b540: ldr      x8, [sp, #0x138]
0x10033b544: cbz      x8, #0x10033c71c
0x10033b548: adrp     x20, #0x1003c2000  ; page 0x1003c2000
0x10033b54c: add      x20, x20, #0xb93  ; c@"main"
0x10033b550: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b554: add      x2, x2, #0x5a8  ; cf@"____________________ Mobile Activation Startup _____________________"
0x10033b558: mov      x0, x20
0x10033b55c: mov      w1, #0
0x10033b560: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x344
0x10033b564: adrp     x25, #0x1003fb000  ; page 0x1003fb000
0x10033b568: ldr      x0, [x25, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x10033b56c: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _main+0x350
0x10033b570: mov      x29, x29
0x10033b574: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x358
0x10033b578: mov      x21, x0
0x10033b57c: adrp     x2, #0x1003ec000  ; page 0x1003ec000
0x10033b580: add      x2, x2, #0xbe8  ; cf@"BuildVersion"
0x10033b584: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _main+0x368
0x10033b588: mov      x22, x0
0x10033b58c: str      x0, [sp]
0x10033b590: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b594: add      x2, x2, #0x5c8  ; cf@"build_version: %@"
0x10033b598: mov      x0, x20
0x10033b59c: mov      w1, #0
0x10033b5a0: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x384
0x10033b5a4: mov      x0, x22
0x10033b5a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x38c
0x10033b5ac: mov      x0, x21
0x10033b5b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x394
0x10033b5b4: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _main+0x398
0x10033b5b8: adrp     x23, #0x1003c2000  ; page 0x1003c2000
0x10033b5bc: add      x23, x23, #0xd27  ; c@"false"
0x10033b5c0: adrp     x24, #0x1003c2000  ; page 0x1003c2000
0x10033b5c4: add      x24, x24, #0xd22  ; c@"true"
0x10033b5c8: cmp      w0, #0
0x10033b5cc: csel     x8, x24, x23, ne
0x10033b5d0: str      x8, [sp]
0x10033b5d4: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b5d8: add      x2, x2, #0x5e8  ; cf@"internal_build: %s"
0x10033b5dc: mov      x0, x20
0x10033b5e0: mov      w1, #0
0x10033b5e4: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x3c8
0x10033b5e8: ldr      x8, [sp, #0x138]
0x10033b5ec: ldr      w8, [x8, #0x10]
0x10033b5f0: str      x8, [sp]
0x10033b5f4: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b5f8: add      x2, x2, #0x608  ; cf@"uid: %d"
0x10033b5fc: mov      x0, x20
0x10033b600: mov      w1, #0
0x10033b604: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x3e8
0x10033b608: ldr      x8, [sp, #0x138]
0x10033b60c: ldr      x8, [x8]
0x10033b610: str      x8, [sp]
0x10033b614: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b618: add      x2, x2, #0x628  ; cf@"user_name: %s"
0x10033b61c: mov      x0, x20
0x10033b620: mov      w1, #0
0x10033b624: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x408
0x10033b628: ldr      x8, [sp, #0x80]
0x10033b62c: str      x8, [sp]
0x10033b630: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b634: add      x2, x2, #0x648  ; cf@"system_container_path: %@"
0x10033b638: mov      x0, x20
0x10033b63c: mov      w1, #0
0x10033b640: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x424
0x10033b644: ldr      x8, [sp, #0x78]
0x10033b648: str      x8, [sp]
0x10033b64c: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b650: add      x2, x2, #0x668  ; cf@"regulatory_images_path: %@"
0x10033b654: mov      x0, x20
0x10033b658: mov      w1, #0
0x10033b65c: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x440
0x10033b660: ldr      x0, [x25, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x10033b664: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _main+0x448
0x10033b668: mov      x29, x29
0x10033b66c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x450
0x10033b670: mov      x21, x0
0x10033b674: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x10033b678: add      x2, x2, #0xbe8  ; cf@"HWModelStr"
0x10033b67c: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _main+0x460
0x10033b680: mov      x22, x0
0x10033b684: str      x0, [sp]
0x10033b688: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b68c: add      x2, x2, #0x688  ; cf@"hardware_model: %@"
0x10033b690: mov      x0, x20
0x10033b694: mov      w1, #0
0x10033b698: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x47c
0x10033b69c: mov      x0, x22
0x10033b6a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x484
0x10033b6a4: mov      x0, x21
0x10033b6a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x48c
0x10033b6ac: bl       #0x1002ec804  ; _get_device_type+0x0  ; _main+0x490
0x10033b6b0: mov      x29, x29
0x10033b6b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x498
0x10033b6b8: mov      x21, x0
0x10033b6bc: str      x0, [sp]
0x10033b6c0: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b6c4: add      x2, x2, #0x6a8  ; cf@"product_type: %@"
0x10033b6c8: mov      x0, x20
0x10033b6cc: mov      w1, #0
0x10033b6d0: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x4b4
0x10033b6d4: mov      x0, x21
0x10033b6d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x4bc
0x10033b6dc: bl       #0x1002ecaec  ; _get_device_class+0x0  ; _main+0x4c0
0x10033b6e0: mov      x29, x29
0x10033b6e4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x4c8
0x10033b6e8: mov      x21, x0
0x10033b6ec: str      x0, [sp]
0x10033b6f0: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b6f4: add      x2, x2, #0x6c8  ; cf@"device_class: %@"
0x10033b6f8: mov      x0, x20
0x10033b6fc: mov      w1, #0
0x10033b700: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x4e4
0x10033b704: mov      x0, x21
0x10033b708: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x4ec
0x10033b70c: bl       #0x1002ec93c  ; _is_product_cellular+0x0  ; _main+0x4f0
0x10033b710: cmp      w0, #0
0x10033b714: csel     x8, x24, x23, ne
0x10033b718: str      x8, [sp]
0x10033b71c: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b720: add      x2, x2, #0x6e8  ; cf@"has_baseband: %s"
0x10033b724: mov      x0, x20
0x10033b728: mov      w1, #0
0x10033b72c: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x510
0x10033b730: bl       #0x1002ec654  ; _use_hactivation+0x0  ; _main+0x514
0x10033b734: cmp      w0, #0
0x10033b738: csel     x8, x24, x23, ne
0x10033b73c: str      x8, [sp]
0x10033b740: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b744: add      x2, x2, #0x708  ; cf@"should_hactivate: %s"
0x10033b748: mov      x0, x20
0x10033b74c: mov      w1, #0
0x10033b750: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x534
0x10033b754: bl       #0x1002ec7bc  ; _is_product_fpga+0x0  ; _main+0x538
0x10033b758: cmp      w0, #0
0x10033b75c: csel     x8, x24, x23, ne
0x10033b760: str      x8, [sp]
0x10033b764: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b768: add      x2, x2, #0x728  ; cf@"is_fpga: %s"
0x10033b76c: mov      x0, x20
0x10033b770: mov      w1, #0
0x10033b774: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x558
0x10033b778: bl       #0x1002ec72c  ; _is_devfused_undemoted+0x0  ; _main+0x55c
0x10033b77c: cmp      w0, #0
0x10033b780: csel     x8, x24, x23, ne
0x10033b784: str      x8, [sp]
0x10033b788: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b78c: add      x2, x2, #0x748  ; cf@"is_devfused_undemoted: %s"
0x10033b790: mov      x0, x20
0x10033b794: mov      w1, #0
0x10033b798: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x57c
0x10033b79c: bl       #0x1002ec6e4  ; _is_prodfused_demoted+0x0  ; _main+0x580
0x10033b7a0: cmp      w0, #0
0x10033b7a4: csel     x8, x24, x23, ne
0x10033b7a8: str      x8, [sp]
0x10033b7ac: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b7b0: add      x2, x2, #0x768  ; cf@"is_prodfused_demoted: %s"
0x10033b7b4: mov      x0, x20
0x10033b7b8: mov      w1, #0
0x10033b7bc: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x5a0
0x10033b7c0: bl       #0x1002ecba4  ; _copy_soc_generation+0x0  ; _main+0x5a4
0x10033b7c4: mov      x29, x29
0x10033b7c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x5ac
0x10033b7cc: mov      x21, x0
0x10033b7d0: str      x0, [sp]
0x10033b7d4: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b7d8: add      x2, x2, #0x788  ; cf@"soc_generation: %@"
0x10033b7dc: mov      x0, x20
0x10033b7e0: mov      w1, #0
0x10033b7e4: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x5c8
0x10033b7e8: mov      x0, x21
0x10033b7ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x5d0
0x10033b7f0: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b7f4: add      x2, x2, #0x7a8  ; cf@"____________________________________________________________________"
0x10033b7f8: mov      x0, x20
0x10033b7fc: mov      w1, #0
0x10033b800: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x5e4
0x10033b804: bl       #0x100005e00  ; _copyMobileActivationSerialQueue+0x0  ; _main+0x5e8
0x10033b808: mov      x29, x29
0x10033b80c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x5f0
0x10033b810: cbz      x0, #0x10033c724
0x10033b814: mov      x26, x0
0x10033b818: adrp     x8, #0x1003fe000  ; page 0x1003fe000
0x10033b81c: add      x0, x8, #0xb48  ; _OBJC_CLASS_$_DataArk+0x0
0x10033b820: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _main+0x604
0x10033b824: mov      x20, x0
0x10033b828: bl       #0x10031259c  ; _copy_data_ark_directory_path+0x0  ; _main+0x60c
0x10033b82c: mov      x29, x29
0x10033b830: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x614
0x10033b834: mov      x21, x0
0x10033b838: mov      x0, x20
0x10033b83c: mov      x2, x21
0x10033b840: bl       #0x100350c60  ; objc_msgSend$initWithPath:  ; _main+0x624
0x10033b844: mov      x20, x0
0x10033b848: mov      x0, x21
0x10033b84c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x630
0x10033b850: cbz      x20, #0x10033c72c
0x10033b854: mov      x0, x20
0x10033b858: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x63c
0x10033b85c: mov      x24, x0
0x10033b860: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _main+0x644
0x10033b864: str      x26, [sp, #0x28]
0x10033b868: cbz      w0, #0x10033bb78
0x10033b86c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033b870: ldr      x0, [x8, #0x180]  ; -> __mh_execute_header+0x197
0x10033b874: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _main+0x658
0x10033b878: mov      x20, x0
0x10033b87c: ldr      x2, [sp, #0x88]
0x10033b880: bl       #0x100351620  ; objc_msgSend$persistentDomainForName:  ; _main+0x664
0x10033b884: mov      x29, x29
0x10033b888: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x66c
0x10033b88c: mov      x27, x0
0x10033b890: mov      x0, x20
0x10033b894: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x678
0x10033b898: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033b89c: add      x8, x8, #0x778  ; c@"hH?"
0x10033b8a0: ldr      x23, [x8]  ; -> cf@"DeleteExistingUCRT"
0x10033b8a4: mov      x0, x27
0x10033b8a8: mov      x2, x23
0x10033b8ac: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x690
0x10033b8b0: mov      x29, x29
0x10033b8b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x698
0x10033b8b8: mov      x20, x0
0x10033b8bc: bl       #0x10000240c  ; _isNSNumber+0x0  ; _main+0x6a0
0x10033b8c0: mov      x29, x29
0x10033b8c4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x6a8
0x10033b8c8: mov      x21, x0
0x10033b8cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x6b0
0x10033b8d0: mov      x0, x20
0x10033b8d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x6b8
0x10033b8d8: cbz      x21, #0x10033b944
0x10033b8dc: mov      x0, x27
0x10033b8e0: mov      x2, x23
0x10033b8e4: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x6c8
0x10033b8e8: mov      x29, x29
0x10033b8ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x6d0
0x10033b8f0: mov      x20, x0
0x10033b8f4: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _main+0x6d8
0x10033b8f8: mov      x21, x0
0x10033b8fc: mov      x0, x20
0x10033b900: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x6e4
0x10033b904: cbz      w21, #0x10033b944
0x10033b908: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033b90c: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033b910: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b914: add      x2, x2, #0x8c8  ; cf@"OVERRIDE: Deleting existing UCRT (OOB)"
0x10033b918: mov      w1, #0
0x10033b91c: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x700
0x10033b920: mov      x0, x24
0x10033b924: mov      x1, #0
0x10033b928: bl       #0x1002d9bb8  ; _deleteUCRT+0x0  ; _main+0x70c
0x10033b92c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033b930: add      x8, x8, #0x7e8  ; c@"(J?"
0x10033b934: ldr      x2, [x8]  ; -> cf@"UCRTOOBForbidden"
0x10033b938: mov      x0, x24
0x10033b93c: mov      x1, #0
0x10033b940: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0x724
0x10033b944: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033b948: add      x8, x8, #0x6d0  ; _kMAUCRTHealingRequired+0x0
0x10033b94c: ldr      x22, [x8]  ; -> cf@"UCRTHealingRequired"
0x10033b950: mov      x0, x27
0x10033b954: mov      x2, x22
0x10033b958: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x73c
0x10033b95c: mov      x29, x29
0x10033b960: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x744
0x10033b964: mov      x20, x0
0x10033b968: bl       #0x10000240c  ; _isNSNumber+0x0  ; _main+0x74c
0x10033b96c: mov      x29, x29
0x10033b970: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x754
0x10033b974: mov      x21, x0
0x10033b978: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x75c
0x10033b97c: mov      x0, x20
0x10033b980: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x764
0x10033b984: cbz      x21, #0x10033ba0c
0x10033b988: mov      x0, x27
0x10033b98c: mov      x2, x22
0x10033b990: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x774
0x10033b994: mov      x29, x29
0x10033b998: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x77c
0x10033b99c: mov      x20, x0
0x10033b9a0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _main+0x784
0x10033b9a4: mov      x21, x0
0x10033b9a8: mov      x0, x20
0x10033b9ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x790
0x10033b9b0: cbz      w21, #0x10033ba0c
0x10033b9b4: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033b9b8: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033b9bc: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b9c0: add      x2, x2, #0x8e8  ; cf@"OVERRIDE: Deleting existing UCRT (Healing)"
0x10033b9c4: mov      w1, #0
0x10033b9c8: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x7ac
0x10033b9cc: mov      x0, x24
0x10033b9d0: mov      x1, #0
0x10033b9d4: bl       #0x1002d9bb8  ; _deleteUCRT+0x0  ; _main+0x7b8
0x10033b9d8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033b9dc: add      x8, x8, #0x7e8  ; c@"(J?"
0x10033b9e0: ldr      x2, [x8]  ; -> cf@"UCRTOOBForbidden"
0x10033b9e4: mov      x0, x24
0x10033b9e8: mov      x1, #0
0x10033b9ec: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0x7d0
0x10033b9f0: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x10033b9f4: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x10033b9f8: mov      x0, x24
0x10033b9fc: mov      x1, #0
0x10033ba00: mov      x2, x22
0x10033ba04: mov      w4, #1
0x10033ba08: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _main+0x7ec
0x10033ba0c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033ba10: add      x8, x8, #0x768  ; c@"(H?"
0x10033ba14: ldr      x25, [x8]  ; -> cf@"DeleteExistingDCRT"
0x10033ba18: mov      x0, x27
0x10033ba1c: mov      x2, x25
0x10033ba20: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x804
0x10033ba24: mov      x29, x29
0x10033ba28: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x80c
0x10033ba2c: mov      x20, x0
0x10033ba30: bl       #0x10000240c  ; _isNSNumber+0x0  ; _main+0x814
0x10033ba34: mov      x29, x29
0x10033ba38: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x81c
0x10033ba3c: mov      x21, x0
0x10033ba40: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x824
0x10033ba44: mov      x0, x20
0x10033ba48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x82c
0x10033ba4c: str      x22, [sp, #0x18]
0x10033ba50: str      x25, [sp, #8]
0x10033ba54: cbz      x21, #0x10033bb90
0x10033ba58: mov      x0, x27
0x10033ba5c: mov      x2, x25
0x10033ba60: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x844
0x10033ba64: mov      x29, x29
0x10033ba68: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x84c
0x10033ba6c: mov      x20, x0
0x10033ba70: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _main+0x854
0x10033ba74: mov      x21, x0
0x10033ba78: mov      x0, x20
0x10033ba7c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x860
0x10033ba80: cbz      w21, #0x10033bb90
0x10033ba84: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033ba88: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033ba8c: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033ba90: add      x2, x2, #0x908  ; cf@"OVERRIDE: Deleting existing DCRT"
0x10033ba94: mov      w1, #0
0x10033ba98: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x87c
0x10033ba9c: mov      x0, x24
0x10033baa0: mov      x1, #0
0x10033baa4: mov      x2, #0
0x10033baa8: bl       #0x1002d9968  ; _deleteDCRT+0x0  ; _main+0x88c
0x10033baac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bab0: add      x8, x8, #0x7f0  ; c@"HJ?"
0x10033bab4: ldr      x2, [x8]  ; -> cf@"DCRTOOBForbidden"
0x10033bab8: mov      x0, x24
0x10033babc: mov      x1, #0
0x10033bac0: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0x8a4
0x10033bac4: str      xzr, [sp, #0x1f0]
0x10033bac8: add      x2, sp, #0x1f0
0x10033bacc: mov      w0, #9
0x10033bad0: mov      w1, #1
0x10033bad4: bl       #0x100339130  ; _libaks_system_key_operate+0x0  ; _main+0x8b8
0x10033bad8: mov      x20, x0
0x10033badc: ldr      x0, [sp, #0x1f0]
0x10033bae0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x8c4
0x10033bae4: mov      x21, x0
0x10033bae8: tbnz     w20, #0, #0x10033bb24
0x10033baec: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033baf0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10033baf4: ldr      x1, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10033baf8: mov      x0, x21
0x10033bafc: mov      x2, #-3
0x10033bb00: bl       #0x100312760  ; _mobileactivationErrorHasDomainAndErrorCode+0x0  ; _main+0x8e4
0x10033bb04: tbnz     w0, #0, #0x10033bb24
0x10033bb08: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033bb0c: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033bb10: str      x21, [sp]
0x10033bb14: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033bb18: add      x2, x2, #0x928  ; cf@"Failed to bump DAK: %@"
0x10033bb1c: mov      w1, #0
0x10033bb20: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x904
0x10033bb24: str      x21, [sp, #0x1e8]
0x10033bb28: add      x2, sp, #0x1e8
0x10033bb2c: mov      w0, #9
0x10033bb30: mov      w1, #2
0x10033bb34: bl       #0x100339130  ; _libaks_system_key_operate+0x0  ; _main+0x918
0x10033bb38: mov      x22, x0
0x10033bb3c: ldr      x0, [sp, #0x1e8]
0x10033bb40: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x924
0x10033bb44: mov      x20, x0
0x10033bb48: mov      x0, x21
0x10033bb4c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x930
0x10033bb50: tbnz     w22, #0, #0x10033bb70
0x10033bb54: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bb58: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10033bb5c: ldr      x1, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10033bb60: mov      x0, x20
0x10033bb64: mov      x2, #-3
0x10033bb68: bl       #0x100312760  ; _mobileactivationErrorHasDomainAndErrorCode+0x0  ; _main+0x94c
0x10033bb6c: tbz      w0, #0, #0x10033c6d4
0x10033bb70: mov      x25, x23
0x10033bb74: b        #0x10033bb98
0x10033bb78: mov      x27, #0
0x10033bb7c: stp      xzr, xzr, [sp, #0x38]
0x10033bb80: str      xzr, [sp, #0x30]
0x10033bb84: str      xzr, [sp, #0x70]
0x10033bb88: mov      x20, #0
0x10033bb8c: b        #0x10033c114
0x10033bb90: mov      x25, x23
0x10033bb94: mov      x20, #0
0x10033bb98: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bb9c: add      x8, x8, #0x770  ; c@"HH?"
0x10033bba0: ldr      x23, [x8]  ; -> cf@"DeleteExistingSDCRT"
0x10033bba4: mov      x0, x27
0x10033bba8: mov      x2, x23
0x10033bbac: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x990
0x10033bbb0: mov      x29, x29
0x10033bbb4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x998
0x10033bbb8: mov      x21, x0
0x10033bbbc: bl       #0x10000240c  ; _isNSNumber+0x0  ; _main+0x9a0
0x10033bbc0: mov      x29, x29
0x10033bbc4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x9a8
0x10033bbc8: mov      x22, x0
0x10033bbcc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x9b0
0x10033bbd0: mov      x0, x21
0x10033bbd4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x9b8
0x10033bbd8: str      x25, [sp, #0x20]
0x10033bbdc: str      x23, [sp, #0x10]
0x10033bbe0: cbz      x22, #0x10033bda8
0x10033bbe4: mov      x0, x27
0x10033bbe8: mov      x2, x23
0x10033bbec: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x9d0
0x10033bbf0: mov      x29, x29
0x10033bbf4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x9d8
0x10033bbf8: mov      x21, x0
0x10033bbfc: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _main+0x9e0
0x10033bc00: mov      x22, x0
0x10033bc04: mov      x0, x21
0x10033bc08: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x9ec
0x10033bc0c: cbz      w22, #0x10033bda8
0x10033bc10: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033bc14: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033bc18: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033bc1c: add      x2, x2, #0x968  ; cf@"OVERRIDE: Deleting existing SDCRT"
0x10033bc20: mov      w1, #0
0x10033bc24: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0xa08
0x10033bc28: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bc2c: add      x8, x8, #0x518  ; c@"h??"
0x10033bc30: ldr      x8, [x8]  ; -> cf@"sdcrtAttestation"
0x10033bc34: stur     x8, [x29, #-0x78]
0x10033bc38: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033bc3c: ldr      x8, [x8, #0x198]  ; -> __mh_execute_header+0x19a
0x10033bc40: stur     x8, [x29, #-0x70]
0x10033bc44: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033bc48: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10033bc4c: sub      x2, x29, #0x70
0x10033bc50: sub      x3, x29, #0x78
0x10033bc54: mov      w4, #1
0x10033bc58: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _main+0xa3c
0x10033bc5c: mov      x29, x29
0x10033bc60: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xa44
0x10033bc64: mov      x21, x0
0x10033bc68: mov      x0, x24
0x10033bc6c: mov      x1, x21
0x10033bc70: mov      x2, #0
0x10033bc74: bl       #0x1002d9968  ; _deleteDCRT+0x0  ; _main+0xa58
0x10033bc78: mov      x0, x21
0x10033bc7c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xa60
0x10033bc80: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bc84: add      x8, x8, #0x7f8  ; c@"hJ?"
0x10033bc88: ldr      x2, [x8]  ; -> cf@"SDCRTOOBForbidden"
0x10033bc8c: mov      x0, x24
0x10033bc90: mov      x1, #0
0x10033bc94: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0xa78
0x10033bc98: str      x20, [sp, #0x1e0]
0x10033bc9c: add      x2, sp, #0x1e0
0x10033bca0: mov      w0, #0xa
0x10033bca4: mov      w1, #1
0x10033bca8: bl       #0x100339130  ; _libaks_system_key_operate+0x0  ; _main+0xa8c
0x10033bcac: mov      x22, x0
0x10033bcb0: ldr      x0, [sp, #0x1e0]
0x10033bcb4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0xa98
0x10033bcb8: mov      x21, x0
0x10033bcbc: mov      x0, x20
0x10033bcc0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xaa4
0x10033bcc4: tbnz     w22, #0, #0x10033bd40
0x10033bcc8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bccc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10033bcd0: ldr      x1, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10033bcd4: mov      x0, x21
0x10033bcd8: mov      x2, #-3
0x10033bcdc: bl       #0x100312760  ; _mobileactivationErrorHasDomainAndErrorCode+0x0  ; _main+0xac0
0x10033bce0: tbnz     w0, #0, #0x10033bd40
0x10033bce4: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; _main+0xac8
0x10033bce8: mov      x29, x29
0x10033bcec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xad0
0x10033bcf0: mov      x20, x0
0x10033bcf4: mov      w1, #0
0x10033bcf8: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; _main+0xadc
0x10033bcfc: cbz      w0, #0x10033bd38
0x10033bd00: adrp     x8, #0x100353000  ; page 0x100353000
0x10033bd04: ldr      d0, [x8, #0x8c0]
0x10033bd08: str      s0, [sp, #0x190]
0x10033bd0c: add      x8, sp, #0xf0
0x10033bd10: stur     x21, [x8, #0xa4]
0x10033bd14: adrp     x0, #0x100000000  ; page 0x100000000
0x10033bd18: add      x0, x0, #0  ; __mh_execute_header+0x0
0x10033bd1c: adrp     x3, #0x1003c8000  ; page 0x1003c8000
0x10033bd20: add      x3, x3, #0x4b0  ; c@"Failed to bump SDAK: %@"
0x10033bd24: add      x4, sp, #0x190
0x10033bd28: mov      x1, x20
0x10033bd2c: mov      w2, #0
0x10033bd30: mov      w5, #0xc
0x10033bd34: bl       #0x10034e86c  ; __merge_dict_cb.cold.1+0x6ac  ; _main+0xb18
0x10033bd38: mov      x0, x20
0x10033bd3c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xb20
0x10033bd40: str      x21, [sp, #0x1d8]
0x10033bd44: add      x2, sp, #0x1d8
0x10033bd48: mov      w0, #0xa
0x10033bd4c: mov      w1, #2
0x10033bd50: bl       #0x100339130  ; _libaks_system_key_operate+0x0  ; _main+0xb34
0x10033bd54: mov      x22, x0
0x10033bd58: ldr      x0, [sp, #0x1d8]
0x10033bd5c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0xb40
0x10033bd60: mov      x20, x0
0x10033bd64: mov      x0, x21
0x10033bd68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xb4c
0x10033bd6c: tbnz     w22, #0, #0x10033bda8
0x10033bd70: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bd74: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10033bd78: ldr      x1, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10033bd7c: mov      x0, x20
0x10033bd80: mov      x2, #-3
0x10033bd84: bl       #0x100312760  ; _mobileactivationErrorHasDomainAndErrorCode+0x0  ; _main+0xb68
0x10033bd88: tbnz     w0, #0, #0x10033bda8
0x10033bd8c: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033bd90: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033bd94: str      x20, [sp]
0x10033bd98: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033bd9c: add      x2, x2, #0x988  ; cf@"Failed to commit SDAK: %@"
0x10033bda0: mov      w1, #0
0x10033bda4: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0xb88
0x10033bda8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bdac: add      x8, x8, #0x780  ; _kMADeleteExistingPCRT+0x0
0x10033bdb0: ldr      x21, [x8]  ; -> cf@"DeleteExistingPCRT"
0x10033bdb4: mov      x0, x27
0x10033bdb8: mov      x2, x21
0x10033bdbc: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0xba0
0x10033bdc0: mov      x29, x29
0x10033bdc4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xba8
0x10033bdc8: mov      x22, x0
0x10033bdcc: bl       #0x10000240c  ; _isNSNumber+0x0  ; _main+0xbb0
0x10033bdd0: mov      x29, x29
0x10033bdd4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xbb8
0x10033bdd8: mov      x23, x0
0x10033bddc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xbc0
0x10033bde0: mov      x0, x22
0x10033bde4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xbc8
0x10033bde8: ldr      x25, [sp, #8]
0x10033bdec: cbz      x23, #0x10033bf00
0x10033bdf0: mov      x0, x27
0x10033bdf4: mov      x2, x21
0x10033bdf8: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0xbdc
0x10033bdfc: mov      x29, x29
0x10033be00: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xbe4
0x10033be04: mov      x22, x0
0x10033be08: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _main+0xbec
0x10033be0c: mov      x23, x0
0x10033be10: mov      x0, x22
0x10033be14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xbf8
0x10033be18: cbz      w23, #0x10033bf00
0x10033be1c: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033be20: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033be24: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033be28: add      x2, x2, #0x9a8  ; cf@"OVERRIDE: Deleting existing PCRT"
0x10033be2c: mov      w1, #0
0x10033be30: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0xc14
0x10033be34: bl       #0x100006480  ; _copy_suinfo_directory_path+0x0  ; _main+0xc18
0x10033be38: mov      x29, x29
0x10033be3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xc20
0x10033be40: mov      x22, x0
0x10033be44: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x10033be48: add      x2, x2, #0xc8  ; cf@"psc.sui"
0x10033be4c: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _main+0xc30
0x10033be50: mov      x29, x29
0x10033be54: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xc38
0x10033be58: mov      x23, x0
0x10033be5c: mov      x0, x22
0x10033be60: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xc44
0x10033be64: cbz      x23, #0x10033be94
0x10033be68: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033be6c: ldr      x0, [x8, #0x220]  ; -> c@"list"
0x10033be70: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _main+0xc54
0x10033be74: mov      x29, x29
0x10033be78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xc5c
0x10033be7c: mov      x22, x0
0x10033be80: mov      x2, x23
0x10033be84: mov      x3, #0
0x10033be88: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _main+0xc6c
0x10033be8c: mov      x0, x22
0x10033be90: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xc74
0x10033be94: str      x23, [sp, #0x40]
0x10033be98: mov      x26, x25
0x10033be9c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bea0: add      x8, x8, #0x7b0  ; c@"HI?"
0x10033bea4: ldr      x2, [x8]  ; -> cf@"PCRTToken"
0x10033bea8: mov      x0, x24
0x10033beac: mov      x1, #0
0x10033beb0: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0xc94
0x10033beb4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033beb8: add      x8, x8, #0x7c8  ; _kMACollectionLastPerformed+0x0
0x10033bebc: ldr      x2, [x8]  ; -> cf@"CollectionLastPerformed"
0x10033bec0: mov      x0, x24
0x10033bec4: mov      x1, #0
0x10033bec8: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0xcac
0x10033becc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bed0: add      x8, x8, #0x7b8  ; c@"hI?"
0x10033bed4: ldr      x2, [x8]  ; -> cf@"PCRTCollectionString"
0x10033bed8: mov      x0, x24
0x10033bedc: mov      x1, #0
0x10033bee0: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0xcc4
0x10033bee4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bee8: add      x8, x8, #0x7c0  ; _kMAPCRTCollectionStringBuild+0x0
0x10033beec: ldr      x2, [x8]  ; -> cf@"PCRTCollectionStringBuild"
0x10033bef0: mov      x0, x24
0x10033bef4: mov      x1, #0
0x10033bef8: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0xcdc
0x10033befc: b        #0x10033bf08
0x10033bf00: mov      x26, x25
0x10033bf04: str      xzr, [sp, #0x40]
0x10033bf08: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033bf0c: add      x8, x8, #0xad8  ; _kMAShiptoCountryCode+0x0
0x10033bf10: ldr      x23, [x8]  ; -> cf@"ShiptoCountryCode"
0x10033bf14: mov      x0, x27
0x10033bf18: mov      x2, x23
0x10033bf1c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _main+0xd00
0x10033bf20: mov      x29, x29
0x10033bf24: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xd08
0x10033bf28: mov      x22, x0
0x10033bf2c: bl       #0x100002480  ; _isNSString+0x0  ; _main+0xd10
0x10033bf30: mov      x29, x29
0x10033bf34: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xd18
0x10033bf38: mov      x25, x0
0x10033bf3c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xd20
0x10033bf40: mov      x0, x22
0x10033bf44: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xd28
0x10033bf48: cbz      x25, #0x10033c070
0x10033bf4c: mov      x0, x24
0x10033bf50: bl       #0x100002b04  ; _copy_activation_record+0x0  ; _main+0xd34
0x10033bf54: mov      x29, x29
0x10033bf58: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xd3c
0x10033bf5c: mov      x22, x0
0x10033bf60: bl       #0x100351360  ; objc_msgSend$mutableCopy  ; _main+0xd44
0x10033bf64: mov      x25, x0
0x10033bf68: mov      x0, x22
0x10033bf6c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xd50
0x10033bf70: str      x25, [sp, #0x70]
0x10033bf74: cbz      x25, #0x10033c070
0x10033bf78: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033bf7c: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033bf80: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033bf84: add      x2, x2, #0x9c8  ; cf@"OVERRIDE: Overriding the device region info file"
0x10033bf88: mov      w1, #0
0x10033bf8c: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0xd70
0x10033bf90: stur     x23, [x29, #-0x88]
0x10033bf94: mov      x0, x27
0x10033bf98: mov      x2, x23
0x10033bf9c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _main+0xd80
0x10033bfa0: mov      x29, x29
0x10033bfa4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xd88
0x10033bfa8: mov      x22, x0
0x10033bfac: stur     x0, [x29, #-0x80]
0x10033bfb0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033bfb4: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x10033bfb8: sub      x2, x29, #0x80
0x10033bfbc: sub      x3, x29, #0x88
0x10033bfc0: mov      w4, #1
0x10033bfc4: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _main+0xda8
0x10033bfc8: mov      x29, x29
0x10033bfcc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xdb0
0x10033bfd0: mov      x25, x0
0x10033bfd4: mov      x0, x22
0x10033bfd8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xdbc
0x10033bfdc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033bfe0: ldr      x0, [x8, #0x228]  ; -> c@"ist"
0x10033bfe4: str      x20, [sp, #0x1d0]
0x10033bfe8: add      x4, sp, #0x1d0
0x10033bfec: str      x25, [sp, #0x38]
0x10033bff0: mov      x2, x25
0x10033bff4: mov      x3, #0
0x10033bff8: bl       #0x1003502c0  ; objc_msgSend$dataWithJSONObject:options:error:  ; _main+0xddc
0x10033bffc: mov      x29, x29
0x10033c000: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xde4
0x10033c004: mov      x25, x0
0x10033c008: ldr      x0, [sp, #0x1d0]
0x10033c00c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0xdf0
0x10033c010: mov      x22, x0
0x10033c014: mov      x0, x20
0x10033c018: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xdfc
0x10033c01c: str      x25, [sp, #0x30]
0x10033c020: cbz      x25, #0x10033c07c
0x10033c024: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c028: add      x8, x8, #0xc40  ; _kMARegulatoryImagesRequestInfo+0x0
0x10033c02c: ldr      x3, [x8]  ; -> cf@"RegulatoryInfo"
0x10033c030: ldr      x20, [sp, #0x70]
0x10033c034: mov      x0, x20
0x10033c038: mov      x2, x25
0x10033c03c: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _main+0xe20
0x10033c040: str      x22, [sp, #0x1c8]
0x10033c044: add      x1, sp, #0x1c8
0x10033c048: mov      x0, x20
0x10033c04c: bl       #0x100338724  ; _store_device_region_info+0x0  ; _main+0xe30
0x10033c050: mov      x25, x0
0x10033c054: ldr      x0, [sp, #0x1c8]
0x10033c058: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0xe3c
0x10033c05c: mov      x20, x0
0x10033c060: mov      x0, x22
0x10033c064: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xe48
0x10033c068: tbz      w25, #0, #0x10033c080
0x10033c06c: b        #0x10033c09c
0x10033c070: stp      xzr, xzr, [sp, #0x30]
0x10033c074: str      xzr, [sp, #0x70]
0x10033c078: b        #0x10033c09c
0x10033c07c: mov      x20, x22
0x10033c080: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033c084: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033c088: str      x20, [sp]
0x10033c08c: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033c090: add      x2, x2, #0x9e8  ; cf@"Failed to override the device region info file: %@"
0x10033c094: mov      w1, #0
0x10033c098: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0xe7c
0x10033c09c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033c0a0: ldr      x8, [x8, #0x1a8]  ; -> __mh_execute_header+0x19c
0x10033c0a4: ldr      x22, [x8]
0x10033c0a8: ldr      x0, [sp, #0x20]
0x10033c0ac: mov      x1, x22
0x10033c0b0: ldr      x25, [sp, #0x88]
0x10033c0b4: mov      x2, x25
0x10033c0b8: bl       #0x10034e27c  ; __merge_dict_cb.cold.1+0xbc  ; _main+0xe9c
0x10033c0bc: ldr      x0, [sp, #0x18]
0x10033c0c0: mov      x1, x22
0x10033c0c4: mov      x2, x25
0x10033c0c8: bl       #0x10034e27c  ; __merge_dict_cb.cold.1+0xbc  ; _main+0xeac
0x10033c0cc: mov      x0, x21
0x10033c0d0: mov      x1, x22
0x10033c0d4: mov      x2, x25
0x10033c0d8: bl       #0x10034e27c  ; __merge_dict_cb.cold.1+0xbc  ; _main+0xebc
0x10033c0dc: mov      x0, x26
0x10033c0e0: mov      x1, x22
0x10033c0e4: mov      x2, x25
0x10033c0e8: bl       #0x10034e27c  ; __merge_dict_cb.cold.1+0xbc  ; _main+0xecc
0x10033c0ec: ldr      x0, [sp, #0x10]
0x10033c0f0: mov      x1, x22
0x10033c0f4: mov      x2, x25
0x10033c0f8: bl       #0x10034e27c  ; __merge_dict_cb.cold.1+0xbc  ; _main+0xedc
0x10033c0fc: mov      x0, x23
0x10033c100: mov      x1, #0
0x10033c104: mov      x2, x25
0x10033c108: bl       #0x10034e27c  ; __merge_dict_cb.cold.1+0xbc  ; _main+0xeec
0x10033c10c: mov      x0, x25
0x10033c110: bl       #0x10034e26c  ; __merge_dict_cb.cold.1+0xac  ; _main+0xef4
0x10033c114: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c118: add      x8, x8, #0x900  ; _kMABootSessionUUID+0x0
0x10033c11c: ldr      x2, [x8]  ; -> cf@"BootSessionUUID"
0x10033c120: mov      x0, x24
0x10033c124: mov      x1, #0
0x10033c128: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _main+0xf0c
0x10033c12c: mov      x29, x29
0x10033c130: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xf14
0x10033c134: mov      x21, x0
0x10033c138: bl       #0x100002480  ; _isNSString+0x0  ; _main+0xf1c
0x10033c13c: mov      x29, x29
0x10033c140: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xf24
0x10033c144: mov      x22, x0
0x10033c148: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xf2c
0x10033c14c: cbnz     x22, #0x10033c160
0x10033c150: mov      x0, x21
0x10033c154: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xf38
0x10033c158: adrp     x21, #0x1003f0000  ; page 0x1003f0000
0x10033c15c: add      x21, x21, #0x648  ; 0x1003f0648
0x10033c160: bl       #0x1002ecb4c  ; _copy_bootsession_uuid+0x0  ; _main+0xf44
0x10033c164: mov      x29, x29
0x10033c168: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xf4c
0x10033c16c: mov      x23, x0
0x10033c170: cbz      x0, #0x10033c194
0x10033c174: mov      x0, x23
0x10033c178: mov      x2, x21
0x10033c17c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _main+0xf60
0x10033c180: tbz      w0, #0, #0x10033c1d0
0x10033c184: mov      w26, #1
0x10033c188: mov      x22, x19
0x10033c18c: mov      x25, x20
0x10033c190: b        #0x10033c3a8
0x10033c194: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c198: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10033c19c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10033c1a0: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033c1a4: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033c1a8: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x10033c1ac: add      x5, x5, #0x188  ; cf@"Failed to retrieve boot session UUID."
0x10033c1b0: mov      w1, #0xb4
0x10033c1b4: mov      x3, #-1
0x10033c1b8: mov      x4, #0
0x10033c1bc: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _main+0xfa0
0x10033c1c0: mov      x29, x29
0x10033c1c4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0xfa8
0x10033c1c8: mov      x22, x0
0x10033c1cc: b        #0x10033c238
0x10033c1d0: str      x20, [sp, #0x1c0]
0x10033c1d4: add      x0, sp, #0x1c0
0x10033c1d8: bl       #0x10032210c  ; _security_committed_uik_is_legacy+0x0  ; _main+0xfbc
0x10033c1dc: mov      x22, x0
0x10033c1e0: ldr      x0, [sp, #0x1c0]
0x10033c1e4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0xfc8
0x10033c1e8: mov      x25, x0
0x10033c1ec: mov      x0, x20
0x10033c1f0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0xfd4
0x10033c1f4: tbnz     w22, #0, #0x10033c254
0x10033c1f8: cbz      x25, #0x10033c254
0x10033c1fc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c200: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10033c204: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10033c208: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033c20c: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033c210: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x10033c214: add      x5, x5, #0x988  ; cf@"Failed to query legacy UIK support."
0x10033c218: mov      w1, #0xbb
0x10033c21c: mov      x3, #-1
0x10033c220: mov      x4, x25
0x10033c224: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _main+0x1008
0x10033c228: mov      x29, x29
0x10033c22c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x1010
0x10033c230: mov      x22, x0
0x10033c234: mov      x20, x25
0x10033c238: mov      x0, x20
0x10033c23c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1020
0x10033c240: mov      x0, x22
0x10033c244: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _main+0x1028
0x10033c248: mov      w26, #0
0x10033c24c: mov      x25, x22
0x10033c250: b        #0x10033c3a8
0x10033c254: cbz      w22, #0x10033c27c
0x10033c258: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c25c: add      x8, x8, #0x6f0  ; c@"HF?"
0x10033c260: ldr      x2, [x8]  ; -> cf@"UIKUpgradeRequired"
0x10033c264: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x10033c268: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x10033c26c: mov      x0, x24
0x10033c270: mov      x1, #0
0x10033c274: mov      w4, #1
0x10033c278: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _main+0x105c
0x10033c27c: bl       #0x100002ff4  ; _copyRTCResetSerialQueue+0x0  ; _main+0x1060
0x10033c280: mov      x29, x29
0x10033c284: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x1068
0x10033c288: mov      x22, x0
0x10033c28c: add      x8, sp, #0x190
0x10033c290: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10033c294: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10033c298: mov      x17, x8
0x10033c29c: movk     x17, #0x6ae1, lsl #48
0x10033c2a0: pacda    x16, x17
0x10033c2a4: str      x16, [sp, #0x190]
0x10033c2a8: adrp     x9, #0x100353000  ; page 0x100353000
0x10033c2ac: ldr      d0, [x9, #0x8a0]
0x10033c2b0: str      d0, [sp, #0x198]
0x10033c2b4: add      x8, x8, #0x10
0x10033c2b8: adrp     x16, #0x10033c000  ; page 0x10033c000
0x10033c2bc: add      x16, x16, #0x844  ; ___perform_boot_initialization_tasks_block_invoke+0x0
0x10033c2c0: pacia    x16, x8
0x10033c2c4: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x10033c2c8: add      x8, x8, #0xd58  ; ___block_descriptor_48_e8_32s40s_e5_v8?0l+0x0
0x10033c2cc: stp      x16, x8, [sp, #0x1a0]
0x10033c2d0: mov      x0, x24
0x10033c2d4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x10b8
0x10033c2d8: mov      x20, x0
0x10033c2dc: str      x0, [sp, #0x1b0]
0x10033c2e0: mov      x0, x23
0x10033c2e4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x10c8
0x10033c2e8: str      x0, [sp, #0x1b8]
0x10033c2ec: add      x1, sp, #0x190
0x10033c2f0: mov      x0, x22
0x10033c2f4: bl       #0x10034ec8c  ; __merge_dict_cb.cold.1+0xacc  ; _main+0x10d8
0x10033c2f8: mov      x0, x22
0x10033c2fc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x10e0
0x10033c300: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c304: add      x8, x8, #0x7e8  ; c@"(J?"
0x10033c308: ldr      x2, [x8]  ; -> cf@"UCRTOOBForbidden"
0x10033c30c: mov      x0, x20
0x10033c310: mov      x1, #0
0x10033c314: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0x10f8
0x10033c318: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c31c: add      x8, x8, #0x938  ; c@"hO?"
0x10033c320: ldr      x2, [x8]  ; -> cf@"UCRTOOBForbiddenCount"
0x10033c324: mov      x0, x20
0x10033c328: mov      x1, #0
0x10033c32c: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0x1110
0x10033c330: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c334: add      x8, x8, #0x7f0  ; c@"HJ?"
0x10033c338: ldr      x2, [x8]  ; -> cf@"DCRTOOBForbidden"
0x10033c33c: mov      x0, x20
0x10033c340: mov      x1, #0
0x10033c344: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0x1128
0x10033c348: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c34c: add      x8, x8, #0x928  ; c@"(O?"
0x10033c350: ldr      x2, [x8]  ; -> cf@"DCRTOOBForbiddenCount"
0x10033c354: mov      x0, x20
0x10033c358: mov      x1, #0
0x10033c35c: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0x1140
0x10033c360: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c364: add      x8, x8, #0x7f8  ; c@"hJ?"
0x10033c368: ldr      x2, [x8]  ; -> cf@"SDCRTOOBForbidden"
0x10033c36c: mov      x0, x20
0x10033c370: mov      x1, #0
0x10033c374: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0x1158
0x10033c378: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033c37c: add      x8, x8, #0x930  ; c@"HO?"
0x10033c380: ldr      x2, [x8]  ; -> cf@"SDCRTOOBForbiddenCount"
0x10033c384: mov      x0, x20
0x10033c388: mov      x1, #0
0x10033c38c: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _main+0x1170
0x10033c390: ldr      x0, [sp, #0x1b8]
0x10033c394: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1178
0x10033c398: ldr      x0, [sp, #0x1b0]
0x10033c39c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1180
0x10033c3a0: mov      w26, #1
0x10033c3a4: mov      x22, x19
0x10033c3a8: mov      x0, x25
0x10033c3ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1190
0x10033c3b0: ldr      x0, [sp, #0x70]
0x10033c3b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1198
0x10033c3b8: ldr      x0, [sp, #0x30]
0x10033c3bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11a0
0x10033c3c0: ldr      x0, [sp, #0x38]
0x10033c3c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11a8
0x10033c3c8: mov      x0, x23
0x10033c3cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11b0
0x10033c3d0: mov      x0, x21
0x10033c3d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11b8
0x10033c3d8: ldr      x0, [sp, #0x40]
0x10033c3dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11c0
0x10033c3e0: mov      x0, x27
0x10033c3e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11c8
0x10033c3e8: mov      x0, x24
0x10033c3ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11d0
0x10033c3f0: mov      x0, x22
0x10033c3f4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x11d8
0x10033c3f8: mov      x21, x0
0x10033c3fc: mov      x0, x19
0x10033c400: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x11e4
0x10033c404: tbz      w26, #0, #0x10033c734
0x10033c408: bl       #0x100325898  ; _data_migration_supported+0x0  ; _main+0x11ec
0x10033c40c: ldr      x23, [sp, #0x48]
0x10033c410: cbz      w0, #0x10033c420
0x10033c414: mov      x0, x24
0x10033c418: bl       #0x1002f49ec  ; _preSydroDataMigrationCompleted+0x0  ; _main+0x11fc
0x10033c41c: cbz      w0, #0x10033c620
0x10033c420: str      x21, [sp, #0xd0]
0x10033c424: add      x1, sp, #0xd0
0x10033c428: mov      x0, x24
0x10033c42c: bl       #0x1002f20f4  ; _performMigration+0x0  ; _main+0x1210
0x10033c430: mov      x20, x0
0x10033c434: ldr      x0, [sp, #0xd0]
0x10033c438: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x121c
0x10033c43c: mov      x19, x0
0x10033c440: mov      x0, x21
0x10033c444: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1228
0x10033c448: ldr      x25, [sp, #0x28]
0x10033c44c: tbz      w20, #0, #0x10033c750
0x10033c450: mov      x21, x19
0x10033c454: str      x21, [sp, #0x98]
0x10033c458: add      x1, sp, #0x98
0x10033c45c: mov      x0, x24
0x10033c460: bl       #0x100315b44  ; _initializeTrialClient+0x0  ; _main+0x1244
0x10033c464: mov      x19, x0
0x10033c468: ldr      x0, [sp, #0x98]
0x10033c46c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x1250
0x10033c470: mov      x20, x0
0x10033c474: mov      x0, x21
0x10033c478: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x125c
0x10033c47c: tbz      w19, #0, #0x10033c73c
0x10033c480: adrp     x8, #0x1003fe000  ; page 0x1003fe000
0x10033c484: add      x0, x8, #0xdc8  ; _OBJC_CLASS_$_MobileActivationDaemon+0x0
0x10033c488: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _main+0x126c
0x10033c48c: mov      x2, x24
0x10033c490: mov      x3, x25
0x10033c494: bl       #0x100350b60  ; objc_msgSend$initWithContext:Queue:  ; _main+0x1278
0x10033c498: cbz      x0, #0x10033c744
0x10033c49c: mov      x19, x0
0x10033c4a0: ldr      x0, [sp, #0x88]
0x10033c4a4: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _main+0x1288
0x10033c4a8: bl       #0x10034f18c  ; __merge_dict_cb.cold.1+0xfcc  ; _main+0x128c
0x10033c4ac: tbnz     w0, #0, #0x10033c4c0
0x10033c4b0: mov      x0, x19
0x10033c4b4: mov      x1, x25
0x10033c4b8: bl       #0x1002e5428  ; _init_lockdown_server+0x0  ; _main+0x129c
0x10033c4bc: tbz      w0, #0, #0x10033c758
0x10033c4c0: adrp     x8, #0x100400000  ; page 0x100400000
0x10033c4c4: ldr      x22, [x8, #0xea8]  ; -> __mh_execute_header+0x0
0x10033c4c8: mov      x0, x24
0x10033c4cc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x12b0
0x10033c4d0: mov      x21, x0
0x10033c4d4: cmn      x22, #1
0x10033c4d8: b.ne     #0x10033c700
0x10033c4dc: ldr      x24, [sp, #0x80]
0x10033c4e0: adrp     x8, #0x100400000  ; page 0x100400000
0x10033c4e4: ldr      x1, [x8, #0xea0]  ; -> __mh_execute_header+0x0
0x10033c4e8: add      x8, sp, #0x190
0x10033c4ec: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10033c4f0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x10033c4f4: mov      x17, x8
0x10033c4f8: movk     x17, #0x6ae1, lsl #48
0x10033c4fc: pacda    x16, x17
0x10033c500: str      x16, [sp, #0x190]
0x10033c504: adrp     x9, #0x100353000  ; page 0x100353000
0x10033c508: ldr      d0, [x9, #0x8a0]
0x10033c50c: str      d0, [sp, #0x198]
0x10033c510: add      x8, x8, #0x10
0x10033c514: adrp     x16, #0x10033c000  ; page 0x10033c000
0x10033c518: add      x16, x16, #0xa74  ; ___register_for_darwin_notifications_block_invoke+0x0
0x10033c51c: pacia    x16, x8
0x10033c520: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x10033c524: add      x8, x8, #0xb00  ; ___block_descriptor_40_e8_32s_e33_v16?0"NSObject<OS_xpc_object>"8l+0x0
0x10033c528: stp      x16, x8, [sp, #0x1a0]
0x10033c52c: str      x21, [sp, #0x1b0]
0x10033c530: adrp     x0, #0x1003c3000  ; page 0x1003c3000
0x10033c534: add      x0, x0, #0x10a  ; c@"com.apple.notifyd.matching"
0x10033c538: add      x2, sp, #0x190
0x10033c53c: bl       #0x10034f4bc  ; __merge_dict_cb.cold.1+0x12fc  ; _main+0x1320
0x10033c540: mov      x0, x21
0x10033c544: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1328
0x10033c548: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033c54c: ldr      x0, [x8, #0x278]  ; -> __mh_execute_header+0x1b6
0x10033c550: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _main+0x1334
0x10033c554: ldr      x2, [sp, #0x88]
0x10033c558: bl       #0x100350c20  ; objc_msgSend$initWithMachServiceName:  ; _main+0x133c
0x10033c55c: mov      x22, x0
0x10033c560: mov      x2, x19
0x10033c564: bl       #0x100351c40  ; objc_msgSend$setDelegate:  ; _main+0x1348
0x10033c568: mov      x0, x22
0x10033c56c: bl       #0x100351960  ; objc_msgSend$resume  ; _main+0x1350
0x10033c570: ldr      x0, [sp, #0x60]
0x10033c574: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1358
0x10033c578: mov      x0, x23
0x10033c57c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1360
0x10033c580: ldr      x0, [sp, #0x90]
0x10033c584: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1368
0x10033c588: mov      x0, x20
0x10033c58c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1370
0x10033c590: mov      x0, x28
0x10033c594: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1378
0x10033c598: ldr      x0, [sp, #0x50]
0x10033c59c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1380
0x10033c5a0: ldr      x0, [sp, #0x58]
0x10033c5a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1388
0x10033c5a8: ldr      x0, [sp, #0x78]
0x10033c5ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1390
0x10033c5b0: mov      x0, x24
0x10033c5b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x1398
0x10033c5b8: mov      x0, x25
0x10033c5bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x13a0
0x10033c5c0: mov      x0, x21
0x10033c5c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x13a8
0x10033c5c8: ldr      x0, [sp, #0x68]
0x10033c5cc: bl       #0x10034ef3c  ; __merge_dict_cb.cold.1+0xd7c  ; _main+0x13b0
0x10033c5d0: bl       #0x10034e2bc  ; __merge_dict_cb.cold.1+0xfc  ; _main+0x13b4
0x10033c5d4: mov      x0, x22
0x10033c5d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x13bc
0x10033c5dc: mov      x0, x19
0x10033c5e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x13c4
0x10033c5e4: ldur     x8, [x29, #-0x68]
0x10033c5e8: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x10033c5ec: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10033c5f0: ldr      x9, [x9]
0x10033c5f4: cmp      x9, x8
0x10033c5f8: b.ne     #0x10033c74c
0x10033c5fc: mov      w0, #1