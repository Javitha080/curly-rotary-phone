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