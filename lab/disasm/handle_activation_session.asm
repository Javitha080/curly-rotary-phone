# -MobileActivationDaemon_handleActivationInfoWithSession:activationSignature:completionBlock:  0x10032f218..0x10032faa8  (0x890 bytes, 548 insns)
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
0x10032f248: adrp     x8, #0x1003fb000
0x10032f24c: ldr      x8, [x8, #0x4a8]
0x10032f250: ldr      x8, [x8]
0x10032f254: stur     x8, [x29, #-0x60]
0x10032f258: mov      x0, x2
0x10032f25c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032f260: mov      x19, x0
0x10032f264: mov      x0, x21
0x10032f268: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032f26c: mov      x26, x0
0x10032f270: mov      x0, x20
0x10032f274: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032f278: mov      x21, x0
0x10032f27c: mov      x0, x24
0x10032f280: bl       #0x10034fb00  ; -> _objc_msgSend$callingProcessName
0x10032f284: mov      x29, x29
0x10032f288: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f28c: mov      x22, x0
0x10032f290: bl       #0x100338cec  ; -> _copySignpostLoggingHandle
0x10032f294: mov      x29, x29
0x10032f298: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f29c: mov      x20, x0
0x10032f2a0: bl       #0x10034f11c  ; -> IMPORT _os_signpost_enabled
0x10032f2a4: mov      x23, x0
0x10032f2a8: mov      x0, x20
0x10032f2ac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f2b0: cbz      w23, #0x10032f3ac
0x10032f2b4: mov      x20, #-0x1111111111111112
0x10032f2b8: movk     x20, #0xb2b2, lsl #16
0x10032f2bc: movk     x20, #0xb0b5, lsl #32
0x10032f2c0: cmp      x19, x20
0x10032f2c4: b.eq     #0x10032f2ec
0x10032f2c8: bl       #0x100338cec  ; -> _copySignpostLoggingHandle
0x10032f2cc: mov      x29, x29
0x10032f2d0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f2d4: mov      x23, x0
0x10032f2d8: mov      x1, x19
0x10032f2dc: bl       #0x10034f12c  ; -> IMPORT _os_signpost_id_make_with_pointer
0x10032f2e0: mov      x20, x0
0x10032f2e4: mov      x0, x23
0x10032f2e8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f2ec: bl       #0x100338cec  ; -> _copySignpostLoggingHandle
0x10032f2f0: mov      x29, x29
0x10032f2f4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f2f8: mov      x23, x0
0x10032f2fc: sub      x8, x20, #1
0x10032f300: cmn      x8, #3
0x10032f304: b.hi     #0x10032f348
0x10032f308: mov      x0, x23
0x10032f30c: bl       #0x10034f11c  ; -> IMPORT _os_signpost_enabled
0x10032f310: cbz      w0, #0x10032f348
0x10032f314: strh     wzr, [sp, #0x80]
0x10032f318: adrp     x0, #0x100000000
0x10032f31c: add      x0, x0, #0
0x10032f320: adrp     x4, #0x1003c8000
0x10032f324: add      x4, x4, #0x2d3
0x10032f328: adrp     x5, #0x1003c8000
0x10032f32c: add      x5, x5, #0x1ec
0x10032f330: add      x6, sp, #0x80
0x10032f334: mov      x1, x23
0x10032f338: mov      w2, #1
0x10032f33c: mov      x3, x20
0x10032f340: mov      w7, #2
0x10032f344: bl       #0x10034e87c  ; -> IMPORT __os_signpost_emit_with_name_impl
0x10032f348: mov      x0, x23
0x10032f34c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f350: add      x8, sp, #0x50
0x10032f354: adrp     x16, #0x1003fb000
0x10032f358: ldr      x16, [x16, #0x498]
0x10032f35c: mov      x17, x8
0x10032f360: movk     x17, #0x6ae1, lsl #48
0x10032f364: pacda    x16, x17
0x10032f368: str      x16, [sp, #0x50]
0x10032f36c: adrp     x9, #0x100353000
0x10032f370: ldr      d0, [x9, #0x8a0]
0x10032f374: str      d0, [sp, #0x58]
0x10032f378: add      x8, x8, #0x10
0x10032f37c: adrp     x9, #0x1003d2000
0x10032f380: add      x9, x9, #0x278
0x10032f384: adrp     x16, #0x10032f000
0x10032f388: add      x16, x16, #0xaa8
0x10032f38c: pacia    x16, x8
0x10032f390: stp      x16, x9, [sp, #0x60]
0x10032f394: stp      x21, x20, [sp, #0x70]
0x10032f398: add      x0, sp, #0x50
0x10032f39c: bl       #0x10034f05c  ; -> IMPORT _objc_retainBlock
0x10032f3a0: mov      x21, x0
0x10032f3a4: ldr      x0, [sp, #0x70]
0x10032f3a8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f3ac: adrp     x0, #0x1003c0000
0x10032f3b0: add      x0, x0, #0xee7
0x10032f3b4: str      x22, [sp]
0x10032f3b8: adrp     x2, #0x1003f7000
0x10032f3bc: add      x2, x2, #0x968  ; STR 'Activation (session) requested by %@'
0x10032f3c0: mov      w1, #1
0x10032f3c4: bl       #0x1002d7aec  ; -> _maLog
0x10032f3c8: str      x26, [sp, #0x30]
0x10032f3cc: cbz      x19, #0x10032f774
0x10032f3d0: mov      x0, x24
0x10032f3d4: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032f3d8: mov      x29, x29
0x10032f3dc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f3e0: mov      x20, x0
0x10032f3e4: bl       #0x100002290  ; -> _dataMigrationCompleted
0x10032f3e8: mov      x23, x0
0x10032f3ec: mov      x0, x20
0x10032f3f0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f3f4: tbz      w23, #0, #0x10032f79c
0x10032f3f8: mov      x0, x24
0x10032f3fc: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032f400: mov      x29, x29
0x10032f404: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f408: mov      x20, x0
0x10032f40c: adrp     x8, #0x1003d1000
0x10032f410: add      x8, x8, #0x668
0x10032f414: ldr      x2, [x8]
0x10032f418: mov      x1, #0
0x10032f41c: bl       #0x1000020e0  ; -> _data_ark_copy
0x10032f420: mov      x29, x29
0x10032f424: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f428: mov      x25, x0
0x10032f42c: bl       #0x100002480  ; -> _isNSString
0x10032f430: mov      x29, x29
0x10032f434: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f438: mov      x23, x0
0x10032f43c: mov      x0, x25
0x10032f440: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f444: mov      x0, x20
0x10032f448: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f44c: adrp     x8, #0x1003d1000
0x10032f450: add      x8, x8, #0x340
0x10032f454: ldr      x20, [x8]
0x10032f458: cbnz     x23, #0x10032f468
0x10032f45c: mov      x0, x20
0x10032f460: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032f464: mov      x23, x0
0x10032f468: mov      x0, x23
0x10032f46c: mov      x2, x20
0x10032f470: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x10032f474: tbz      w0, #0, #0x10032f7e4
0x10032f478: cbz      x26, #0x10032f824
0x10032f47c: str      xzr, [sp, #0x48]
0x10032f480: add      x4, sp, #0x48
0x10032f484: mov      x0, x24
0x10032f488: mov      x2, x19
0x10032f48c: mov      x3, x26
0x10032f490: bl       #0x100352680  ; -> _objc_msgSend$validateActivationDataSignature:activationSignature:withError:
0x10032f494: mov      x25, x0
0x10032f498: ldr      x0, [sp, #0x48]
0x10032f49c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032f4a0: mov      x20, x0
0x10032f4a4: tbz      w25, #0, #0x10032f828
0x10032f4a8: str      x20, [sp, #0x40]
0x10032f4ac: add      x1, sp, #0x40
0x10032f4b0: mov      x0, x19
0x10032f4b4: bl       #0x1003213fc  ; -> _getSessionActivationRecordFromData
0x10032f4b8: mov      x29, x29
0x10032f4bc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f4c0: mov      x25, x0
0x10032f4c4: ldr      x0, [sp, #0x40]
0x10032f4c8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032f4cc: mov      x27, x0
0x10032f4d0: mov      x0, x20
0x10032f4d4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f4d8: cbz      x25, #0x10032f91c
0x10032f4dc: mov      x0, x24
0x10032f4e0: bl       #0x10034f700  ; -> _objc_msgSend$activationNonce
0x10032f4e4: mov      x29, x29
0x10032f4e8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f4ec: mov      x26, x0
0x10032f4f0: cbz      x0, #0x10032f968
0x10032f4f4: str      x27, [sp, #0x28]
0x10032f4f8: mov      x0, x24
0x10032f4fc: mov      x2, #0
0x10032f500: bl       #0x100351aa0  ; -> _objc_msgSend$setActivationNonce:
0x10032f504: mov      x0, x24
0x10032f508: bl       #0x10034f720  ; -> _objc_msgSend$activationSessionClientName
0x10032f50c: mov      x29, x29
0x10032f510: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f514: mov      x20, x0
0x10032f518: mov      x2, x22
0x10032f51c: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x10032f520: mov      x27, x0
0x10032f524: mov      x0, x20
0x10032f528: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f52c: tbz      w27, #0, #0x10032f9a8
0x10032f530: adrp     x8, #0x1003d1000
0x10032f534: add      x8, x8, #0x9b0
0x10032f538: ldr      x8, [x8]
0x10032f53c: stp      x8, x26, [x29, #-0x70]
0x10032f540: adrp     x8, #0x1003fb000
0x10032f544: ldr      x0, [x8, #0x138]
0x10032f548: sub      x2, x29, #0x68
0x10032f54c: sub      x3, x29, #0x70
0x10032f550: mov      w4, #1
0x10032f554: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x10032f558: mov      x29, x29
0x10032f55c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f560: mov      x20, x0
0x10032f564: bl       #0x100351360  ; -> _objc_msgSend$mutableCopy
0x10032f568: mov      x27, x0
0x10032f56c: mov      x0, x20
0x10032f570: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f574: adrp     x8, #0x1003fb000
0x10032f578: ldr      x20, [x8, #0x240]
0x10032f57c: mov      x0, x24
0x10032f580: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032f584: mov      x29, x29
0x10032f588: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f58c: str      x0, [sp, #0x20]
0x10032f590: bl       #0x100002b04  ; -> _copy_activation_record
0x10032f594: mov      x29, x29
0x10032f598: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f59c: mov      x28, x0
0x10032f5a0: cmp      x0, #0
0x10032f5a4: cset     w2, ne
0x10032f5a8: mov      x0, x20
0x10032f5ac: bl       #0x100351420  ; -> _objc_msgSend$numberWithInt:
0x10032f5b0: mov      x29, x29
0x10032f5b4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f5b8: mov      x20, x0
0x10032f5bc: mov      x0, x28
0x10032f5c0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f5c4: ldr      x0, [sp, #0x20]
0x10032f5c8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f5cc: adrp     x8, #0x1003d1000
0x10032f5d0: add      x8, x8, #0x450
0x10032f5d4: ldr      x3, [x8]
0x10032f5d8: mov      x0, x27
0x10032f5dc: mov      x2, x20
0x10032f5e0: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x10032f5e4: mov      x0, x25
0x10032f5e8: bl       #0x10033a34c  ; -> _dictionary_to_xml
0x10032f5ec: mov      x29, x29
0x10032f5f0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f5f4: mov      x28, x0
0x10032f5f8: adrp     x0, #0x1003c0000
0x10032f5fc: add      x0, x0, #0xee7
0x10032f600: str      x28, [sp]
0x10032f604: adrp     x2, #0x1003f7000
0x10032f608: add      x2, x2, #0x7c8  ; STR 'Activation message:\n%@'
0x10032f60c: mov      w1, #0
0x10032f610: bl       #0x1002d7aec  ; -> _maLog
0x10032f614: mov      x0, x28
0x10032f618: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f61c: mov      x0, x24
0x10032f620: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032f624: mov      x29, x29
0x10032f628: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f62c: mov      x28, x0
0x10032f630: str      x0, [sp, #0x20]
0x10032f634: adrp     x8, #0x1003d1000
0x10032f638: add      x8, x8, #0x618
0x10032f63c: ldr      x8, [x8]
0x10032f640: stp      x8, x25, [x29, #-0x80]
0x10032f644: adrp     x8, #0x1003fb000
0x10032f648: ldr      x0, [x8, #0x138]
0x10032f64c: sub      x2, x29, #0x78
0x10032f650: sub      x3, x29, #0x80
0x10032f654: mov      w4, #1
0x10032f658: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x10032f65c: mov      x29, x29
0x10032f660: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f664: mov      x1, x0
0x10032f668: str      x0, [sp, #0x10]
0x10032f66c: ldr      x8, [sp, #0x28]
0x10032f670: str      x8, [sp, #0x38]
0x10032f674: add      x3, sp, #0x38
0x10032f678: mov      x0, x28
0x10032f67c: mov      x2, x27
0x10032f680: bl       #0x1002fce30  ; -> _handle_activate
0x10032f684: str      w0, [sp, #0x1c]
0x10032f688: ldr      x0, [sp, #0x38]
0x10032f68c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032f690: mov      x28, x0
0x10032f694: ldr      x0, [sp, #0x28]
0x10032f698: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f69c: ldr      x0, [sp, #0x10]
0x10032f6a0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f6a4: ldr      x0, [sp, #0x20]
0x10032f6a8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f6ac: ldr      w8, [sp, #0x1c]
0x10032f6b0: tbz      w8, #0, #0x10032fa18
0x10032f6b4: bl       #0x1002ec69c  ; -> _device_supports_dcrt_oob
0x10032f6b8: cbz      w0, #0x10032f878
0x10032f6bc: mov      x0, x24
0x10032f6c0: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032f6c4: mov      x29, x29
0x10032f6c8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f6cc: str      x0, [sp, #0x28]
0x10032f6d0: adrp     x8, #0x1003d1000
0x10032f6d4: add      x8, x8, #0xc80
0x10032f6d8: ldr      x0, [x8]
0x10032f6dc: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x10032f6e0: mov      x1, x0
0x10032f6e4: adrp     x8, #0x100353000
0x10032f6e8: add      x8, x8, #0x8e8
0x10032f6ec: ldr      w4, [x8]
0x10032f6f0: str      w4, [sp, #0x20]
0x10032f6f4: adrp     x8, #0x100353000
0x10032f6f8: add      x8, x8, #0x8ec
0x10032f6fc: ldr      w5, [x8]
0x10032f700: str      w5, [sp, #0x1c]
0x10032f704: adrp     x6, #0x1003d2000
0x10032f708: add      x6, x6, #0x3f8
0x10032f70c: ldr      x0, [sp, #0x28]
0x10032f710: mov      w2, #5
0x10032f714: mov      w3, #1
0x10032f718: bl       #0x1002d82d0  ; -> _scheduleXPCActivity
0x10032f71c: ldr      x0, [sp, #0x28]
0x10032f720: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f724: mov      x0, x24
0x10032f728: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032f72c: mov      x29, x29
0x10032f730: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f734: mov      x24, x0
0x10032f738: adrp     x8, #0x1003d1000
0x10032f73c: add      x8, x8, #0xc88
0x10032f740: ldr      x0, [x8]
0x10032f744: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x10032f748: mov      x1, x0
0x10032f74c: adrp     x6, #0x1003d2000
0x10032f750: add      x6, x6, #0x418
0x10032f754: mov      x0, x24
0x10032f758: mov      w2, #5
0x10032f75c: mov      w3, #1
0x10032f760: ldp      w5, w4, [sp, #0x1c]
0x10032f764: bl       #0x1002d82d0  ; -> _scheduleXPCActivity
0x10032f768: mov      x0, x24
0x10032f76c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f770: b        #0x10032f878  ; -> -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x660
0x10032f774: adrp     x8, #0x1003d1000
0x10032f778: add      x8, x8, #0x120
0x10032f77c: ldr      x2, [x8]
0x10032f780: adrp     x0, #0x1003c0000
0x10032f784: add      x0, x0, #0xee7
0x10032f788: adrp     x5, #0x1003ec000
0x10032f78c: add      x5, x5, #0x608  ; STR 'Invalid input.'
0x10032f790: mov      w1, #0x5d1
0x10032f794: mov      x3, #-2
0x10032f798: b        #0x10032f7c0  ; -> -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x5a8
0x10032f79c: adrp     x8, #0x1003d1000
0x10032f7a0: add      x8, x8, #0x120
0x10032f7a4: ldr      x2, [x8]
0x10032f7a8: adrp     x0, #0x1003c0000
0x10032f7ac: add      x0, x0, #0xee7
0x10032f7b0: adrp     x5, #0x1003f7000
0x10032f7b4: add      x5, x5, #0x508  ; STR 'Data Migration not complete.'
0x10032f7b8: mov      w1, #0x5d6
0x10032f7bc: mov      x3, #-1
0x10032f7c0: mov      x4, #0
0x10032f7c4: bl       #0x1002d7bd0  ; -> _createAndLogError
0x10032f7c8: mov      x29, x29
0x10032f7cc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f7d0: mov      x28, x0
0x10032f7d4: mov      x27, #0
0x10032f7d8: mov      x26, #0
0x10032f7dc: mov      x23, #0
0x10032f7e0: b        #0x10032f870  ; -> -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x658
0x10032f7e4: adrp     x8, #0x1003d1000
0x10032f7e8: add      x8, x8, #0x120
0x10032f7ec: ldr      x2, [x8]
0x10032f7f0: str      x23, [sp]
0x10032f7f4: adrp     x0, #0x1003c0000
0x10032f7f8: add      x0, x0, #0xee7
0x10032f7fc: adrp     x5, #0x1003f7000
0x10032f800: add      x5, x5, #0x768  ; STR 'Device is already activated (%@).'
0x10032f804: mov      w1, #0x5e0
0x10032f808: mov      x3, #-1
0x10032f80c: mov      x4, #0
0x10032f810: bl       #0x1002d7bd0  ; -> _createAndLogError
0x10032f814: mov      x29, x29
0x10032f818: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f81c: mov      x28, x0
0x10032f820: b        #0x10032f868  ; -> -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x650
0x10032f824: mov      x20, #0
0x10032f828: adrp     x8, #0x1003d1000
0x10032f82c: add      x8, x8, #0x120
0x10032f830: ldr      x2, [x8]
0x10032f834: adrp     x0, #0x1003c0000
0x10032f838: add      x0, x0, #0xee7
0x10032f83c: adrp     x5, #0x1003f7000
0x10032f840: add      x5, x5, #0x988  ; STR 'Invalid activation signature.'
0x10032f844: mov      w1, #0x5e5
0x10032f848: mov      x3, #-1
0x10032f84c: mov      x4, x20
0x10032f850: bl       #0x1002d7bd0  ; -> _createAndLogError
0x10032f854: mov      x29, x29
0x10032f858: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f85c: mov      x28, x0
0x10032f860: mov      x0, x20
0x10032f864: bl       #0x10034f00c  ; -> IMPORT _objc_release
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
0x10032f898: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f89c: mov      x0, x22
0x10032f8a0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f8a4: mov      x0, x26
0x10032f8a8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f8ac: mov      x0, x27
0x10032f8b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f8b4: mov      x0, x23
0x10032f8b8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f8bc: mov      x0, x25
0x10032f8c0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f8c4: mov      x0, x28
0x10032f8c8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f8cc: mov      x0, x21
0x10032f8d0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f8d4: ldr      x0, [sp, #0x30]
0x10032f8d8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f8dc: mov      x0, x19
0x10032f8e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f8e4: ldur     x8, [x29, #-0x60]
0x10032f8e8: adrp     x9, #0x1003fb000
0x10032f8ec: ldr      x9, [x9, #0x4a8]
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
0x10032f91c: adrp     x8, #0x1003d1000
0x10032f920: add      x8, x8, #0x120
0x10032f924: ldr      x2, [x8]
0x10032f928: adrp     x0, #0x1003c0000
0x10032f92c: add      x0, x0, #0xee7
0x10032f930: adrp     x5, #0x1003ee000
0x10032f934: add      x5, x5, #0x1c8  ; STR 'Failed to extract activation record.'
0x10032f938: mov      w1, #0x5eb
0x10032f93c: mov      x3, #-2
0x10032f940: mov      x4, x27
0x10032f944: bl       #0x1002d7bd0  ; -> _createAndLogError
0x10032f948: mov      x29, x29
0x10032f94c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f950: mov      x28, x0
0x10032f954: mov      x0, x27
0x10032f958: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032f95c: mov      x27, #0
0x10032f960: mov      x26, #0
0x10032f964: b        #0x10032fa10  ; -> -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7f8
0x10032f968: adrp     x8, #0x1003d1000
0x10032f96c: add      x8, x8, #0x120
0x10032f970: ldr      x2, [x8]
0x10032f974: adrp     x0, #0x1003c0000
0x10032f978: add      x0, x0, #0xee7
0x10032f97c: adrp     x5, #0x1003f7000
0x10032f980: add      x5, x5, #0x788  ; STR 'Invalid activation nonce.'
0x10032f984: mov      w1, #0x5f1
0x10032f988: mov      x3, #-1
0x10032f98c: mov      x4, #0
0x10032f990: bl       #0x1002d7bd0  ; -> _createAndLogError
0x10032f994: mov      x29, x29
0x10032f998: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f99c: mov      x28, x0
0x10032f9a0: mov      x0, x27
0x10032f9a4: b        #0x10032fa08  ; -> -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7f0
0x10032f9a8: adrp     x8, #0x1003d1000
0x10032f9ac: add      x8, x8, #0x120
0x10032f9b0: ldr      x20, [x8]
0x10032f9b4: mov      x0, x24
0x10032f9b8: bl       #0x10034f720  ; -> _objc_msgSend$activationSessionClientName
0x10032f9bc: mov      x29, x29
0x10032f9c0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f9c4: mov      x24, x0
0x10032f9c8: stp      x22, x0, [sp]
0x10032f9cc: adrp     x0, #0x1003c0000
0x10032f9d0: add      x0, x0, #0xee7
0x10032f9d4: adrp     x5, #0x1003f7000
0x10032f9d8: add      x5, x5, #0x7a8  ; STR 'Invalid activation session (actual, expected): (%@, %@)'
0x10032f9dc: mov      w1, #0x5f8
0x10032f9e0: mov      x2, x20
0x10032f9e4: mov      x3, #-1
0x10032f9e8: mov      x4, #0
0x10032f9ec: bl       #0x1002d7bd0  ; -> _createAndLogError
0x10032f9f0: mov      x29, x29
0x10032f9f4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032f9f8: mov      x28, x0
0x10032f9fc: ldr      x0, [sp, #0x28]
0x10032fa00: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032fa04: mov      x0, x24
0x10032fa08: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032fa0c: mov      x27, #0
0x10032fa10: mov      x20, #0
0x10032fa14: b        #0x10032f878  ; -> -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x660
0x10032fa18: mov      x0, x24
0x10032fa1c: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032fa20: mov      x29, x29
0x10032fa24: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032fa28: mov      x24, x0
0x10032fa2c: str      x28, [sp]
0x10032fa30: adrp     x3, #0x1003c0000
0x10032fa34: add      x3, x3, #0xee7
0x10032fa38: adrp     x6, #0x1003ec000
0x10032fa3c: add      x6, x6, #0x588  ; STR '%@'
0x10032fa40: mov      w1, #4
0x10032fa44: mov      x2, #-1
0x10032fa48: mov      w4, #0x60a
0x10032fa4c: mov      x5, #0
0x10032fa50: bl       #0x10030dbb0  ; -> _writeSplunkLog
0x10032fa54: mov      x0, x24
0x10032fa58: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032fa5c: adrp     x8, #0x1003d1000
0x10032fa60: add      x8, x8, #0x120
0x10032fa64: ldr      x2, [x8]
0x10032fa68: adrp     x5, #0x1003ee000
0x10032fa6c: add      x5, x5, #0x228  ; STR 'Failed to activate device.'
0x10032fa70: adrp     x0, #0x1003c0000
0x10032fa74: add      x0, x0, #0xee7
0x10032fa78: mov      w1, #0x60b
0x10032fa7c: mov      x3, #-1
0x10032fa80: mov      x4, x28
0x10032fa84: bl       #0x1002d7bd0  ; -> _createAndLogError
0x10032fa88: mov      x29, x29
0x10032fa8c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032fa90: mov      x24, x0
0x10032fa94: mov      x0, x28
0x10032fa98: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032fa9c: mov      x28, x24
0x10032faa0: b        #0x10032f878  ; -> -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x660
0x10032faa4: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail

# --- string refs ---
0x10032f3bc STR 'Activation (session) requested by %@'
0x10032f608 STR 'Activation message:\n%@'
0x10032f78c STR 'Invalid input.'
0x10032f7b4 STR 'Data Migration not complete.'
0x10032f800 STR 'Device is already activated (%@).'
0x10032f840 STR 'Invalid activation signature.'
0x10032f934 STR 'Failed to extract activation record.'
0x10032f980 STR 'Invalid activation nonce.'
0x10032f9d8 STR 'Invalid activation session (actual, expected): (%@, %@)'
0x10032fa3c STR '%@'
0x10032fa6c STR 'Failed to activate device.'

# --- calls ---
0x10032f25c bl IMPORT _objc_retain
0x10032f268 bl IMPORT _objc_retain
0x10032f274 bl IMPORT _objc_retain
0x10032f280 bl _objc_msgSend$callingProcessName
0x10032f288 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f290 bl _copySignpostLoggingHandle
0x10032f298 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f2a0 bl IMPORT _os_signpost_enabled
0x10032f2ac bl IMPORT _objc_release
0x10032f2c8 bl _copySignpostLoggingHandle
0x10032f2d0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f2dc bl IMPORT _os_signpost_id_make_with_pointer
0x10032f2e8 bl IMPORT _objc_release
0x10032f2ec bl _copySignpostLoggingHandle
0x10032f2f4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f30c bl IMPORT _os_signpost_enabled
0x10032f344 bl IMPORT __os_signpost_emit_with_name_impl
0x10032f34c bl IMPORT _objc_release
0x10032f39c bl IMPORT _objc_retainBlock
0x10032f3a8 bl IMPORT _objc_release
0x10032f3c4 bl _maLog
0x10032f3d4 bl _objc_msgSend$dark
0x10032f3dc bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f3e4 bl _dataMigrationCompleted
0x10032f3f0 bl IMPORT _objc_release
0x10032f3fc bl _objc_msgSend$dark
0x10032f404 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f41c bl _data_ark_copy
0x10032f424 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f42c bl _isNSString
0x10032f434 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f440 bl IMPORT _objc_release
0x10032f448 bl IMPORT _objc_release
0x10032f460 bl IMPORT _objc_retain
0x10032f470 bl _objc_msgSend$isEqualToString:
0x10032f490 bl _objc_msgSend$validateActivationDataSignature:activationSignature:withError:
0x10032f49c bl IMPORT _objc_retain
0x10032f4b4 bl _getSessionActivationRecordFromData
0x10032f4bc bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f4c8 bl IMPORT _objc_retain
0x10032f4d4 bl IMPORT _objc_release
0x10032f4e0 bl _objc_msgSend$activationNonce
0x10032f4e8 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f500 bl _objc_msgSend$setActivationNonce:
0x10032f508 bl _objc_msgSend$activationSessionClientName
0x10032f510 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f51c bl _objc_msgSend$isEqualToString:
0x10032f528 bl IMPORT _objc_release
0x10032f554 bl _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x10032f55c bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f564 bl _objc_msgSend$mutableCopy
0x10032f570 bl IMPORT _objc_release
0x10032f580 bl _objc_msgSend$dark
0x10032f588 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f590 bl _copy_activation_record
0x10032f598 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f5ac bl _objc_msgSend$numberWithInt:
0x10032f5b4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f5c0 bl IMPORT _objc_release
0x10032f5c8 bl IMPORT _objc_release
0x10032f5e0 bl _objc_msgSend$setObject:forKeyedSubscript:
0x10032f5e8 bl _dictionary_to_xml
0x10032f5f0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f610 bl _maLog
0x10032f618 bl IMPORT _objc_release
0x10032f620 bl _objc_msgSend$dark
0x10032f628 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f658 bl _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x10032f660 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f680 bl _handle_activate
0x10032f68c bl IMPORT _objc_retain
0x10032f698 bl IMPORT _objc_release
0x10032f6a0 bl IMPORT _objc_release
0x10032f6a8 bl IMPORT _objc_release
0x10032f6b4 bl _device_supports_dcrt_oob
0x10032f6c0 bl _objc_msgSend$dark
0x10032f6c8 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f6dc bl _objc_msgSend$UTF8String
0x10032f718 bl _scheduleXPCActivity
0x10032f720 bl IMPORT _objc_release
0x10032f728 bl _objc_msgSend$dark
0x10032f730 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f744 bl _objc_msgSend$UTF8String
0x10032f764 bl _scheduleXPCActivity
0x10032f76c bl IMPORT _objc_release
0x10032f770 b -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x660
0x10032f798 b -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x5a8
0x10032f7c4 bl _createAndLogError
0x10032f7cc bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f7e0 b -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x658
0x10032f810 bl _createAndLogError
0x10032f818 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f820 b -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x650
0x10032f850 bl _createAndLogError
0x10032f858 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f864 bl IMPORT _objc_release
0x10032f898 bl IMPORT _objc_release
0x10032f8a0 bl IMPORT _objc_release
0x10032f8a8 bl IMPORT _objc_release
0x10032f8b0 bl IMPORT _objc_release
0x10032f8b8 bl IMPORT _objc_release
0x10032f8c0 bl IMPORT _objc_release
0x10032f8c8 bl IMPORT _objc_release
0x10032f8d0 bl IMPORT _objc_release
0x10032f8d8 bl IMPORT _objc_release
0x10032f8e0 bl IMPORT _objc_release
0x10032f944 bl _createAndLogError
0x10032f94c bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f958 bl IMPORT _objc_release
0x10032f964 b -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7f8
0x10032f990 bl _createAndLogError
0x10032f998 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f9a4 b -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x7f0
0x10032f9b8 bl _objc_msgSend$activationSessionClientName
0x10032f9c0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032f9ec bl _createAndLogError
0x10032f9f4 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032fa00 bl IMPORT _objc_release
0x10032fa08 bl IMPORT _objc_release
0x10032fa14 b -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x660
0x10032fa1c bl _objc_msgSend$dark
0x10032fa24 bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032fa50 bl _writeSplunkLog
0x10032fa58 bl IMPORT _objc_release
0x10032fa84 bl _createAndLogError
0x10032fa8c bl IMPORT _objc_retainAutoreleasedReturnValue
0x10032fa98 bl IMPORT _objc_release
0x10032faa0 b -[MobileActivationDaemon handleActivationInfoWithSession:activationSignature:completionBlock:]+0x660
0x10032faa4 bl IMPORT ___stack_chk_fail
