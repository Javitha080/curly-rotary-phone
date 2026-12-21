# range_10032a4fc_10032aa5c  0x10032a4fc..0x10032aa5c  (0x560 bytes, 344 insns)
0x10032a4fc: pacibsp  
0x10032a500: sub      sp, sp, #0xb0
0x10032a504: stp      x24, x23, [sp, #0x70]
0x10032a508: stp      x22, x21, [sp, #0x80]
0x10032a50c: stp      x20, x19, [sp, #0x90]
0x10032a510: stp      x29, x30, [sp, #0xa0]
0x10032a514: add      x29, sp, #0xa0
0x10032a518: mov      x21, x0
0x10032a51c: adrp     x8, #0x1003fb000
0x10032a520: ldr      x8, [x8, #0x4a8]
0x10032a524: ldr      x8, [x8]
0x10032a528: stur     x8, [x29, #-0x38]
0x10032a52c: mov      x0, x3
0x10032a530: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032a534: mov      x19, x0
0x10032a538: mov      x0, x21
0x10032a53c: bl       #0x10034fb00  ; -> _objc_msgSend$callingProcessName
0x10032a540: mov      x29, x29
0x10032a544: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a548: mov      x20, x0
0x10032a54c: bl       #0x100338cec  ; -> _copySignpostLoggingHandle
0x10032a550: mov      x29, x29
0x10032a554: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a558: mov      x22, x0
0x10032a55c: bl       #0x10034f11c  ; -> IMPORT _os_signpost_enabled
0x10032a560: mov      x23, x0
0x10032a564: mov      x0, x22
0x10032a568: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a56c: cbz      w23, #0x10032a668
0x10032a570: mov      x22, #-0x1111111111111112
0x10032a574: movk     x22, #0xb2b2, lsl #16
0x10032a578: movk     x22, #0xb0b5, lsl #32
0x10032a57c: cmp      x19, x22
0x10032a580: b.eq     #0x10032a5a8
0x10032a584: bl       #0x100338cec  ; -> _copySignpostLoggingHandle
0x10032a588: mov      x29, x29
0x10032a58c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a590: mov      x23, x0
0x10032a594: mov      x1, x19
0x10032a598: bl       #0x10034f12c  ; -> IMPORT _os_signpost_id_make_with_pointer
0x10032a59c: mov      x22, x0
0x10032a5a0: mov      x0, x23
0x10032a5a4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a5a8: bl       #0x100338cec  ; -> _copySignpostLoggingHandle
0x10032a5ac: mov      x29, x29
0x10032a5b0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a5b4: mov      x23, x0
0x10032a5b8: sub      x8, x22, #1
0x10032a5bc: cmn      x8, #3
0x10032a5c0: b.hi     #0x10032a604
0x10032a5c4: mov      x0, x23
0x10032a5c8: bl       #0x10034f11c  ; -> IMPORT _os_signpost_enabled
0x10032a5cc: cbz      w0, #0x10032a604
0x10032a5d0: strh     wzr, [sp, #0x50]
0x10032a5d4: adrp     x0, #0x100000000
0x10032a5d8: add      x0, x0, #0
0x10032a5dc: adrp     x4, #0x1003c8000
0x10032a5e0: add      x4, x4, #0x202
0x10032a5e4: adrp     x5, #0x1003c8000
0x10032a5e8: add      x5, x5, #0x1ec
0x10032a5ec: add      x6, sp, #0x50
0x10032a5f0: mov      x1, x23
0x10032a5f4: mov      w2, #1
0x10032a5f8: mov      x3, x22
0x10032a5fc: mov      w7, #2
0x10032a600: bl       #0x10034e87c  ; -> IMPORT __os_signpost_emit_with_name_impl
0x10032a604: mov      x0, x23
0x10032a608: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a60c: add      x8, sp, #0x20
0x10032a610: adrp     x16, #0x1003fb000
0x10032a614: ldr      x16, [x16, #0x498]
0x10032a618: mov      x17, x8
0x10032a61c: movk     x17, #0x6ae1, lsl #48
0x10032a620: pacda    x16, x17
0x10032a624: str      x16, [sp, #0x20]
0x10032a628: adrp     x9, #0x100353000
0x10032a62c: ldr      d0, [x9, #0x8a0]
0x10032a630: str      d0, [sp, #0x28]
0x10032a634: add      x8, x8, #0x10
0x10032a638: adrp     x9, #0x1003d2000
0x10032a63c: add      x9, x9, #0x278
0x10032a640: adrp     x16, #0x10032a000
0x10032a644: add      x16, x16, #0x840
0x10032a648: pacia    x16, x8
0x10032a64c: stp      x16, x9, [sp, #0x30]
0x10032a650: stp      x19, x22, [sp, #0x40]
0x10032a654: add      x0, sp, #0x20
0x10032a658: bl       #0x10034f05c  ; -> IMPORT _objc_retainBlock
0x10032a65c: mov      x19, x0
0x10032a660: ldr      x0, [sp, #0x40]
0x10032a664: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a668: bl       #0x100325898  ; -> _data_migration_supported
0x10032a66c: cbz      w0, #0x10032a6ec
0x10032a670: bl       #0x100325820  ; -> _is_erase_installed_build
0x10032a674: adrp     x8, #0x1003f7000
0x10032a678: add      x8, x8, #0x448  ; STR 'upgrade-install'
0x10032a67c: adrp     x9, #0x1003f7000
0x10032a680: add      x9, x9, #0x428  ; STR 'erase-install'
0x10032a684: cmp      w0, #0
0x10032a688: csel     x8, x9, x8, ne
0x10032a68c: adrp     x0, #0x1003c0000
0x10032a690: add      x0, x0, #0x308
0x10032a694: stp      x20, x8, [sp]
0x10032a698: adrp     x2, #0x1003f7000
0x10032a69c: add      x2, x2, #0x408  ; STR 'Data migration requested by %@ (%@)'
0x10032a6a0: mov      w1, #1
0x10032a6a4: bl       #0x1002d7aec  ; -> _maLog
0x10032a6a8: adrp     x8, #0x1003d1000
0x10032a6ac: add      x8, x8, #0x2c8
0x10032a6b0: ldr      x22, [x8]
0x10032a6b4: mov      x0, x21
0x10032a6b8: mov      x2, x22
0x10032a6bc: bl       #0x100350e20  ; -> _objc_msgSend$isEntitled:
0x10032a6c0: tbz      w0, #0, #0x10032a6f4
0x10032a6c4: mov      x0, x21
0x10032a6c8: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032a6cc: mov      x29, x29
0x10032a6d0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a6d4: mov      x22, x0
0x10032a6d8: bl       #0x1002f49ec  ; -> _preSydroDataMigrationCompleted
0x10032a6dc: mov      x23, x0
0x10032a6e0: mov      x0, x22
0x10032a6e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a6e8: tbz      w23, #0, #0x10032a7d4
0x10032a6ec: mov      x21, #0
0x10032a6f0: b        #0x10032a774  ; -> -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x278
0x10032a6f4: adrp     x8, #0x1003d1000
0x10032a6f8: add      x8, x8, #0x120
0x10032a6fc: ldr      x23, [x8]
0x10032a700: stur     x22, [x29, #-0x48]
0x10032a704: adrp     x8, #0x1003fb000
0x10032a708: ldr      x8, [x8, #0x198]
0x10032a70c: stur     x8, [x29, #-0x40]
0x10032a710: adrp     x8, #0x1003fb000
0x10032a714: ldr      x0, [x8, #0x138]
0x10032a718: sub      x2, x29, #0x40
0x10032a71c: sub      x3, x29, #0x48
0x10032a720: mov      w4, #1
0x10032a724: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x10032a728: mov      x29, x29
0x10032a72c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a730: mov      x21, x0
0x10032a734: str      x0, [sp]
0x10032a738: adrp     x0, #0x1003c0000
0x10032a73c: add      x0, x0, #0x308
0x10032a740: adrp     x5, #0x1003f7000
0x10032a744: add      x5, x5, #0x468  ; STR 'Client is missing required entitlement: %@'
0x10032a748: mov      w1, #0x234
0x10032a74c: mov      x2, x23
0x10032a750: mov      x3, #-7
0x10032a754: mov      x4, #0
0x10032a758: bl       #0x1002d7bd0  ; -> _createAndLogError
0x10032a75c: mov      x29, x29
0x10032a760: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a764: mov      x22, x0
0x10032a768: mov      x0, x21
0x10032a76c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a770: mov      x21, x22
0x10032a774: mov      x8, x19
0x10032a778: ldr      x9, [x8, #0x10]!
0x10032a77c: mov      x0, x19
0x10032a780: mov      x1, #0
0x10032a784: mov      x2, x21
0x10032a788: blraa    x9, x8
0x10032a78c: mov      x0, x20
0x10032a790: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a794: mov      x0, x21
0x10032a798: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a79c: mov      x0, x19
0x10032a7a0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a7a4: ldur     x8, [x29, #-0x38]
0x10032a7a8: adrp     x9, #0x1003fb000
0x10032a7ac: ldr      x9, [x9, #0x4a8]
0x10032a7b0: ldr      x9, [x9]
0x10032a7b4: cmp      x9, x8
0x10032a7b8: b.ne     #0x10032a83c
0x10032a7bc: ldp      x29, x30, [sp, #0xa0]
0x10032a7c0: ldp      x20, x19, [sp, #0x90]
0x10032a7c4: ldp      x22, x21, [sp, #0x80]
0x10032a7c8: ldp      x24, x23, [sp, #0x70]
0x10032a7cc: add      sp, sp, #0xb0
0x10032a7d0: retab    
0x10032a7d4: mov      x0, x21
0x10032a7d8: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032a7dc: mov      x29, x29
0x10032a7e0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a7e4: mov      x22, x0
0x10032a7e8: str      xzr, [sp, #0x18]
0x10032a7ec: add      x1, sp, #0x18
0x10032a7f0: bl       #0x1002f20f4  ; -> _performMigration
0x10032a7f4: mov      x23, x0
0x10032a7f8: ldr      x0, [sp, #0x18]
0x10032a7fc: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032a800: mov      x21, x0
0x10032a804: mov      x0, x22
0x10032a808: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a80c: tbnz     w23, #0, #0x10032a774
0x10032a810: adrp     x8, #0x1003d1000
0x10032a814: add      x8, x8, #0x120
0x10032a818: ldr      x2, [x8]
0x10032a81c: adrp     x0, #0x1003c0000
0x10032a820: add      x0, x0, #0x308
0x10032a824: adrp     x5, #0x1003f7000
0x10032a828: add      x5, x5, #0x488  ; STR 'Failed to perform migration.'
0x10032a82c: mov      w1, #0x240
0x10032a830: mov      x3, #-1
0x10032a834: mov      x4, x21
0x10032a838: b        #0x10032a758  ; -> -[MobileActivationDaemon performMigrationWithCompletion:completion:]+0x25c
0x10032a83c: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail
0x10032a840: pacibsp  
0x10032a844: sub      sp, sp, #0x40
0x10032a848: stp      x22, x21, [sp, #0x10]
0x10032a84c: stp      x20, x19, [sp, #0x20]
0x10032a850: stp      x29, x30, [sp, #0x30]
0x10032a854: add      x29, sp, #0x30
0x10032a858: mov      x20, x2
0x10032a85c: mov      x22, x0
0x10032a860: mov      x0, x1
0x10032a864: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032a868: mov      x19, x0
0x10032a86c: mov      x0, x20
0x10032a870: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032a874: mov      x20, x0
0x10032a878: ldr      x0, [x22, #0x20]
0x10032a87c: cbz      x0, #0x10032a894
0x10032a880: mov      x8, x0
0x10032a884: ldr      x9, [x8, #0x10]!
0x10032a888: mov      x1, x19
0x10032a88c: mov      x2, x20
0x10032a890: blraa    x9, x8
0x10032a894: bl       #0x100338cec  ; -> _copySignpostLoggingHandle
0x10032a898: mov      x29, x29
0x10032a89c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a8a0: mov      x21, x0
0x10032a8a4: ldr      x22, [x22, #0x28]
0x10032a8a8: sub      x8, x22, #1
0x10032a8ac: cmn      x8, #3
0x10032a8b0: b.hi     #0x10032a8f4
0x10032a8b4: mov      x0, x21
0x10032a8b8: bl       #0x10034f11c  ; -> IMPORT _os_signpost_enabled
0x10032a8bc: cbz      w0, #0x10032a8f4
0x10032a8c0: strh     wzr, [sp]
0x10032a8c4: adrp     x0, #0x100000000
0x10032a8c8: add      x0, x0, #0
0x10032a8cc: adrp     x4, #0x1003c8000
0x10032a8d0: add      x4, x4, #0x202
0x10032a8d4: adrp     x5, #0x1003c8000
0x10032a8d8: add      x5, x5, #0x1ec
0x10032a8dc: mov      x6, sp
0x10032a8e0: mov      x1, x21
0x10032a8e4: mov      w2, #2
0x10032a8e8: mov      x3, x22
0x10032a8ec: mov      w7, #2
0x10032a8f0: bl       #0x10034e87c  ; -> IMPORT __os_signpost_emit_with_name_impl
0x10032a8f4: mov      x0, x21
0x10032a8f8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a8fc: mov      x0, x20
0x10032a900: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a904: mov      x0, x19
0x10032a908: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a90c: ldp      x29, x30, [sp, #0x30]
0x10032a910: ldp      x20, x19, [sp, #0x20]
0x10032a914: ldp      x22, x21, [sp, #0x10]
0x10032a918: add      sp, sp, #0x40
0x10032a91c: retab    
0x10032a920: pacibsp  
0x10032a924: sub      sp, sp, #0x40
0x10032a928: stp      x22, x21, [sp, #0x10]
0x10032a92c: stp      x20, x19, [sp, #0x20]
0x10032a930: stp      x29, x30, [sp, #0x30]
0x10032a934: add      x29, sp, #0x30
0x10032a938: mov      x20, x0
0x10032a93c: mov      x0, x2
0x10032a940: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x10032a944: mov      x19, x0
0x10032a948: mov      x0, x20
0x10032a94c: bl       #0x10034fb00  ; -> _objc_msgSend$callingProcessName
0x10032a950: mov      x29, x29
0x10032a954: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a958: mov      x21, x0
0x10032a95c: adrp     x0, #0x1003c0000
0x10032a960: add      x0, x0, #0x4c3
0x10032a964: str      x21, [sp]
0x10032a968: adrp     x2, #0x1003f7000
0x10032a96c: add      x2, x2, #0x4e8  ; STR 'Deactivation requested by %@'
0x10032a970: mov      w1, #1
0x10032a974: bl       #0x1002d7aec  ; -> _maLog
0x10032a978: mov      x0, x21
0x10032a97c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a980: mov      x0, x20
0x10032a984: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032a988: mov      x29, x29
0x10032a98c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a990: mov      x21, x0
0x10032a994: bl       #0x100002290  ; -> _dataMigrationCompleted
0x10032a998: mov      x22, x0
0x10032a99c: mov      x0, x21
0x10032a9a0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a9a4: tbz      w22, #0, #0x10032a9d8
0x10032a9a8: mov      x0, x20
0x10032a9ac: bl       #0x1003501c0  ; -> _objc_msgSend$dark
0x10032a9b0: mov      x29, x29
0x10032a9b4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032a9b8: mov      x20, x0
0x10032a9bc: mov      w1, #1
0x10032a9c0: bl       #0x1002fc178  ; -> _handle_deactivate
0x10032a9c4: mov      x0, x20
0x10032a9c8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032a9cc: mov      x20, #0
0x10032a9d0: cbnz     x19, #0x10032aa14
0x10032a9d4: b        #0x10032aa2c  ; -> -[MobileActivationDaemon deactivateDeviceWithCompletionBlock:]+0x10c
0x10032a9d8: adrp     x8, #0x1003d1000
0x10032a9dc: add      x8, x8, #0x120
0x10032a9e0: ldr      x2, [x8]
0x10032a9e4: adrp     x0, #0x1003c0000
0x10032a9e8: add      x0, x0, #0x4c3
0x10032a9ec: adrp     x5, #0x1003f7000
0x10032a9f0: add      x5, x5, #0x508  ; STR 'Data Migration not complete.'
0x10032a9f4: mov      w1, #0x28e
0x10032a9f8: mov      x3, #-1
0x10032a9fc: mov      x4, #0
0x10032aa00: bl       #0x1002d7bd0  ; -> _createAndLogError
0x10032aa04: mov      x29, x29
0x10032aa08: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x10032aa0c: mov      x20, x0
0x10032aa10: cbz      x19, #0x10032aa2c
0x10032aa14: mov      x8, x19
0x10032aa18: ldr      x9, [x8, #0x10]!
0x10032aa1c: mov      x0, x19
0x10032aa20: mov      x1, #0
0x10032aa24: mov      x2, x20
0x10032aa28: blraa    x9, x8
0x10032aa2c: mov      x0, x20
0x10032aa30: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x10032aa34: mov      x0, x19
0x10032aa38: ldp      x29, x30, [sp, #0x30]
0x10032aa3c: ldp      x20, x19, [sp, #0x20]
0x10032aa40: ldp      x22, x21, [sp, #0x10]
0x10032aa44: add      sp, sp, #0x40
0x10032aa48: autibsp  
0x10032aa4c: eor      x16, x30, x30, lsl #1
0x10032aa50: tbz      x16, #0x3e, #0x10032aa58
0x10032aa54: brk      #0xc471
0x10032aa58: b        #0x10034f00c  ; -> IMPORT _objc_release
