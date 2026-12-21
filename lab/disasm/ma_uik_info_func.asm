# range_1002dc2d4_1002dd300  0x1002dc2d4..0x1002dd300  (0x102c bytes, 1035 insns)
0x1002dc2d4: pacibsp  
0x1002dc2d8: sub      sp, sp, #0xf0
0x1002dc2dc: stp      x28, x27, [sp, #0x90]
0x1002dc2e0: stp      x26, x25, [sp, #0xa0]
0x1002dc2e4: stp      x24, x23, [sp, #0xb0]
0x1002dc2e8: stp      x22, x21, [sp, #0xc0]
0x1002dc2ec: stp      x20, x19, [sp, #0xd0]
0x1002dc2f0: stp      x29, x30, [sp, #0xe0]
0x1002dc2f4: add      x29, sp, #0xe0
0x1002dc2f8: mov      x23, x1
0x1002dc2fc: adrp     x8, #0x1003fb000
0x1002dc300: ldr      x8, [x8, #0x4a8]
0x1002dc304: ldr      x8, [x8]
0x1002dc308: stur     x8, [x29, #-0x58]
0x1002dc30c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dc310: mov      x19, x0
0x1002dc314: cbz      x0, #0x1002dc3b4
0x1002dc318: adrp     x8, #0x1003d1000
0x1002dc31c: add      x8, x8, #0x450
0x1002dc320: ldr      x20, [x8]
0x1002dc324: mov      x0, x19
0x1002dc328: mov      x2, x20
0x1002dc32c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002dc330: mov      x29, x29
0x1002dc334: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc338: mov      x21, x0
0x1002dc33c: cbz      x0, #0x1002dc3b8
0x1002dc340: mov      x0, x21
0x1002dc344: bl       #0x10000240c  ; -> _isNSNumber
0x1002dc348: mov      x29, x29
0x1002dc34c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc350: mov      x22, x0
0x1002dc354: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc358: cbnz     x22, #0x1002dc3b8
0x1002dc35c: adrp     x8, #0x1003d1000
0x1002dc360: add      x8, x8, #0x120
0x1002dc364: ldr      x2, [x8]
0x1002dc368: str      x20, [sp]
0x1002dc36c: adrp     x0, #0x1003b5000
0x1002dc370: add      x0, x0, #0x35c
0x1002dc374: adrp     x5, #0x1003ec000
0x1002dc378: add      x5, x5, #0x808  ; STR 'Invalid option (%@).'
0x1002dc37c: mov      w1, #0xb48
0x1002dc380: mov      x3, #-2
0x1002dc384: mov      x4, #0
0x1002dc388: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dc38c: mov      x29, x29
0x1002dc390: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc394: mov      x25, x0
0x1002dc398: mov      x26, #0
0x1002dc39c: str      xzr, [sp, #0x20]
0x1002dc3a0: mov      x27, #0
0x1002dc3a4: mov      x24, #0
0x1002dc3a8: mov      x20, #0
0x1002dc3ac: mov      x28, #0
0x1002dc3b0: b        #0x1002dc744  ; -> _copy_uik_certificate_info+0x470
0x1002dc3b4: mov      x21, #0
0x1002dc3b8: mov      x0, x21
0x1002dc3bc: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002dc3c0: cmp      w0, #0
0x1002dc3c4: mov      w8, #2
0x1002dc3c8: cinc     w0, w8, eq
0x1002dc3cc: str      xzr, [sp, #0x30]
0x1002dc3d0: add      x2, sp, #0x30
0x1002dc3d4: mov      x1, #0
0x1002dc3d8: bl       #0x100322260  ; -> _security_copy_system_key
0x1002dc3dc: mov      x24, x0
0x1002dc3e0: ldr      x0, [sp, #0x30]
0x1002dc3e4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dc3e8: mov      x20, x0
0x1002dc3ec: cbz      x24, #0x1002dc634
0x1002dc3f0: str      x23, [sp, #0x10]
0x1002dc3f4: str      x20, [sp, #0x28]
0x1002dc3f8: add      x3, sp, #0x28
0x1002dc3fc: mov      x0, x24
0x1002dc400: mov      w1, #0
0x1002dc404: mov      x2, #0
0x1002dc408: bl       #0x100322880  ; -> _security_create_system_key_attestation
0x1002dc40c: mov      x29, x29
0x1002dc410: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc414: mov      x22, x0
0x1002dc418: ldr      x0, [sp, #0x28]
0x1002dc41c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dc420: mov      x25, x0
0x1002dc424: mov      x0, x20
0x1002dc428: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc42c: str      x22, [sp, #0x18]
0x1002dc430: cbz      x22, #0x1002dc690
0x1002dc434: adrp     x23, #0x1003fb000
0x1002dc438: ldr      x0, [x23, #0x40]
0x1002dc43c: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dc440: mov      x29, x29
0x1002dc444: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc448: mov      x20, x0
0x1002dc44c: adrp     x22, #0x1003ed000
0x1002dc450: add      x22, x22, #0x2e8  ; STR 'BluetoothAddress'
0x1002dc454: mov      x2, x22
0x1002dc458: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002dc45c: mov      x26, x0
0x1002dc460: mov      x0, x20
0x1002dc464: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc468: str      x26, [sp, #0x20]
0x1002dc46c: mov      x0, x26
0x1002dc470: bl       #0x100002480  ; -> _isNSString
0x1002dc474: mov      x29, x29
0x1002dc478: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc47c: mov      x20, x0
0x1002dc480: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc484: cbz      x20, #0x1002dc6e4
0x1002dc488: ldr      x0, [x23, #0x40]
0x1002dc48c: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dc490: mov      x29, x29
0x1002dc494: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc498: mov      x20, x0
0x1002dc49c: adrp     x2, #0x1003ed000
0x1002dc4a0: add      x2, x2, #0x328  ; STR 'WifiAddress'
0x1002dc4a4: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002dc4a8: mov      x26, x0
0x1002dc4ac: mov      x0, x20
0x1002dc4b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc4b4: mov      x0, x26
0x1002dc4b8: bl       #0x100002480  ; -> _isNSString
0x1002dc4bc: mov      x29, x29
0x1002dc4c0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc4c4: mov      x20, x0
0x1002dc4c8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc4cc: cbz      x20, #0x1002dc7ec
0x1002dc4d0: ldr      x0, [x23, #0x40]
0x1002dc4d4: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dc4d8: mov      x29, x29
0x1002dc4dc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc4e0: mov      x20, x0
0x1002dc4e4: adrp     x2, #0x1003ed000
0x1002dc4e8: add      x2, x2, #0x368  ; STR 'EthernetMacAddress'
0x1002dc4ec: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002dc4f0: mov      x27, x0
0x1002dc4f4: mov      x0, x20
0x1002dc4f8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc4fc: mov      x0, x27
0x1002dc500: bl       #0x100002480  ; -> _isNSString
0x1002dc504: mov      x29, x29
0x1002dc508: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc50c: mov      x20, x0
0x1002dc510: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc514: cbz      x20, #0x1002dc83c
0x1002dc518: ldr      x0, [x23, #0x40]
0x1002dc51c: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dc520: mov      x29, x29
0x1002dc524: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc528: mov      x20, x0
0x1002dc52c: adrp     x2, #0x1003ed000
0x1002dc530: add      x2, x2, #0x3a8  ; STR 'BoardId'
0x1002dc534: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002dc538: mov      x28, x0
0x1002dc53c: mov      x0, x20
0x1002dc540: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc544: mov      x0, x28
0x1002dc548: bl       #0x10000240c  ; -> _isNSNumber
0x1002dc54c: mov      x29, x29
0x1002dc550: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc554: mov      x20, x0
0x1002dc558: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc55c: cbz      x20, #0x1002dc898
0x1002dc560: ldr      x0, [x23, #0x40]
0x1002dc564: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dc568: mov      x29, x29
0x1002dc56c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc570: mov      x23, x0
0x1002dc574: adrp     x2, #0x1003ed000
0x1002dc578: add      x2, x2, #0x3e8  ; STR 'ChipID'
0x1002dc57c: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1002dc580: mov      x20, x0
0x1002dc584: mov      x0, x23
0x1002dc588: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc58c: mov      x0, x20
0x1002dc590: bl       #0x10000240c  ; -> _isNSNumber
0x1002dc594: mov      x29, x29
0x1002dc598: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc59c: mov      x23, x0
0x1002dc5a0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc5a4: cbz      x23, #0x1002dc8bc
0x1002dc5a8: adrp     x8, #0x1003d1000
0x1002dc5ac: add      x8, x8, #0xab0
0x1002dc5b0: ldr      x8, [x8]
0x1002dc5b4: stp      x8, x22, [sp, #0x38]
0x1002dc5b8: ldp      x9, x8, [sp, #0x18]
0x1002dc5bc: stp      x9, x8, [sp, #0x60]
0x1002dc5c0: adrp     x8, #0x1003ed000
0x1002dc5c4: add      x9, x8, #0x328  ; STR 'WifiAddress'
0x1002dc5c8: adrp     x8, #0x1003ed000
0x1002dc5cc: add      x8, x8, #0x3a8  ; STR 'BoardId'
0x1002dc5d0: stp      x9, x8, [sp, #0x48]
0x1002dc5d4: stp      x26, x28, [sp, #0x70]
0x1002dc5d8: adrp     x8, #0x1003ed000
0x1002dc5dc: add      x8, x8, #0x3e8  ; STR 'ChipID'
0x1002dc5e0: str      x8, [sp, #0x58]
0x1002dc5e4: str      x20, [sp, #0x80]
0x1002dc5e8: adrp     x8, #0x1003fb000
0x1002dc5ec: ldr      x0, [x8, #0x138]
0x1002dc5f0: add      x2, sp, #0x60
0x1002dc5f4: add      x3, sp, #0x38
0x1002dc5f8: mov      w4, #5
0x1002dc5fc: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002dc600: mov      x29, x29
0x1002dc604: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc608: mov      x23, x0
0x1002dc60c: bl       #0x100351360  ; -> _objc_msgSend$mutableCopy
0x1002dc610: mov      x22, x0
0x1002dc614: mov      x0, x23
0x1002dc618: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc61c: adrp     x3, #0x1003ed000
0x1002dc620: add      x3, x3, #0x368  ; STR 'EthernetMacAddress'
0x1002dc624: mov      x0, x22
0x1002dc628: mov      x2, x27
0x1002dc62c: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002dc630: b        #0x1002dc738  ; -> _copy_uik_certificate_info+0x464
0x1002dc634: adrp     x8, #0x1003d1000
0x1002dc638: add      x8, x8, #0x120
0x1002dc63c: ldr      x2, [x8]
0x1002dc640: adrp     x0, #0x1003b5000
0x1002dc644: add      x0, x0, #0x35c
0x1002dc648: adrp     x5, #0x1003ec000
0x1002dc64c: add      x5, x5, #0x628  ; STR 'Failed to copy UIK.'
0x1002dc650: mov      w1, #0xb52
0x1002dc654: mov      x3, #-1
0x1002dc658: mov      x4, x20
0x1002dc65c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dc660: mov      x29, x29
0x1002dc664: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc668: mov      x25, x0
0x1002dc66c: mov      x0, x20
0x1002dc670: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc674: mov      x26, #0
0x1002dc678: str      xzr, [sp, #0x20]
0x1002dc67c: mov      x27, #0
0x1002dc680: mov      x20, #0
0x1002dc684: mov      x28, #0
0x1002dc688: mov      x22, #0
0x1002dc68c: b        #0x1002dc744  ; -> _copy_uik_certificate_info+0x470
0x1002dc690: adrp     x8, #0x1003d1000
0x1002dc694: add      x8, x8, #0x120
0x1002dc698: ldr      x2, [x8]
0x1002dc69c: adrp     x0, #0x1003b5000
0x1002dc6a0: add      x0, x0, #0x35c
0x1002dc6a4: adrp     x5, #0x1003ed000
0x1002dc6a8: add      x5, x5, #0x2c8  ; STR 'Failed to attest UIK to SIK.'
0x1002dc6ac: mov      w1, #0xb5a
0x1002dc6b0: mov      x3, #-0xb
0x1002dc6b4: mov      x4, x25
0x1002dc6b8: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dc6bc: mov      x29, x29
0x1002dc6c0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc6c4: mov      x23, x0
0x1002dc6c8: mov      x0, x25
0x1002dc6cc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc6d0: mov      x28, #0
0x1002dc6d4: mov      x20, #0
0x1002dc6d8: mov      x27, #0
0x1002dc6dc: str      xzr, [sp, #0x20]
0x1002dc6e0: b        #0x1002dc730  ; -> _copy_uik_certificate_info+0x45c
0x1002dc6e4: adrp     x8, #0x1003d1000
0x1002dc6e8: add      x8, x8, #0x120
0x1002dc6ec: ldr      x2, [x8]
0x1002dc6f0: adrp     x0, #0x1003b5000
0x1002dc6f4: add      x0, x0, #0x35c
0x1002dc6f8: adrp     x5, #0x1003ed000
0x1002dc6fc: add      x5, x5, #0x308  ; STR 'Failed to retrieve bluetooth address.'
0x1002dc700: mov      w1, #0xb6c
0x1002dc704: mov      x3, #-1
0x1002dc708: mov      x4, #0
0x1002dc70c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dc710: mov      x29, x29
0x1002dc714: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc718: mov      x23, x0
0x1002dc71c: mov      x0, x25
0x1002dc720: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc724: mov      x22, #0
0x1002dc728: mov      x28, #0
0x1002dc72c: mov      x27, #0
0x1002dc730: mov      x26, #0
0x1002dc734: mov      x25, x23
0x1002dc738: mov      x0, x24
0x1002dc73c: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002dc740: ldp      x23, x24, [sp, #0x10]
0x1002dc744: cbz      x23, #0x1002dc758
0x1002dc748: cbnz     x22, #0x1002dc758
0x1002dc74c: mov      x0, x25
0x1002dc750: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002dc754: str      x25, [x23]
0x1002dc758: mov      x0, x22
0x1002dc75c: bl       #0x10034f03c  ; -> IMPORT _objc_retainAutoreleaseReturnValue
0x1002dc760: mov      x0, x26
0x1002dc764: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc768: ldr      x0, [sp, #0x20]
0x1002dc76c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc770: mov      x0, x27
0x1002dc774: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc778: mov      x0, x21
0x1002dc77c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc780: mov      x0, x25
0x1002dc784: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc788: mov      x0, x24
0x1002dc78c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc790: mov      x0, x20
0x1002dc794: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc798: mov      x0, x28
0x1002dc79c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc7a0: mov      x0, x22
0x1002dc7a4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc7a8: mov      x0, x19
0x1002dc7ac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc7b0: ldur     x8, [x29, #-0x58]
0x1002dc7b4: adrp     x9, #0x1003fb000
0x1002dc7b8: ldr      x9, [x9, #0x4a8]
0x1002dc7bc: ldr      x9, [x9]
0x1002dc7c0: cmp      x9, x8
0x1002dc7c4: b.ne     #0x1002dc904
0x1002dc7c8: mov      x0, x22
0x1002dc7cc: ldp      x29, x30, [sp, #0xe0]
0x1002dc7d0: ldp      x20, x19, [sp, #0xd0]
0x1002dc7d4: ldp      x22, x21, [sp, #0xc0]
0x1002dc7d8: ldp      x24, x23, [sp, #0xb0]
0x1002dc7dc: ldp      x26, x25, [sp, #0xa0]
0x1002dc7e0: ldp      x28, x27, [sp, #0x90]
0x1002dc7e4: add      sp, sp, #0xf0
0x1002dc7e8: retab    
0x1002dc7ec: adrp     x8, #0x1003d1000
0x1002dc7f0: add      x8, x8, #0x120
0x1002dc7f4: ldr      x2, [x8]
0x1002dc7f8: adrp     x0, #0x1003b5000
0x1002dc7fc: add      x0, x0, #0x35c
0x1002dc800: adrp     x5, #0x1003ed000
0x1002dc804: add      x5, x5, #0x348  ; STR 'Failed to retrieve WiFi address.'
0x1002dc808: mov      w1, #0xb72
0x1002dc80c: mov      x3, #-1
0x1002dc810: mov      x4, #0
0x1002dc814: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dc818: mov      x29, x29
0x1002dc81c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc820: mov      x23, x0
0x1002dc824: mov      x0, x25
0x1002dc828: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc82c: mov      x22, #0
0x1002dc830: mov      x28, #0
0x1002dc834: mov      x27, #0
0x1002dc838: b        #0x1002dc734  ; -> _copy_uik_certificate_info+0x460
0x1002dc83c: cbnz     x27, #0x1002dc848
0x1002dc840: bl       #0x1002ecf74  ; -> _device_supports_missing_emac
0x1002dc844: tbnz     w0, #0, #0x1002dc518
0x1002dc848: adrp     x8, #0x1003d1000
0x1002dc84c: add      x8, x8, #0x120
0x1002dc850: ldr      x2, [x8]
0x1002dc854: adrp     x0, #0x1003b5000
0x1002dc858: add      x0, x0, #0x35c
0x1002dc85c: adrp     x5, #0x1003ed000
0x1002dc860: add      x5, x5, #0x388  ; STR 'Failed to retrieve ethernet mac address.'
0x1002dc864: mov      w1, #0xb7f
0x1002dc868: mov      x3, #-1
0x1002dc86c: mov      x4, #0
0x1002dc870: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dc874: mov      x29, x29
0x1002dc878: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc87c: mov      x23, x0
0x1002dc880: mov      x0, x25
0x1002dc884: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc888: mov      x22, #0
0x1002dc88c: mov      x28, #0
0x1002dc890: mov      x20, #0
0x1002dc894: b        #0x1002dc734  ; -> _copy_uik_certificate_info+0x460
0x1002dc898: adrp     x8, #0x1003d1000
0x1002dc89c: add      x8, x8, #0x120
0x1002dc8a0: ldr      x2, [x8]
0x1002dc8a4: adrp     x0, #0x1003b5000
0x1002dc8a8: add      x0, x0, #0x35c
0x1002dc8ac: adrp     x5, #0x1003ed000
0x1002dc8b0: add      x5, x5, #0x3c8  ; STR 'Failed to retrieve board id.'
0x1002dc8b4: mov      w1, #0xb87
0x1002dc8b8: b        #0x1002dc8dc  ; -> _copy_uik_certificate_info+0x608
0x1002dc8bc: adrp     x8, #0x1003d1000
0x1002dc8c0: add      x8, x8, #0x120
0x1002dc8c4: ldr      x2, [x8]
0x1002dc8c8: adrp     x0, #0x1003b5000
0x1002dc8cc: add      x0, x0, #0x35c
0x1002dc8d0: adrp     x5, #0x1003ed000
0x1002dc8d4: add      x5, x5, #0x408  ; STR 'Failed to retrieve chip id.'
0x1002dc8d8: mov      w1, #0xb8d
0x1002dc8dc: mov      x3, #-1
0x1002dc8e0: mov      x4, #0
0x1002dc8e4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dc8e8: mov      x29, x29
0x1002dc8ec: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc8f0: mov      x23, x0
0x1002dc8f4: mov      x0, x25
0x1002dc8f8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc8fc: mov      x22, #0
0x1002dc900: b        #0x1002dc734  ; -> _copy_uik_certificate_info+0x460
0x1002dc904: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail
0x1002dc908: pacibsp  
0x1002dc90c: sub      sp, sp, #0x40
0x1002dc910: stp      x22, x21, [sp, #0x10]
0x1002dc914: stp      x20, x19, [sp, #0x20]
0x1002dc918: stp      x29, x30, [sp, #0x30]
0x1002dc91c: add      x29, sp, #0x30
0x1002dc920: mov      x21, x1
0x1002dc924: adrp     x8, #0x1003fb000
0x1002dc928: ldr      x0, [x8, #0x40]
0x1002dc92c: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dc930: mov      x29, x29
0x1002dc934: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc938: mov      x22, x0
0x1002dc93c: str      xzr, [sp, #8]
0x1002dc940: add      x2, sp, #8
0x1002dc944: bl       #0x10034fe40  ; -> _objc_msgSend$copyDeviceIDInfo:
0x1002dc948: mov      x19, x0
0x1002dc94c: ldr      x0, [sp, #8]
0x1002dc950: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dc954: mov      x20, x0
0x1002dc958: mov      x0, x22
0x1002dc95c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc960: cmp      x19, #0
0x1002dc964: ccmp     x20, #0, #0, ne
0x1002dc968: b.eq     #0x1002dc9b8
0x1002dc96c: adrp     x8, #0x1003d1000
0x1002dc970: add      x8, x8, #0x120
0x1002dc974: ldr      x2, [x8]
0x1002dc978: str      x20, [sp]
0x1002dc97c: adrp     x0, #0x1003b5000
0x1002dc980: add      x0, x0, #0x2f6
0x1002dc984: adrp     x5, #0x1003ed000
0x1002dc988: add      x5, x5, #0x288  ; STR 'Failed to copy device ID info: %@'
0x1002dc98c: mov      w1, #0xb04
0x1002dc990: mov      x3, #-1
0x1002dc994: mov      x4, #0
0x1002dc998: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dc99c: mov      x29, x29
0x1002dc9a0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc9a4: cbz      x21, #0x1002dc9cc
0x1002dc9a8: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002dc9ac: mov      x22, #0
0x1002dc9b0: str      x0, [x21]
0x1002dc9b4: b        #0x1002dc9d0  ; -> _copy_device_id_info+0xc8
0x1002dc9b8: mov      x0, x19
0x1002dc9bc: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dc9c0: mov      x22, x0
0x1002dc9c4: mov      x0, #0
0x1002dc9c8: b        #0x1002dc9d0  ; -> _copy_device_id_info+0xc8
0x1002dc9cc: mov      x22, #0
0x1002dc9d0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc9d4: mov      x0, x20
0x1002dc9d8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc9dc: mov      x0, x19
0x1002dc9e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dc9e4: mov      x0, x22
0x1002dc9e8: ldp      x29, x30, [sp, #0x30]
0x1002dc9ec: ldp      x20, x19, [sp, #0x20]
0x1002dc9f0: ldp      x22, x21, [sp, #0x10]
0x1002dc9f4: add      sp, sp, #0x40
0x1002dc9f8: autibsp  
0x1002dc9fc: eor      x16, x30, x30, lsl #1
0x1002dca00: tbz      x16, #0x3e, #0x1002dca08
0x1002dca04: brk      #0xc471
0x1002dca08: b        #0x10034ef5c  ; -> IMPORT _objc_autoreleaseReturnValue
0x1002dca0c: pacibsp  
0x1002dca10: sub      sp, sp, #0x40
0x1002dca14: stp      x22, x21, [sp, #0x10]
0x1002dca18: stp      x20, x19, [sp, #0x20]
0x1002dca1c: stp      x29, x30, [sp, #0x30]
0x1002dca20: add      x29, sp, #0x30
0x1002dca24: mov      x21, x1
0x1002dca28: adrp     x8, #0x1003fb000
0x1002dca2c: ldr      x0, [x8, #0x40]
0x1002dca30: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1002dca34: mov      x29, x29
0x1002dca38: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dca3c: mov      x22, x0
0x1002dca40: str      xzr, [sp, #8]
0x1002dca44: add      x2, sp, #8
0x1002dca48: bl       #0x10034fe60  ; -> _objc_msgSend$copyDeviceInfo:
0x1002dca4c: mov      x19, x0
0x1002dca50: ldr      x0, [sp, #8]
0x1002dca54: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dca58: mov      x20, x0
0x1002dca5c: mov      x0, x22
0x1002dca60: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dca64: cmp      x19, #0
0x1002dca68: ccmp     x20, #0, #0, ne
0x1002dca6c: b.eq     #0x1002dcabc
0x1002dca70: adrp     x8, #0x1003d1000
0x1002dca74: add      x8, x8, #0x120
0x1002dca78: ldr      x2, [x8]
0x1002dca7c: str      x20, [sp]
0x1002dca80: adrp     x0, #0x1003b5000
0x1002dca84: add      x0, x0, #0x32c
0x1002dca88: adrp     x5, #0x1003ed000
0x1002dca8c: add      x5, x5, #0x2a8  ; STR 'Failed to copy device info: %@'
0x1002dca90: mov      w1, #0xb1d
0x1002dca94: mov      x3, #-1
0x1002dca98: mov      x4, #0
0x1002dca9c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dcaa0: mov      x29, x29
0x1002dcaa4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dcaa8: cbz      x21, #0x1002dcad0
0x1002dcaac: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002dcab0: mov      x22, #0
0x1002dcab4: str      x0, [x21]
0x1002dcab8: b        #0x1002dcad4  ; -> _copy_device_info+0xc8
0x1002dcabc: mov      x0, x19
0x1002dcac0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dcac4: mov      x22, x0
0x1002dcac8: mov      x0, #0
0x1002dcacc: b        #0x1002dcad4  ; -> _copy_device_info+0xc8
0x1002dcad0: mov      x22, #0
0x1002dcad4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcad8: mov      x0, x20
0x1002dcadc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcae0: mov      x0, x19
0x1002dcae4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcae8: mov      x0, x22
0x1002dcaec: ldp      x29, x30, [sp, #0x30]
0x1002dcaf0: ldp      x20, x19, [sp, #0x20]
0x1002dcaf4: ldp      x22, x21, [sp, #0x10]
0x1002dcaf8: add      sp, sp, #0x40
0x1002dcafc: autibsp  
0x1002dcb00: eor      x16, x30, x30, lsl #1
0x1002dcb04: tbz      x16, #0x3e, #0x1002dcb0c
0x1002dcb08: brk      #0xc471
0x1002dcb0c: b        #0x10034ef5c  ; -> IMPORT _objc_autoreleaseReturnValue
0x1002dcb10: pacibsp  
0x1002dcb14: sub      sp, sp, #0x90
0x1002dcb18: stp      x28, x27, [sp, #0x30]
0x1002dcb1c: stp      x26, x25, [sp, #0x40]
0x1002dcb20: stp      x24, x23, [sp, #0x50]
0x1002dcb24: stp      x22, x21, [sp, #0x60]
0x1002dcb28: stp      x20, x19, [sp, #0x70]
0x1002dcb2c: stp      x29, x30, [sp, #0x80]
0x1002dcb30: add      x29, sp, #0x80
0x1002dcb34: mov      x21, x2
0x1002dcb38: bl       #0x1002ec93c  ; -> _is_product_cellular
0x1002dcb3c: tbz      w0, #0, #0x1002dcc18
0x1002dcb40: adrp     x8, #0x1003fb000
0x1002dcb44: ldr      x0, [x8, #0x160]
0x1002dcb48: bl       #0x10034ef1c  ; -> IMPORT _objc_alloc_init
0x1002dcb4c: mov      x19, x0
0x1002dcb50: cbz      x0, #0x1002dcc58
0x1002dcb54: adrp     x8, #0x1003fb000
0x1002dcb58: ldr      x0, [x8, #0x48]
0x1002dcb5c: bl       #0x1003521a0  ; -> _objc_msgSend$sharedInstance
0x1002dcb60: mov      x29, x29
0x1002dcb64: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dcb68: mov      x22, x0
0x1002dcb6c: cbz      x0, #0x1002dccb0
0x1002dcb70: adrp     x8, #0x1003d1000
0x1002dcb74: add      x8, x8, #0xa10
0x1002dcb78: ldr      x3, [x8]
0x1002dcb7c: adrp     x20, #0x1003fb000
0x1002dcb80: ldr      x20, [x20, #0x198]
0x1002dcb84: mov      x0, x19
0x1002dcb88: mov      x2, x20
0x1002dcb8c: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002dcb90: adrp     x8, #0x1003d1000
0x1002dcb94: add      x8, x8, #0xa00
0x1002dcb98: ldr      x3, [x8]
0x1002dcb9c: mov      x0, x19
0x1002dcba0: mov      x2, x20
0x1002dcba4: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002dcba8: mov      x0, x22
0x1002dcbac: mov      w2, #1
0x1002dcbb0: mov      x3, #0
0x1002dcbb4: bl       #0x10034ffa0  ; -> _objc_msgSend$copyPhoneNumberWithSlotID:error:
0x1002dcbb8: mov      x20, x0
0x1002dcbbc: cbz      x0, #0x1002dcbd8
0x1002dcbc0: adrp     x8, #0x1003d1000
0x1002dcbc4: add      x8, x8, #0x9c8
0x1002dcbc8: ldr      x3, [x8]
0x1002dcbcc: mov      x0, x19
0x1002dcbd0: mov      x2, x20
0x1002dcbd4: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002dcbd8: mov      x0, x22
0x1002dcbdc: bl       #0x1003505c0  ; -> _objc_msgSend$dualSIMCapable
0x1002dcbe0: cbz      w0, #0x1002dccf8
0x1002dcbe4: mov      x0, x22
0x1002dcbe8: mov      w2, #2
0x1002dcbec: mov      x3, #0
0x1002dcbf0: bl       #0x10034ffa0  ; -> _objc_msgSend$copyPhoneNumberWithSlotID:error:
0x1002dcbf4: mov      x23, x0
0x1002dcbf8: cbz      x0, #0x1002dccfc
0x1002dcbfc: adrp     x8, #0x1003d1000
0x1002dcc00: add      x8, x8, #0x9d0
0x1002dcc04: ldr      x3, [x8]
0x1002dcc08: mov      x0, x19
0x1002dcc0c: mov      x2, x23
0x1002dcc10: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002dcc14: b        #0x1002dccfc  ; -> _copy_baseband_request_info+0x1ec
0x1002dcc18: adrp     x8, #0x1003d1000
0x1002dcc1c: add      x8, x8, #0x120
0x1002dcc20: ldr      x2, [x8]
0x1002dcc24: adrp     x0, #0x1003b4000
0x1002dcc28: add      x0, x0, #0xf35
0x1002dcc2c: adrp     x5, #0x1003ec000
0x1002dcc30: add      x5, x5, #0xfa8  ; STR 'BasebandInfo does not exist for non cellular devices.'
0x1002dcc34: mov      w1, #0x867
0x1002dcc38: mov      x3, #-3
0x1002dcc3c: mov      x4, #0
0x1002dcc40: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dcc44: mov      x29, x29
0x1002dcc48: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dcc4c: mov      x25, x0
0x1002dcc50: mov      x19, #0
0x1002dcc54: b        #0x1002dcc90  ; -> _copy_baseband_request_info+0x180
0x1002dcc58: adrp     x8, #0x1003d1000
0x1002dcc5c: add      x8, x8, #0x120
0x1002dcc60: ldr      x2, [x8]
0x1002dcc64: adrp     x0, #0x1003b4000
0x1002dcc68: add      x0, x0, #0xf35
0x1002dcc6c: adrp     x5, #0x1003ec000
0x1002dcc70: add      x5, x5, #0xfc8  ; STR 'Failed to create BasebandRequestInfo dictionary.'
0x1002dcc74: mov      w1, #0x86d
0x1002dcc78: mov      x3, #-1
0x1002dcc7c: mov      x4, #0
0x1002dcc80: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dcc84: mov      x29, x29
0x1002dcc88: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dcc8c: mov      x25, x0
0x1002dcc90: mov      x20, #0
0x1002dcc94: mov      x23, #0
0x1002dcc98: mov      x24, #0
0x1002dcc9c: mov      x26, #0
0x1002dcca0: mov      x27, #0
0x1002dcca4: mov      x22, #0
0x1002dcca8: cbnz     x21, #0x1002dcdb4
0x1002dccac: b        #0x1002dcf34  ; -> _copy_baseband_request_info+0x424
0x1002dccb0: adrp     x8, #0x1003d1000
0x1002dccb4: add      x8, x8, #0x120
0x1002dccb8: ldr      x2, [x8]
0x1002dccbc: adrp     x0, #0x1003b4000
0x1002dccc0: add      x0, x0, #0xf35
0x1002dccc4: adrp     x5, #0x1003ec000
0x1002dccc8: add      x5, x5, #0xfe8  ; STR 'Failed to copy telephony instance.'
0x1002dcccc: mov      w1, #0x873
0x1002dccd0: mov      x3, #-1
0x1002dccd4: mov      x4, #0
0x1002dccd8: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dccdc: mov      x29, x29
0x1002dcce0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dcce4: mov      x25, x0
0x1002dcce8: mov      x20, #0
0x1002dccec: mov      x23, #0
0x1002dccf0: mov      x24, #0
0x1002dccf4: b        #0x1002dcda8  ; -> _copy_baseband_request_info+0x298
0x1002dccf8: mov      x23, #0
0x1002dccfc: str      xzr, [sp, #0x28]
0x1002dcd00: add      x3, sp, #0x28
0x1002dcd04: mov      x0, x22
0x1002dcd08: mov      w2, #1
0x1002dcd0c: bl       #0x10034ffe0  ; -> _objc_msgSend$copySIMStatusWithSlotID:error:
0x1002dcd10: mov      x24, x0
0x1002dcd14: ldr      x0, [sp, #0x28]
0x1002dcd18: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dcd1c: mov      x28, x0
0x1002dcd20: cbz      x24, #0x1002dcd68
0x1002dcd24: mov      x0, x22
0x1002dcd28: bl       #0x1003505c0  ; -> _objc_msgSend$dualSIMCapable
0x1002dcd2c: cbz      w0, #0x1002dcdc8
0x1002dcd30: str      x28, [sp, #0x20]
0x1002dcd34: add      x3, sp, #0x20
0x1002dcd38: mov      x0, x22
0x1002dcd3c: mov      w2, #2
0x1002dcd40: bl       #0x10034ffe0  ; -> _objc_msgSend$copySIMStatusWithSlotID:error:
0x1002dcd44: mov      x26, x0
0x1002dcd48: ldr      x0, [sp, #0x20]
0x1002dcd4c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dcd50: mov      x27, x0
0x1002dcd54: mov      x0, x28
0x1002dcd58: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcd5c: cbz      x26, #0x1002dcfac
0x1002dcd60: mov      x28, x27
0x1002dcd64: b        #0x1002dcdcc  ; -> _copy_baseband_request_info+0x2bc
0x1002dcd68: adrp     x8, #0x1003d1000
0x1002dcd6c: add      x8, x8, #0x120
0x1002dcd70: ldr      x2, [x8]
0x1002dcd74: adrp     x0, #0x1003b4000
0x1002dcd78: add      x0, x0, #0xf35
0x1002dcd7c: adrp     x5, #0x1003ed000
0x1002dcd80: add      x5, x5, #8  ; STR 'Failed to retrieve SIM status.'
0x1002dcd84: mov      w1, #0x88b
0x1002dcd88: mov      x3, #-1
0x1002dcd8c: mov      x4, x28
0x1002dcd90: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dcd94: mov      x29, x29
0x1002dcd98: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dcd9c: mov      x25, x0
0x1002dcda0: mov      x0, x28
0x1002dcda4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcda8: mov      x26, #0
0x1002dcdac: mov      x27, #0
0x1002dcdb0: cbz      x21, #0x1002dcf34
0x1002dcdb4: mov      x0, x25
0x1002dcdb8: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002dcdbc: mov      x28, #0
0x1002dcdc0: str      x25, [x21]
0x1002dcdc4: b        #0x1002dcf38  ; -> _copy_baseband_request_info+0x428
0x1002dcdc8: mov      x26, #0
0x1002dcdcc: str      x28, [sp, #0x18]
0x1002dcdd0: add      x0, sp, #0x18
0x1002dcdd4: bl       #0x1002dddd4  ; -> _copy_postponement_info
0x1002dcdd8: mov      x29, x29
0x1002dcddc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dcde0: mov      x27, x0
0x1002dcde4: ldr      x0, [sp, #0x18]
0x1002dcde8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dcdec: mov      x25, x0
0x1002dcdf0: mov      x0, x28
0x1002dcdf4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcdf8: cbz      x27, #0x1002dceac
0x1002dcdfc: adrp     x2, #0x1003ed000
0x1002dce00: add      x2, x2, #0x48  ; STR 'InternationalMobileEquipmentIdentity'
0x1002dce04: mov      x0, x27
0x1002dce08: bl       #0x100351580  ; -> _objc_msgSend$objectForKey:
0x1002dce0c: mov      x29, x29
0x1002dce10: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dce14: mov      x28, x0
0x1002dce18: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dce1c: cbz      x28, #0x1002dcedc
0x1002dce20: adrp     x8, #0x1003d1000
0x1002dce24: add      x8, x8, #0x9d8
0x1002dce28: ldr      x3, [x8]
0x1002dce2c: mov      x0, x27
0x1002dce30: mov      x2, x24
0x1002dce34: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002dce38: adrp     x8, #0x1003d1000
0x1002dce3c: add      x8, x8, #0x9e0
0x1002dce40: ldr      x3, [x8]
0x1002dce44: mov      x0, x27
0x1002dce48: mov      x2, x26
0x1002dce4c: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002dce50: adrp     x8, #0x1003fb000
0x1002dce54: ldr      x8, [x8, #0xd8]
0x1002dce58: ldr      x2, [x8]
0x1002dce5c: mov      x0, x27
0x1002dce60: bl       #0x1003518e0  ; -> _objc_msgSend$removeObjectForKey:
0x1002dce64: adrp     x8, #0x1003fb000
0x1002dce68: ldr      x8, [x8, #0xe8]
0x1002dce6c: ldr      x2, [x8]
0x1002dce70: mov      x0, x27
0x1002dce74: bl       #0x1003518e0  ; -> _objc_msgSend$removeObjectForKey:
0x1002dce78: adrp     x8, #0x1003fb000
0x1002dce7c: ldr      x8, [x8, #0xd0]
0x1002dce80: ldr      x2, [x8]
0x1002dce84: mov      x0, x27
0x1002dce88: bl       #0x1003518e0  ; -> _objc_msgSend$removeObjectForKey:
0x1002dce8c: mov      x0, x19
0x1002dce90: mov      x2, x27
0x1002dce94: bl       #0x10034f780  ; -> _objc_msgSend$addEntriesFromDictionary:
0x1002dce98: mov      x0, x19
0x1002dce9c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dcea0: mov      x19, x0
0x1002dcea4: mov      x28, x0
0x1002dcea8: b        #0x1002dcf38  ; -> _copy_baseband_request_info+0x428
0x1002dceac: adrp     x8, #0x1003d1000
0x1002dceb0: add      x8, x8, #0x120
0x1002dceb4: ldr      x2, [x8]
0x1002dceb8: stp      x24, x26, [sp]
0x1002dcebc: adrp     x0, #0x1003b4000
0x1002dcec0: add      x0, x0, #0xf35
0x1002dcec4: adrp     x5, #0x1003ed000
0x1002dcec8: add      x5, x5, #0x28  ; STR 'Failed to retrieve postponement info (%@ / %@).'
0x1002dcecc: mov      w1, #0x899
0x1002dced0: mov      x3, #-1
0x1002dced4: mov      x4, x25
0x1002dced8: b        #0x1002dcf14  ; -> _copy_baseband_request_info+0x404
0x1002dcedc: adrp     x8, #0x1003d1000
0x1002dcee0: add      x8, x8, #0x120
0x1002dcee4: ldr      x2, [x8]
0x1002dcee8: adrp     x8, #0x1003ed000
0x1002dceec: add      x8, x8, #0x48  ; STR 'InternationalMobileEquipmentIdentity'
0x1002dcef0: stp      x26, x8, [sp, #8]
0x1002dcef4: str      x24, [sp]
0x1002dcef8: adrp     x0, #0x1003b4000
0x1002dcefc: add      x0, x0, #0xf35
0x1002dcf00: adrp     x5, #0x1003ed000
0x1002dcf04: add      x5, x5, #0x68  ; STR 'Postponement info is missing required identifiers (%@ / %@) : %@'
0x1002dcf08: mov      w1, #0x89e
0x1002dcf0c: mov      x3, #-1
0x1002dcf10: mov      x4, #0
0x1002dcf14: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dcf18: mov      x29, x29
0x1002dcf1c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dcf20: mov      x28, x0
0x1002dcf24: mov      x0, x25
0x1002dcf28: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf2c: mov      x25, x28
0x1002dcf30: cbnz     x21, #0x1002dcdb4
0x1002dcf34: mov      x28, #0
0x1002dcf38: mov      x0, x28
0x1002dcf3c: bl       #0x10034f03c  ; -> IMPORT _objc_retainAutoreleaseReturnValue
0x1002dcf40: mov      x0, x22
0x1002dcf44: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf48: mov      x0, x27
0x1002dcf4c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf50: mov      x0, x26
0x1002dcf54: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf58: mov      x0, x24
0x1002dcf5c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf60: mov      x0, x23
0x1002dcf64: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf68: mov      x0, x20
0x1002dcf6c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf70: mov      x0, x25
0x1002dcf74: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf78: mov      x0, x19
0x1002dcf7c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf80: mov      x0, x28
0x1002dcf84: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcf88: mov      x0, x28
0x1002dcf8c: ldp      x29, x30, [sp, #0x80]
0x1002dcf90: ldp      x20, x19, [sp, #0x70]
0x1002dcf94: ldp      x22, x21, [sp, #0x60]
0x1002dcf98: ldp      x24, x23, [sp, #0x50]
0x1002dcf9c: ldp      x26, x25, [sp, #0x40]
0x1002dcfa0: ldp      x28, x27, [sp, #0x30]
0x1002dcfa4: add      sp, sp, #0x90
0x1002dcfa8: retab    
0x1002dcfac: adrp     x8, #0x1003d1000
0x1002dcfb0: add      x8, x8, #0x120
0x1002dcfb4: ldr      x2, [x8]
0x1002dcfb8: adrp     x0, #0x1003b4000
0x1002dcfbc: add      x0, x0, #0xf35
0x1002dcfc0: adrp     x5, #0x1003ed000
0x1002dcfc4: add      x5, x5, #8  ; STR 'Failed to retrieve SIM status.'
0x1002dcfc8: mov      w1, #0x892
0x1002dcfcc: mov      x3, #-1
0x1002dcfd0: mov      x4, x27
0x1002dcfd4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dcfd8: mov      x29, x29
0x1002dcfdc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dcfe0: mov      x25, x0
0x1002dcfe4: mov      x0, x27
0x1002dcfe8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dcfec: b        #0x1002dcdac  ; -> _copy_baseband_request_info+0x29c
0x1002dcff0: pacibsp  
0x1002dcff4: sub      sp, sp, #0x70
0x1002dcff8: stp      x28, x27, [sp, #0x10]
0x1002dcffc: stp      x26, x25, [sp, #0x20]
0x1002dd000: stp      x24, x23, [sp, #0x30]
0x1002dd004: stp      x22, x21, [sp, #0x40]
0x1002dd008: stp      x20, x19, [sp, #0x50]
0x1002dd00c: stp      x29, x30, [sp, #0x60]
0x1002dd010: add      x29, sp, #0x60
0x1002dd014: mov      x20, x1
0x1002dd018: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dd01c: mov      x19, x0
0x1002dd020: cbz      x0, #0x1002dd100
0x1002dd024: str      xzr, [sp]
0x1002dd028: mov      x1, sp
0x1002dd02c: mov      x0, x19
0x1002dd030: bl       #0x1002db660  ; -> _copyUCRT
0x1002dd034: mov      x21, x0
0x1002dd038: ldr      x0, [sp]
0x1002dd03c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dd040: mov      x22, x0
0x1002dd044: cbz      x21, #0x1002dd144
0x1002dd048: adrp     x8, #0x1003d2000
0x1002dd04c: add      x8, x8, #0xb0
0x1002dd050: ldr      x1, [x8]
0x1002dd054: str      xzr, [sp, #8]
0x1002dd058: add      x2, sp, #8
0x1002dd05c: mov      x0, x21
0x1002dd060: bl       #0x1002e6da0  ; -> _lockcrypto_query_certificate_properties
0x1002dd064: mov      x29, x29
0x1002dd068: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dd06c: mov      x23, x0
0x1002dd070: ldr      x0, [sp, #8]
0x1002dd074: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dd078: mov      x24, x0
0x1002dd07c: cbz      x23, #0x1002dd1a4
0x1002dd080: adrp     x2, #0x1003ed000
0x1002dd084: add      x2, x2, #0x708  ; STR '1400'
0x1002dd088: mov      x0, x23
0x1002dd08c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002dd090: mov      x29, x29
0x1002dd094: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dd098: mov      x25, x0
0x1002dd09c: adrp     x2, #0x1003ed000
0x1002dd0a0: add      x2, x2, #0x728  ; STR '1403'
0x1002dd0a4: mov      x0, x23
0x1002dd0a8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1002dd0ac: mov      x29, x29
0x1002dd0b0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dd0b4: mov      x27, x0
0x1002dd0b8: adrp     x8, #0x1003fb000
0x1002dd0bc: ldr      x0, [x8, #0x160]
0x1002dd0c0: bl       #0x10034ef1c  ; -> IMPORT _objc_alloc_init
0x1002dd0c4: mov      x26, x0
0x1002dd0c8: adrp     x8, #0x1003d1000
0x1002dd0cc: add      x8, x8, #0x688
0x1002dd0d0: ldr      x3, [x8]
0x1002dd0d4: mov      x2, x25
0x1002dd0d8: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002dd0dc: adrp     x8, #0x1003d1000
0x1002dd0e0: add      x8, x8, #0x680
0x1002dd0e4: ldr      x3, [x8]
0x1002dd0e8: mov      x0, x26
0x1002dd0ec: mov      x2, x27
0x1002dd0f0: bl       #0x100351ea0  ; -> _objc_msgSend$setObject:forKeyedSubscript:
0x1002dd0f4: mov      x28, x22
0x1002dd0f8: cbz      x26, #0x1002dd1f0
0x1002dd0fc: b        #0x1002dd200  ; -> _copyUCRTVersionInformation+0x210
0x1002dd100: adrp     x8, #0x1003d1000
0x1002dd104: add      x8, x8, #0x120
0x1002dd108: ldr      x2, [x8]
0x1002dd10c: adrp     x0, #0x1003b4000
0x1002dd110: add      x0, x0, #0xca9
0x1002dd114: adrp     x5, #0x1003ec000
0x1002dd118: add      x5, x5, #0x608  ; STR 'Invalid input.'
0x1002dd11c: mov      w1, #0x5a1
0x1002dd120: mov      x3, #-1
0x1002dd124: mov      x4, #0
0x1002dd128: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dd12c: mov      x29, x29
0x1002dd130: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dd134: mov      x23, x0
0x1002dd138: mov      x21, #0
0x1002dd13c: cbnz     x20, #0x1002dd188
0x1002dd140: b        #0x1002dd194  ; -> _copyUCRTVersionInformation+0x1a4
0x1002dd144: adrp     x8, #0x1003d1000
0x1002dd148: add      x8, x8, #0x120
0x1002dd14c: ldr      x2, [x8]
0x1002dd150: adrp     x0, #0x1003b4000
0x1002dd154: add      x0, x0, #0xca9
0x1002dd158: adrp     x5, #0x1003ec000
0x1002dd15c: add      x5, x5, #0xdc8  ; STR 'Failed to copy UCRT.'
0x1002dd160: mov      w1, #0x5a7
0x1002dd164: mov      x3, #-1
0x1002dd168: mov      x4, x22
0x1002dd16c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dd170: mov      x29, x29
0x1002dd174: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dd178: mov      x23, x0
0x1002dd17c: mov      x0, x22
0x1002dd180: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd184: cbz      x20, #0x1002dd194
0x1002dd188: mov      x0, x23
0x1002dd18c: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002dd190: str      x23, [x20]
0x1002dd194: mov      x20, #0
0x1002dd198: mov      x22, #0
0x1002dd19c: cbnz     x21, #0x1002dd244
0x1002dd1a0: b        #0x1002dd250  ; -> _copyUCRTVersionInformation+0x260
0x1002dd1a4: adrp     x8, #0x1003d1000
0x1002dd1a8: add      x8, x8, #0x120
0x1002dd1ac: ldr      x2, [x8]
0x1002dd1b0: adrp     x0, #0x1003b5000
0x1002dd1b4: add      x0, x0, #0x875
0x1002dd1b8: adrp     x5, #0x1003ed000
0x1002dd1bc: add      x5, x5, #0x6e8  ; STR 'Failed to query UCRT device OS information.'
0x1002dd1c0: mov      w1, #0x80
0x1002dd1c4: mov      x3, #-1
0x1002dd1c8: mov      x4, x24
0x1002dd1cc: bl       #0x1002d7bd0  ; -> _createAndLogError
0x1002dd1d0: mov      x29, x29
0x1002dd1d4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dd1d8: mov      x26, x0
0x1002dd1dc: mov      x0, x24
0x1002dd1e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd1e4: mov      x27, #0
0x1002dd1e8: mov      x25, #0
0x1002dd1ec: mov      x24, x26
0x1002dd1f0: mov      x0, x24
0x1002dd1f4: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002dd1f8: mov      x26, #0
0x1002dd1fc: mov      x28, x24
0x1002dd200: mov      x0, x24
0x1002dd204: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd208: mov      x0, x27
0x1002dd20c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd210: mov      x0, x25
0x1002dd214: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd218: mov      x0, x23
0x1002dd21c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd220: mov      x0, x28
0x1002dd224: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dd228: mov      x23, x0
0x1002dd22c: mov      x0, x22
0x1002dd230: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd234: cbz      x26, #0x1002dd29c
0x1002dd238: mov      x0, x26
0x1002dd23c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002dd240: mov      x20, x0
0x1002dd244: mov      x0, x21
0x1002dd248: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002dd24c: mov      x22, x20
0x1002dd250: mov      x0, x23
0x1002dd254: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd258: mov      x0, x22
0x1002dd25c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd260: mov      x0, x19
0x1002dd264: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd268: mov      x0, x22
0x1002dd26c: ldp      x29, x30, [sp, #0x60]
0x1002dd270: ldp      x20, x19, [sp, #0x50]
0x1002dd274: ldp      x22, x21, [sp, #0x40]
0x1002dd278: ldp      x24, x23, [sp, #0x30]
0x1002dd27c: ldp      x26, x25, [sp, #0x20]
0x1002dd280: ldp      x28, x27, [sp, #0x10]
0x1002dd284: add      sp, sp, #0x70
0x1002dd288: autibsp  
0x1002dd28c: eor      x16, x30, x30, lsl #1
0x1002dd290: tbz      x16, #0x3e, #0x1002dd298
0x1002dd294: brk      #0xc471
0x1002dd298: b        #0x10034ef5c  ; -> IMPORT _objc_autoreleaseReturnValue
0x1002dd29c: adrp     x8, #0x1003d1000
0x1002dd2a0: add      x8, x8, #0x120
0x1002dd2a4: ldr      x2, [x8]
0x1002dd2a8: adrp     x0, #0x1003b4000
0x1002dd2ac: add      x0, x0, #0xca9
0x1002dd2b0: adrp     x5, #0x1003ec000
0x1002dd2b4: add      x5, x5, #0xde8  ; STR 'Failed to copy UCRT version info.'
0x1002dd2b8: mov      w1, #0x5ad
0x1002dd2bc: mov      x3, #-1
0x1002dd2c0: mov      x4, x23
0x1002dd2c4: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002dd2c8: mov      x29, x29
0x1002dd2cc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002dd2d0: mov      x22, x0
0x1002dd2d4: mov      x0, x23
0x1002dd2d8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002dd2dc: mov      x23, x22
0x1002dd2e0: cbnz     x20, #0x1002dd188
0x1002dd2e4: b        #0x1002dd194  ; -> _copyUCRTVersionInformation+0x1a4
0x1002dd2e8: pacibsp  
0x1002dd2ec: sub      sp, sp, #0x130
0x1002dd2f0: stp      x28, x27, [sp, #0xe0]
0x1002dd2f4: stp      x24, x23, [sp, #0xf0]
0x1002dd2f8: stp      x22, x21, [sp, #0x100]
0x1002dd2fc: stp      x20, x19, [sp, #0x110]
