# _copy_uik_certificate_info  0x1002dc2d4..0x1002dc908  (0x634 bytes, 397 insns)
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

# --- string refs ---
0x1002dc378 STR 'Invalid option (%@).'
0x1002dc450 STR 'BluetoothAddress'
0x1002dc4a0 STR 'WifiAddress'
0x1002dc4e8 STR 'EthernetMacAddress'
0x1002dc530 STR 'BoardId'
0x1002dc578 STR 'ChipID'
0x1002dc5c4 STR 'WifiAddress'
0x1002dc5cc STR 'BoardId'
0x1002dc5dc STR 'ChipID'
0x1002dc620 STR 'EthernetMacAddress'
0x1002dc64c STR 'Failed to copy UIK.'
0x1002dc6a8 STR 'Failed to attest UIK to SIK.'
0x1002dc6fc STR 'Failed to retrieve bluetooth address.'
0x1002dc804 STR 'Failed to retrieve WiFi address.'
0x1002dc860 STR 'Failed to retrieve ethernet mac address.'
0x1002dc8b0 STR 'Failed to retrieve board id.'
0x1002dc8d4 STR 'Failed to retrieve chip id.'

# --- calls ---
0x1002dc30c bl IMPORT _objc_retain
0x1002dc32c bl _objc_msgSend$objectForKeyedSubscript:
0x1002dc334 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc344 bl _isNSNumber
0x1002dc34c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc354 bl IMPORT _objc_release
0x1002dc388 bl _createMobileActivationError
0x1002dc390 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc3b0 b _copy_uik_certificate_info+0x470
0x1002dc3bc bl _objc_msgSend$boolValue
0x1002dc3d8 bl _security_copy_system_key
0x1002dc3e4 bl IMPORT _objc_retain
0x1002dc408 bl _security_create_system_key_attestation
0x1002dc410 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc41c bl IMPORT _objc_retain
0x1002dc428 bl IMPORT _objc_release
0x1002dc43c bl _objc_msgSend$getSharedInstance
0x1002dc444 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc458 bl _objc_msgSend$copyAnswer:
0x1002dc464 bl IMPORT _objc_release
0x1002dc470 bl _isNSString
0x1002dc478 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc480 bl IMPORT _objc_release
0x1002dc48c bl _objc_msgSend$getSharedInstance
0x1002dc494 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc4a4 bl _objc_msgSend$copyAnswer:
0x1002dc4b0 bl IMPORT _objc_release
0x1002dc4b8 bl _isNSString
0x1002dc4c0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc4c8 bl IMPORT _objc_release
0x1002dc4d4 bl _objc_msgSend$getSharedInstance
0x1002dc4dc bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc4ec bl _objc_msgSend$copyAnswer:
0x1002dc4f8 bl IMPORT _objc_release
0x1002dc500 bl _isNSString
0x1002dc508 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc510 bl IMPORT _objc_release
0x1002dc51c bl _objc_msgSend$getSharedInstance
0x1002dc524 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc534 bl _objc_msgSend$copyAnswer:
0x1002dc540 bl IMPORT _objc_release
0x1002dc548 bl _isNSNumber
0x1002dc550 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc558 bl IMPORT _objc_release
0x1002dc564 bl _objc_msgSend$getSharedInstance
0x1002dc56c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc57c bl _objc_msgSend$copyAnswer:
0x1002dc588 bl IMPORT _objc_release
0x1002dc590 bl _isNSNumber
0x1002dc598 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc5a0 bl IMPORT _objc_release
0x1002dc5fc bl _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002dc604 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc60c bl _objc_msgSend$mutableCopy
0x1002dc618 bl IMPORT _objc_release
0x1002dc62c bl _objc_msgSend$setObject:forKeyedSubscript:
0x1002dc630 b _copy_uik_certificate_info+0x464
0x1002dc65c bl _createMobileActivationError
0x1002dc664 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc670 bl IMPORT _objc_release
0x1002dc68c b _copy_uik_certificate_info+0x470
0x1002dc6b8 bl _createMobileActivationError
0x1002dc6c0 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc6cc bl IMPORT _objc_release
0x1002dc6e0 b _copy_uik_certificate_info+0x45c
0x1002dc70c bl _createMobileActivationError
0x1002dc714 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc720 bl IMPORT _objc_release
0x1002dc73c bl IMPORT _CFRelease
0x1002dc750 bl IMPORT _objc_retainAutorelease
0x1002dc75c bl IMPORT _objc_retainAutoreleaseReturnValue
0x1002dc764 bl IMPORT _objc_release
0x1002dc76c bl IMPORT _objc_release
0x1002dc774 bl IMPORT _objc_release
0x1002dc77c bl IMPORT _objc_release
0x1002dc784 bl IMPORT _objc_release
0x1002dc78c bl IMPORT _objc_release
0x1002dc794 bl IMPORT _objc_release
0x1002dc79c bl IMPORT _objc_release
0x1002dc7a4 bl IMPORT _objc_release
0x1002dc7ac bl IMPORT _objc_release
0x1002dc814 bl _createMobileActivationError
0x1002dc81c bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc828 bl IMPORT _objc_release
0x1002dc838 b _copy_uik_certificate_info+0x460
0x1002dc840 bl _device_supports_missing_emac
0x1002dc870 bl _createMobileActivationError
0x1002dc878 bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc884 bl IMPORT _objc_release
0x1002dc894 b _copy_uik_certificate_info+0x460
0x1002dc8b8 b _copy_uik_certificate_info+0x608
0x1002dc8e4 bl _createMobileActivationError
0x1002dc8ec bl IMPORT _objc_retainAutoreleasedReturnValue
0x1002dc8f8 bl IMPORT _objc_release
0x1002dc900 b _copy_uik_certificate_info+0x460
0x1002dc904 bl IMPORT ___stack_chk_fail
