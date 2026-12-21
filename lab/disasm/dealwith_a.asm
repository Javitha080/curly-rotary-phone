0x1002f401c: pacibsp  
0x1002f4020: sub      sp, sp, #0x1b0
0x1002f4024: stp      d9, d8, [sp, #0x140]
0x1002f4028: stp      x28, x27, [sp, #0x150]
0x1002f402c: stp      x26, x25, [sp, #0x160]
0x1002f4030: stp      x24, x23, [sp, #0x170]
0x1002f4034: stp      x22, x21, [sp, #0x180]
0x1002f4038: stp      x20, x19, [sp, #0x190]
0x1002f403c: stp      x29, x30, [sp, #0x1a0]
0x1002f4040: add      x29, sp, #0x1a0
0x1002f4044: mov      x20, x1
0x1002f4048: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x2c
0x1002f404c: mov      x19, x0
0x1002f4050: add      x26, sp, #0x90
0x1002f4054: stp      xzr, x26, [sp, #0x90]
0x1002f4058: adrp     x8, #0x100353000  ; page 0x100353000
0x1002f405c: ldr      d0, [x8, #0x8c8]
0x1002f4060: str      d0, [sp, #0xa0]
0x1002f4064: add      x8, x26, #0x18
0x1002f4068: adrp     x16, #0x1002f5000  ; page 0x1002f5000
0x1002f406c: add      x16, x16, #0xa80  ; ___Block_byref_object_copy_+0x0
0x1002f4070: pacia    x16, x8
0x1002f4074: str      x16, [sp, #0xa8]
0x1002f4078: add      x8, x26, #0x20
0x1002f407c: adrp     x16, #0x100006000  ; page 0x100006000
0x1002f4080: add      x16, x16, #0x550  ; ___Block_byref_object_dispose_+0x0
0x1002f4084: pacia    x16, x8
0x1002f4088: stp      x16, xzr, [sp, #0xb0]
0x1002f408c: strb     wzr, [sp, #0x8f]
0x1002f4090: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f4094: add      x8, x8, #0x668  ; c@"hD?"
0x1002f4098: ldr      x22, [x8]  ; -> cf@"ActivationState"
0x1002f409c: mov      x1, #0
0x1002f40a0: mov      x2, x22
0x1002f40a4: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _dealwith_activation+0x88
0x1002f40a8: mov      x29, x29
0x1002f40ac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x90
0x1002f40b0: mov      x23, x0
0x1002f40b4: bl       #0x100002480  ; _isNSString+0x0  ; _dealwith_activation+0x98
0x1002f40b8: mov      x29, x29
0x1002f40bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0xa0
0x1002f40c0: mov      x21, x0
0x1002f40c4: mov      x0, x23
0x1002f40c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0xac
0x1002f40cc: cbnz     x21, #0x1002f40e4
0x1002f40d0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f40d4: add      x8, x8, #0x340  ; c@"H8?"
0x1002f40d8: ldr      x0, [x8]  ; -> cf@"Unactivated"
0x1002f40dc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0xc0
0x1002f40e0: mov      x21, x0
0x1002f40e4: bl       #0x1002ec654  ; _use_hactivation+0x0  ; _dealwith_activation+0xc8
0x1002f40e8: cbz      w0, #0x1002f4164
0x1002f40ec: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f40f0: add      x0, x0, #0xb7b  ; c@"dealwith_activation"
0x1002f40f4: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f40f8: add      x2, x2, #0xe8  ; cf@"Hactivation is enabled, short circuiting activation state to Activated."
0x1002f40fc: mov      w1, #0
0x1002f4100: bl       #0x1002d7aec  ; _maLog+0x0  ; _dealwith_activation+0xe4
0x1002f4104: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f4108: add      x8, x8, #0x348  ; c@"h8?"
0x1002f410c: ldr      x3, [x8]  ; -> cf@"Activated"
0x1002f4110: mov      x0, x19
0x1002f4114: mov      x1, #0
0x1002f4118: mov      x2, x22
0x1002f411c: mov      w4, #0
0x1002f4120: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _dealwith_activation+0x104
0x1002f4124: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f4128: add      x8, x8, #0x6f8  ; c@"hF?"
0x1002f412c: ldr      x2, [x8]  ; -> cf@"BrickState"
0x1002f4130: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x1002f4134: ldr      x3, [x3, #0x190]  ; -> __mh_execute_header+0x199
0x1002f4138: mov      x0, x19
0x1002f413c: mov      x1, #0
0x1002f4140: mov      w4, #0
0x1002f4144: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _dealwith_activation+0x128
0x1002f4148: mov      x25, #0
0x1002f414c: mov      x26, #0
0x1002f4150: mov      x27, #0
0x1002f4154: mov      x23, #0
0x1002f4158: mov      x24, #0
0x1002f415c: mov      w28, #1
0x1002f4160: b        #0x1002f4304
0x1002f4164: ldr      x24, [sp, #0x98]
0x1002f4168: ldr      x8, [x24, #0x28]!
0x1002f416c: stp      x8, xzr, [sp, #0x78]
0x1002f4170: add      x1, sp, #0x80
0x1002f4174: add      x2, sp, #0x8f
0x1002f4178: add      x3, sp, #0x78
0x1002f417c: mov      x0, x19
0x1002f4180: bl       #0x1002efdd8  ; _load_and_validate_activation_record+0x0  ; _dealwith_activation+0x164
0x1002f4184: mov      x25, x0
0x1002f4188: ldr      x0, [sp, #0x80]
0x1002f418c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x170
0x1002f4190: mov      x23, x0
0x1002f4194: ldr      x1, [sp, #0x78]
0x1002f4198: mov      x0, x24
0x1002f419c: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; _dealwith_activation+0x180
0x1002f41a0: tbz      w25, #0, #0x1002f4220
0x1002f41a4: ldrb     w8, [sp, #0x8f]
0x1002f41a8: cmp      w8, #1
0x1002f41ac: b.ne     #0x1002f43f8
0x1002f41b0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f41b4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f41b8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f41bc: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f41c0: add      x0, x0, #0xb7b  ; c@"dealwith_activation"
0x1002f41c4: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f41c8: add      x5, x5, #0x128  ; cf@"Invalid activation record type (actual, expected): (temporal, production)"
0x1002f41cc: mov      w1, #0xee4
0x1002f41d0: mov      x3, #-1
0x1002f41d4: mov      x4, #0
0x1002f41d8: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; _dealwith_activation+0x1bc
0x1002f41dc: mov      x29, x29
0x1002f41e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x1c4
0x1002f41e4: ldr      x9, [sp, #0x98]
0x1002f41e8: ldr      x8, [x9, #0x28]
0x1002f41ec: str      x0, [x9, #0x28]
0x1002f41f0: mov      x0, x8
0x1002f41f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x1d8
0x1002f41f8: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; _dealwith_activation+0x1dc
0x1002f41fc: mov      x29, x29
0x1002f4200: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x1e4
0x1002f4204: mov      x24, x0
0x1002f4208: mov      w1, #0x11
0x1002f420c: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; _dealwith_activation+0x1f0
0x1002f4210: cbnz     w0, #0x1002f47b8
0x1002f4214: mov      x0, x24
0x1002f4218: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x1fc
0x1002f421c: b        #0x1002f42e4
0x1002f4220: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f4224: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f4228: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f422c: ldr      x8, [sp, #0x98]
0x1002f4230: ldr      x4, [x8, #0x28]  ; -> cf@"com.apple.lockdown.identity.activation"
0x1002f4234: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f4238: add      x0, x0, #0xb7b  ; c@"dealwith_activation"
0x1002f423c: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f4240: add      x5, x5, #0x108  ; cf@"Failed to load or validate activation record."
0x1002f4244: mov      w1, #0xed0
0x1002f4248: mov      x3, #-1
0x1002f424c: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; _dealwith_activation+0x230
0x1002f4250: mov      x29, x29
0x1002f4254: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x238
0x1002f4258: ldr      x9, [sp, #0x98]
0x1002f425c: ldr      x8, [x9, #0x28]
0x1002f4260: str      x0, [x9, #0x28]
0x1002f4264: mov      x0, x8
0x1002f4268: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x24c
0x1002f426c: bl       #0x100321bf4  ; _isRunningInRecovery+0x0  ; _dealwith_activation+0x250
0x1002f4270: tbnz     w0, #0, #0x1002f42f0
0x1002f4274: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f4278: add      x8, x8, #0x348  ; c@"h8?"
0x1002f427c: ldr      x2, [x8]  ; -> cf@"Activated"
0x1002f4280: mov      x0, x21
0x1002f4284: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _dealwith_activation+0x268
0x1002f4288: cbz      w0, #0x1002f42e4
0x1002f428c: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; _dealwith_activation+0x270
0x1002f4290: mov      x29, x29
0x1002f4294: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x278
0x1002f4298: mov      x24, x0
0x1002f429c: mov      w1, #0x11
0x1002f42a0: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; _dealwith_activation+0x284
0x1002f42a4: cbnz     w0, #0x1002f4930
0x1002f42a8: mov      x0, x24
0x1002f42ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x290
0x1002f42b0: ldr      x8, [sp, #0x98]
0x1002f42b4: ldr      x8, [x8, #0x28]  ; -> cf@"UCRTUnavailable"
0x1002f42b8: str      x8, [sp]
0x1002f42bc: adrp     x3, #0x1003b8000  ; page 0x1003b8000
0x1002f42c0: add      x3, x3, #0xb7b  ; c@"dealwith_activation"
0x1002f42c4: adrp     x6, #0x1003ec000  ; page 0x1003ec000
0x1002f42c8: add      x6, x6, #0x588  ; cf@"%@"
0x1002f42cc: mov      x0, x19
0x1002f42d0: mov      w1, #0x22
0x1002f42d4: mov      x2, #-1
0x1002f42d8: mov      w4, #0xed8
0x1002f42dc: mov      x5, #0
0x1002f42e0: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; _dealwith_activation+0x2c4
0x1002f42e4: mov      x0, x19
0x1002f42e8: mov      w1, #1
0x1002f42ec: bl       #0x1002fc178  ; _handle_deactivate+0x0  ; _dealwith_activation+0x2d0
0x1002f42f0: mov      x25, #0
0x1002f42f4: mov      x26, #0
0x1002f42f8: mov      x27, #0
0x1002f42fc: mov      x24, #0
0x1002f4300: mov      w28, #0
0x1002f4304: mov      x0, x19
0x1002f4308: mov      x1, #0
0x1002f430c: mov      x2, x22
0x1002f4310: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _dealwith_activation+0x2f4
0x1002f4314: mov      x29, x29
0x1002f4318: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x2fc
0x1002f431c: mov      x22, x0
0x1002f4320: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f4324: add      x0, x0, #0xb7b  ; c@"dealwith_activation"
0x1002f4328: str      x22, [sp]
0x1002f432c: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f4330: add      x2, x2, #0x1e8  ; cf@"Activation State: %@"
0x1002f4334: mov      w1, #0
0x1002f4338: bl       #0x1002d7aec  ; _maLog+0x0  ; _dealwith_activation+0x31c
0x1002f433c: mov      x0, x22
0x1002f4340: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x324
0x1002f4344: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f4348: add      x8, x8, #0x6c8  ; _kMAActivationExpired+0x0
0x1002f434c: ldr      x2, [x8]  ; -> cf@"ActivationExpired"
0x1002f4350: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x1002f4354: ldr      x3, [x3, #0x190]  ; -> __mh_execute_header+0x199
0x1002f4358: mov      x0, x19
0x1002f435c: mov      x1, #0
0x1002f4360: mov      w4, #1
0x1002f4364: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _dealwith_activation+0x348
0x1002f4368: cmp      x20, #0
0x1002f436c: csinc    w8, w28, wzr, ne
0x1002f4370: tbnz     w8, #0, #0x1002f4384
0x1002f4374: ldr      x8, [sp, #0x98]
0x1002f4378: ldr      x0, [x8, #0x28]  ; -> cf@"UIKUpgradeRequired"
0x1002f437c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _dealwith_activation+0x360
0x1002f4380: str      x0, [x20]
0x1002f4384: mov      x0, x27
0x1002f4388: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x36c
0x1002f438c: mov      x0, x26
0x1002f4390: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x374
0x1002f4394: mov      x0, x25
0x1002f4398: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x37c
0x1002f439c: mov      x0, x21
0x1002f43a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x384
0x1002f43a4: mov      x0, x23
0x1002f43a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x38c
0x1002f43ac: mov      x0, x24
0x1002f43b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x394
0x1002f43b4: add      x0, sp, #0x90
0x1002f43b8: mov      w1, #8
0x1002f43bc: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _dealwith_activation+0x3a0
0x1002f43c0: ldr      x0, [sp, #0xb8]
0x1002f43c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x3a8
0x1002f43c8: mov      x0, x19
0x1002f43cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x3b0
0x1002f43d0: mov      x0, x28
0x1002f43d4: ldp      x29, x30, [sp, #0x1a0]
0x1002f43d8: ldp      x20, x19, [sp, #0x190]
0x1002f43dc: ldp      x22, x21, [sp, #0x180]
0x1002f43e0: ldp      x24, x23, [sp, #0x170]
0x1002f43e4: ldp      x26, x25, [sp, #0x160]
0x1002f43e8: ldp      x28, x27, [sp, #0x150]
0x1002f43ec: ldp      d9, d8, [sp, #0x140]
0x1002f43f0: add      sp, sp, #0x1b0
0x1002f43f4: retab    
0x1002f43f8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f43fc: add      x8, x8, #0x7c8  ; _kMACollectionLastPerformed+0x0
0x1002f4400: ldr      x25, [x8]  ; -> cf@"CollectionLastPerformed"
0x1002f4404: mov      x0, x19
0x1002f4408: mov      x1, #0
0x1002f440c: mov      x2, x25
0x1002f4410: bl       #0x1002e20b8  ; _data_ark_exists+0x0  ; _dealwith_activation+0x3f4
0x1002f4414: cbz      w0, #0x1002f44ec
0x1002f4418: bl       #0x100006480  ; _copy_suinfo_directory_path+0x0  ; _dealwith_activation+0x3fc
0x1002f441c: mov      x29, x29
0x1002f4420: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x404
0x1002f4424: mov      x26, x0
0x1002f4428: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f442c: add      x2, x2, #0xc8  ; cf@"psc.sui"
0x1002f4430: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _dealwith_activation+0x414
0x1002f4434: mov      x29, x29
0x1002f4438: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x41c
0x1002f443c: mov      x24, x0
0x1002f4440: mov      x0, x26
0x1002f4444: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x428
0x1002f4448: cbz      x24, #0x1002f44f0
0x1002f444c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f4450: ldr      x0, [x8, #0x220]  ; -> c@"list"
0x1002f4454: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _dealwith_activation+0x438
0x1002f4458: mov      x29, x29
0x1002f445c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x440
0x1002f4460: mov      x26, x0
0x1002f4464: mov      x2, x24
0x1002f4468: mov      x3, #0
0x1002f446c: bl       #0x1003506a0  ; objc_msgSend$fileExistsAtPath:isDirectory:  ; _dealwith_activation+0x450
0x1002f4470: mov      x27, x0
0x1002f4474: mov      x0, x26
0x1002f4478: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x45c
0x1002f447c: tbnz     w27, #0, #0x1002f44f0
0x1002f4480: mov      x0, x19
0x1002f4484: mov      x1, #0
0x1002f4488: mov      x2, x25
0x1002f448c: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _dealwith_activation+0x470
0x1002f4490: mov      x29, x29
0x1002f4494: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x478
0x1002f4498: mov      x26, x0
0x1002f449c: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f44a0: add      x0, x0, #0xb7b  ; c@"dealwith_activation"
0x1002f44a4: str      x26, [sp]
0x1002f44a8: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f44ac: add      x2, x2, #0x148  ; cf@"suinfo from %@ is now missing."
0x1002f44b0: mov      w1, #0
0x1002f44b4: bl       #0x1002d7aec  ; _maLog+0x0  ; _dealwith_activation+0x498
0x1002f44b8: mov      x0, x26
0x1002f44bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x4a0
0x1002f44c0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f44c4: add      x8, x8, #0x7b0  ; c@"HI?"
0x1002f44c8: ldr      x2, [x8]  ; -> cf@"PCRTToken"
0x1002f44cc: mov      x0, x19
0x1002f44d0: mov      x1, #0
0x1002f44d4: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _dealwith_activation+0x4b8
0x1002f44d8: mov      x0, x19
0x1002f44dc: mov      x1, #0
0x1002f44e0: mov      x2, x25
0x1002f44e4: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _dealwith_activation+0x4c8
0x1002f44e8: b        #0x1002f44f0
0x1002f44ec: mov      x24, #0
0x1002f44f0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f44f4: add      x8, x8, #0x6c8  ; _kMAActivationExpired+0x0
0x1002f44f8: ldr      x2, [x8]  ; -> cf@"ActivationExpired"
0x1002f44fc: mov      x0, x19