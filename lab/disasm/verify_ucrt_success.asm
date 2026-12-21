0x1002db21c: stp      xzr, xzr, [sp, #0x20]
0x1002db220: str      xzr, [sp, #0x18]
0x1002db224: mov      x23, #0
0x1002db228: mov      x26, #0
0x1002db22c: mov      x28, #0
0x1002db230: mov      x19, #0
0x1002db234: mov      x22, #0
0x1002db238: ldr      w8, [sp, #0x10]
0x1002db23c: cmp      w8, #0xf
0x1002db240: cset     w8, eq
0x1002db244: cset     w9, ne
0x1002db248: mov      w10, #1
0x1002db24c: cinc     x27, x10, eq
0x1002db250: b        #0x1002dae6c
0x1002db254: mov      x26, #0
0x1002db258: ldr      x0, [sp, #0x60]
0x1002db25c: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xc24
0x1002db260: mov      x29, x29
0x1002db264: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xc2c
0x1002db268: mov      x22, x0
0x1002db26c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xc34
0x1002db270: str      x26, [sp, #0x28]
0x1002db274: cbz      x22, #0x1002db320
0x1002db278: ldr      x0, [x28, #0x40]
0x1002db27c: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_ucrt+0xc44
0x1002db280: mov      x29, x29
0x1002db284: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xc4c
0x1002db288: mov      x22, x0
0x1002db28c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002db290: add      x2, x2, #0x48  ; cf@"InternationalMobileEquipmentIdentity"
0x1002db294: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_ucrt+0xc5c
0x1002db298: mov      x26, x0
0x1002db29c: mov      x0, x22
0x1002db2a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xc68
0x1002db2a4: mov      x0, x26
0x1002db2a8: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xc70
0x1002db2ac: mov      x29, x29
0x1002db2b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xc78
0x1002db2b4: cbz      x0, #0x1002db2d8
0x1002db2b8: mov      x22, x0
0x1002db2bc: mov      x0, x26
0x1002db2c0: ldr      x2, [sp, #0x60]
0x1002db2c4: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_ucrt+0xc8c
0x1002db2c8: mov      x23, x0
0x1002db2cc: mov      x0, x22
0x1002db2d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xc98
0x1002db2d4: tbnz     w23, #0, #0x1002db324
0x1002db2d8: str      x26, [sp, #0x20]
0x1002db2dc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db2e0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db2e4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db2e8: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db2ec: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db2f0: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002db2f4: add      x5, x5, #0x688  ; cf@"Invalid IMEI."
0x1002db2f8: mov      w1, #0xd89
0x1002db2fc: mov      x3, #-1
0x1002db300: mov      x4, #0
0x1002db304: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0xccc
0x1002db308: mov      x29, x29
0x1002db30c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xcd4
0x1002db310: str      x0, [sp, #0x10]
0x1002db314: mov      x0, x21
0x1002db318: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xce0
0x1002db31c: b        #0x1002db1a8
0x1002db320: mov      x26, #0
0x1002db324: ldr      x0, [sp, #0x58]
0x1002db328: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xcf0
0x1002db32c: mov      x29, x29
0x1002db330: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xcf8
0x1002db334: mov      x22, x0
0x1002db338: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xd00
0x1002db33c: str      x26, [sp, #0x20]
0x1002db340: cbz      x22, #0x1002db3ec
0x1002db344: ldr      x0, [x28, #0x40]
0x1002db348: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_ucrt+0xd10
0x1002db34c: mov      x29, x29
0x1002db350: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xd18
0x1002db354: mov      x22, x0
0x1002db358: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002db35c: add      x2, x2, #0x6a8  ; cf@"InternationalMobileEquipmentIdentity2"
0x1002db360: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_ucrt+0xd28
0x1002db364: mov      x26, x0
0x1002db368: mov      x0, x22
0x1002db36c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xd34
0x1002db370: mov      x0, x26
0x1002db374: bl       #0x100002480  ; _isNSString+0x0  ; _verify_ucrt+0xd3c
0x1002db378: mov      x29, x29
0x1002db37c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xd44
0x1002db380: str      x26, [sp, #0x18]
0x1002db384: cbz      x0, #0x1002db3a8
0x1002db388: mov      x22, x0
0x1002db38c: mov      x0, x26
0x1002db390: ldr      x2, [sp, #0x58]
0x1002db394: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _verify_ucrt+0xd5c
0x1002db398: mov      x23, x0
0x1002db39c: mov      x0, x22
0x1002db3a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xd68
0x1002db3a4: tbnz     w23, #0, #0x1002db3f0
0x1002db3a8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002db3ac: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002db3b0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002db3b4: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002db3b8: add      x0, x0, #0x5dc  ; c@"verify_ucrt"
0x1002db3bc: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002db3c0: add      x5, x5, #0x6c8  ; cf@"Invalid IMEI2."
0x1002db3c4: mov      w1, #0xd91
0x1002db3c8: mov      x3, #-1
0x1002db3cc: mov      x4, #0
0x1002db3d0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_ucrt+0xd98
0x1002db3d4: mov      x29, x29
0x1002db3d8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_ucrt+0xda0
0x1002db3dc: str      x0, [sp, #0x10]
0x1002db3e0: mov      x0, x21
0x1002db3e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_ucrt+0xdac
0x1002db3e8: b        #0x1002db1ac
0x1002db3ec: str      xzr, [sp, #0x18]
0x1002db3f0: cbz      w19, #0x1002db224
0x1002db3f4: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002db3f8: add      x8, x8, #0xb0  ; _kMAOptionsBAAOIDDeviceOSInformation+0x0
0x1002db3fc: ldr      x1, [x8]  ; -> cf@"1.2.840.113635.100.8.7"