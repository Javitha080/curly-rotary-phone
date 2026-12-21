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
0x1002dd018: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _copyUCRTVersionInformation+0x28
0x1002dd01c: mov      x19, x0
0x1002dd020: cbz      x0, #0x1002dd100
0x1002dd024: str      xzr, [sp]
0x1002dd028: mov      x1, sp
0x1002dd02c: mov      x0, x19
0x1002dd030: bl       #0x1002db660  ; _copyUCRT+0x0  ; _copyUCRTVersionInformation+0x40
0x1002dd034: mov      x21, x0
0x1002dd038: ldr      x0, [sp]
0x1002dd03c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _copyUCRTVersionInformation+0x4c
0x1002dd040: mov      x22, x0
0x1002dd044: cbz      x21, #0x1002dd144
0x1002dd048: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002dd04c: add      x8, x8, #0xb0  ; _kMAOptionsBAAOIDDeviceOSInformation+0x0
0x1002dd050: ldr      x1, [x8]  ; -> cf@"1.2.840.113635.100.8.7"
0x1002dd054: str      xzr, [sp, #8]
0x1002dd058: add      x2, sp, #8
0x1002dd05c: mov      x0, x21
0x1002dd060: bl       #0x1002e6da0  ; _lockcrypto_query_certificate_properties+0x0  ; _copyUCRTVersionInformation+0x70
0x1002dd064: mov      x29, x29
0x1002dd068: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copyUCRTVersionInformation+0x78
0x1002dd06c: mov      x23, x0
0x1002dd070: ldr      x0, [sp, #8]
0x1002dd074: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _copyUCRTVersionInformation+0x84
0x1002dd078: mov      x24, x0
0x1002dd07c: cbz      x23, #0x1002dd1a4
0x1002dd080: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002dd084: add      x2, x2, #0x708  ; cf@"1400"
0x1002dd088: mov      x0, x23
0x1002dd08c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _copyUCRTVersionInformation+0x9c
0x1002dd090: mov      x29, x29
0x1002dd094: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copyUCRTVersionInformation+0xa4
0x1002dd098: mov      x25, x0
0x1002dd09c: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002dd0a0: add      x2, x2, #0x728  ; cf@"1403"
0x1002dd0a4: mov      x0, x23
0x1002dd0a8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _copyUCRTVersionInformation+0xb8
0x1002dd0ac: mov      x29, x29
0x1002dd0b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copyUCRTVersionInformation+0xc0
0x1002dd0b4: mov      x27, x0
0x1002dd0b8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002dd0bc: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x1002dd0c0: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _copyUCRTVersionInformation+0xd0
0x1002dd0c4: mov      x26, x0
0x1002dd0c8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dd0cc: add      x8, x8, #0x688  ; _kMAProductVersion+0x0
0x1002dd0d0: ldr      x3, [x8]  ; -> cf@"ProductVersion"
0x1002dd0d4: mov      x2, x25
0x1002dd0d8: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _copyUCRTVersionInformation+0xe8
0x1002dd0dc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dd0e0: add      x8, x8, #0x680  ; _kMABuildVersion+0x0
0x1002dd0e4: ldr      x3, [x8]  ; -> cf@"BuildVersion"
0x1002dd0e8: mov      x0, x26
0x1002dd0ec: mov      x2, x27
0x1002dd0f0: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _copyUCRTVersionInformation+0x100
0x1002dd0f4: mov      x28, x22
0x1002dd0f8: cbz      x26, #0x1002dd1f0
0x1002dd0fc: b        #0x1002dd200
0x1002dd100: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dd104: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002dd108: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002dd10c: adrp     x0, #0x1003b4000  ; page 0x1003b4000
0x1002dd110: add      x0, x0, #0xca9  ; c@"copyUCRTVersionInformation"
0x1002dd114: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002dd118: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002dd11c: mov      w1, #0x5a1
0x1002dd120: mov      x3, #-1
0x1002dd124: mov      x4, #0
0x1002dd128: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _copyUCRTVersionInformation+0x138
0x1002dd12c: mov      x29, x29
0x1002dd130: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copyUCRTVersionInformation+0x140
0x1002dd134: mov      x23, x0
0x1002dd138: mov      x21, #0
0x1002dd13c: cbnz     x20, #0x1002dd188
0x1002dd140: b        #0x1002dd194
0x1002dd144: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dd148: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002dd14c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002dd150: adrp     x0, #0x1003b4000  ; page 0x1003b4000
0x1002dd154: add      x0, x0, #0xca9  ; c@"copyUCRTVersionInformation"
0x1002dd158: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002dd15c: add      x5, x5, #0xdc8  ; cf@"Failed to copy UCRT."
0x1002dd160: mov      w1, #0x5a7
0x1002dd164: mov      x3, #-1
0x1002dd168: mov      x4, x22
0x1002dd16c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _copyUCRTVersionInformation+0x17c
0x1002dd170: mov      x29, x29
0x1002dd174: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copyUCRTVersionInformation+0x184
0x1002dd178: mov      x23, x0
0x1002dd17c: mov      x0, x22
0x1002dd180: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x190
0x1002dd184: cbz      x20, #0x1002dd194
0x1002dd188: mov      x0, x23
0x1002dd18c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _copyUCRTVersionInformation+0x19c
0x1002dd190: str      x23, [x20]
0x1002dd194: mov      x20, #0
0x1002dd198: mov      x22, #0
0x1002dd19c: cbnz     x21, #0x1002dd244
0x1002dd1a0: b        #0x1002dd250
0x1002dd1a4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dd1a8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002dd1ac: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002dd1b0: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002dd1b4: add      x0, x0, #0x875  ; c@"copy_ucrt_version_info"
0x1002dd1b8: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002dd1bc: add      x5, x5, #0x6e8  ; cf@"Failed to query UCRT device OS information."
0x1002dd1c0: mov      w1, #0x80
0x1002dd1c4: mov      x3, #-1
0x1002dd1c8: mov      x4, x24
0x1002dd1cc: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; _copyUCRTVersionInformation+0x1dc
0x1002dd1d0: mov      x29, x29
0x1002dd1d4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copyUCRTVersionInformation+0x1e4
0x1002dd1d8: mov      x26, x0
0x1002dd1dc: mov      x0, x24
0x1002dd1e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x1f0
0x1002dd1e4: mov      x27, #0
0x1002dd1e8: mov      x25, #0
0x1002dd1ec: mov      x24, x26
0x1002dd1f0: mov      x0, x24
0x1002dd1f4: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _copyUCRTVersionInformation+0x204
0x1002dd1f8: mov      x26, #0
0x1002dd1fc: mov      x28, x24
0x1002dd200: mov      x0, x24
0x1002dd204: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x214
0x1002dd208: mov      x0, x27
0x1002dd20c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x21c
0x1002dd210: mov      x0, x25
0x1002dd214: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x224
0x1002dd218: mov      x0, x23
0x1002dd21c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x22c
0x1002dd220: mov      x0, x28
0x1002dd224: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _copyUCRTVersionInformation+0x234
0x1002dd228: mov      x23, x0
0x1002dd22c: mov      x0, x22
0x1002dd230: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x240
0x1002dd234: cbz      x26, #0x1002dd29c
0x1002dd238: mov      x0, x26
0x1002dd23c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _copyUCRTVersionInformation+0x24c
0x1002dd240: mov      x20, x0
0x1002dd244: mov      x0, x21
0x1002dd248: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _copyUCRTVersionInformation+0x258
0x1002dd24c: mov      x22, x20
0x1002dd250: mov      x0, x23
0x1002dd254: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x264
0x1002dd258: mov      x0, x22
0x1002dd25c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x26c
0x1002dd260: mov      x0, x19
0x1002dd264: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x274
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
0x1002dd298: b        #0x10034ef5c
0x1002dd29c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002dd2a0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002dd2a4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002dd2a8: adrp     x0, #0x1003b4000  ; page 0x1003b4000
0x1002dd2ac: add      x0, x0, #0xca9  ; c@"copyUCRTVersionInformation"
0x1002dd2b0: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002dd2b4: add      x5, x5, #0xde8  ; cf@"Failed to copy UCRT version info."
0x1002dd2b8: mov      w1, #0x5ad
0x1002dd2bc: mov      x3, #-1
0x1002dd2c0: mov      x4, x23
0x1002dd2c4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _copyUCRTVersionInformation+0x2d4
0x1002dd2c8: mov      x29, x29
0x1002dd2cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copyUCRTVersionInformation+0x2dc
0x1002dd2d0: mov      x22, x0
0x1002dd2d4: mov      x0, x23
0x1002dd2d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copyUCRTVersionInformation+0x2e8
0x1002dd2dc: mov      x23, x22
0x1002dd2e0: cbnz     x20, #0x1002dd188
0x1002dd2e4: b        #0x1002dd194
0x1002dd2e8: pacibsp  
0x1002dd2ec: sub      sp, sp, #0x130
0x1002dd2f0: stp      x28, x27, [sp, #0xe0]
0x1002dd2f4: stp      x24, x23, [sp, #0xf0]
0x1002dd2f8: stp      x22, x21, [sp, #0x100]
0x1002dd2fc: stp      x20, x19, [sp, #0x110]
0x1002dd300: stp      x29, x30, [sp, #0x120]
0x1002dd304: add      x29, sp, #0x120
0x1002dd308: mov      x20, x1
0x1002dd30c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _create_cert_request+0x24
0x1002dd310: mov      x19, x0
0x1002dd314: sub      x8, x29, #0x70
0x1002dd318: stp      xzr, x8, [x29, #-0x70]
0x1002dd31c: adrp     x9, #0x100353000  ; page 0x100353000
0x1002dd320: ldr      d0, [x9, #0x8c8]
0x1002dd324: stur     d0, [x29, #-0x60]
0x1002dd328: add      x9, x8, #0x18
0x1002dd32c: adrp     x16, #0x1002d8000  ; page 0x1002d8000
0x1002dd330: add      x16, x16, #0x600  ; ___Block_byref_object_copy_+0x0
0x1002dd334: pacia    x16, x9
0x1002dd338: stur     x16, [x29, #-0x58]
0x1002dd33c: add      x8, x8, #0x20
0x1002dd340: adrp     x16, #0x100006000  ; page 0x100006000
0x1002dd344: add      x16, x16, #0x520  ; ___Block_byref_object_dispose_+0x0
0x1002dd348: pacia    x16, x8
0x1002dd34c: stp      x16, xzr, [x29, #-0x50]
0x1002dd350: add      x8, sp, #0x80
0x1002dd354: stp      xzr, x8, [sp, #0x80]
0x1002dd358: str      d0, [sp, #0x90]
0x1002dd35c: add      x9, x8, #0x18
0x1002dd360: adrp     x16, #0x1002d8000  ; page 0x1002d8000
0x1002dd364: add      x16, x16, #0x600  ; ___Block_byref_object_copy_+0x0
0x1002dd368: pacia    x16, x9
0x1002dd36c: str      x16, [sp, #0x98]
0x1002dd370: add      x8, x8, #0x20
0x1002dd374: adrp     x16, #0x100006000  ; page 0x100006000
0x1002dd378: add      x16, x16, #0x520  ; ___Block_byref_object_dispose_+0x0
0x1002dd37c: pacia    x16, x8
0x1002dd380: stp      x16, xzr, [sp, #0xa0]
0x1002dd384: add      x8, sp, #0x50
0x1002dd388: stp      xzr, x8, [sp, #0x50]
0x1002dd38c: str      d0, [sp, #0x60]
0x1002dd390: add      x9, x8, #0x18
0x1002dd394: adrp     x16, #0x1002d8000  ; page 0x1002d8000
0x1002dd398: add      x16, x16, #0x600  ; ___Block_byref_object_copy_+0x0
0x1002dd39c: pacia    x16, x9
0x1002dd3a0: str      x16, [sp, #0x68]
0x1002dd3a4: add      x8, x8, #0x20
0x1002dd3a8: adrp     x16, #0x100006000  ; page 0x100006000
0x1002dd3ac: add      x16, x16, #0x520  ; ___Block_byref_object_dispose_+0x0
0x1002dd3b0: pacia    x16, x8
0x1002dd3b4: stp      x16, xzr, [sp, #0x70]
0x1002dd3b8: adrp     x8, #0x100400000  ; page 0x100400000
0x1002dd3bc: ldr      x8, [x8, #0xbb8]  ; -> __mh_execute_header+0x0
0x1002dd3c0: cmn      x8, #1
0x1002dd3c4: b.ne     #0x1002dd654
0x1002dd3c8: adrp     x8, #0x100400000  ; page 0x100400000
0x1002dd3cc: ldr      x21, [x8, #0xbb0]  ; -> __mh_execute_header+0x0
0x1002dd3d0: cbz      x21, #0x1002dd464
0x1002dd3d4: add      x8, sp, #0x10
0x1002dd3d8: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002dd3dc: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002dd3e0: mov      x17, x8
0x1002dd3e4: movk     x17, #0x6ae1, lsl #48
0x1002dd3e8: pacda    x16, x17
0x1002dd3ec: str      x16, [sp, #0x10]
0x1002dd3f0: adrp     x9, #0x100353000  ; page 0x100353000
0x1002dd3f4: ldr      d0, [x9, #0x8a0]
0x1002dd3f8: str      d0, [sp, #0x18]
0x1002dd3fc: add      x8, x8, #0x10