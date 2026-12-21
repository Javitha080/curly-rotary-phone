# range_1002f401c_1002f49ec  0x1002f401c..0x1002f49ec  (0x9d0 bytes, 628 insns)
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
0x1002f4048: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f404c: mov      x19, x0
0x1002f4050: add      x26, sp, #0x90
0x1002f4054: stp      xzr, x26, [sp, #0x90]
0x1002f4058: adrp     x8, #0x100353000
0x1002f405c: ldr      d0, [x8, #0x8c8]
0x1002f4060: str      d0, [sp, #0xa0]
0x1002f4064: add      x8, x26, #0x18
0x1002f4068: adrp     x16, #0x1002f5000
0x1002f406c: add      x16, x16, #0xa80
0x1002f4070: pacia    x16, x8
0x1002f4074: str      x16, [sp, #0xa8]
0x1002f4078: add      x8, x26, #0x20
0x1002f407c: adrp     x16, #0x100006000
0x1002f4080: add      x16, x16, #0x550
0x1002f4084: pacia    x16, x8
0x1002f4088: stp      x16, xzr, [sp, #0xb0]
0x1002f408c: strb     wzr, [sp, #0x8f]
0x1002f4090: adrp     x8, #0x1003d1000
0x1002f4094: add      x8, x8, #0x668
0x1002f4098: ldr      x22, [x8]
0x1002f409c: mov      x1, #0
0x1002f40a0: mov      x2, x22
0x1002f40a4: bl       #0x1000020e0  ; -> _data_ark_copy
0x1002f40a8: mov      x29, x29
0x1002f40ac: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f40b0: mov      x23, x0
0x1002f40b4: bl       #0x100002480  ; -> _isNSString
0x1002f40b8: mov      x29, x29
0x1002f40bc: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f40c0: mov      x21, x0
0x1002f40c4: mov      x0, x23
0x1002f40c8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f40cc: cbnz     x21, #0x1002f40e4
0x1002f40d0: adrp     x8, #0x1003d1000
0x1002f40d4: add      x8, x8, #0x340
0x1002f40d8: ldr      x0, [x8]
0x1002f40dc: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f40e0: mov      x21, x0
0x1002f40e4: bl       #0x1002ec654  ; -> _use_hactivation
0x1002f40e8: cbz      w0, #0x1002f4164
0x1002f40ec: adrp     x0, #0x1003b8000
0x1002f40f0: add      x0, x0, #0xb7b
0x1002f40f4: adrp     x2, #0x1003f0000
0x1002f40f8: add      x2, x2, #0xe8  ; STR 'Hactivation is enabled, short circuiting activation state to Activated.'
0x1002f40fc: mov      w1, #0
0x1002f4100: bl       #0x1002d7aec  ; -> _maLog
0x1002f4104: adrp     x8, #0x1003d1000
0x1002f4108: add      x8, x8, #0x348
0x1002f410c: ldr      x3, [x8]
0x1002f4110: mov      x0, x19
0x1002f4114: mov      x1, #0
0x1002f4118: mov      x2, x22
0x1002f411c: mov      w4, #0
0x1002f4120: bl       #0x1002e1788  ; -> _data_ark_set
0x1002f4124: adrp     x8, #0x1003d1000
0x1002f4128: add      x8, x8, #0x6f8
0x1002f412c: ldr      x2, [x8]
0x1002f4130: adrp     x3, #0x1003fb000
0x1002f4134: ldr      x3, [x3, #0x190]
0x1002f4138: mov      x0, x19
0x1002f413c: mov      x1, #0
0x1002f4140: mov      w4, #0
0x1002f4144: bl       #0x1002e1788  ; -> _data_ark_set
0x1002f4148: mov      x25, #0
0x1002f414c: mov      x26, #0
0x1002f4150: mov      x27, #0
0x1002f4154: mov      x23, #0
0x1002f4158: mov      x24, #0
0x1002f415c: mov      w28, #1
0x1002f4160: b        #0x1002f4304  ; -> _dealwith_activation+0x2e8
0x1002f4164: ldr      x24, [sp, #0x98]
0x1002f4168: ldr      x8, [x24, #0x28]!
0x1002f416c: stp      x8, xzr, [sp, #0x78]
0x1002f4170: add      x1, sp, #0x80
0x1002f4174: add      x2, sp, #0x8f
0x1002f4178: add      x3, sp, #0x78
0x1002f417c: mov      x0, x19
0x1002f4180: bl       #0x1002efdd8  ; -> _load_and_validate_activation_record
0x1002f4184: mov      x25, x0
0x1002f4188: ldr      x0, [sp, #0x80]
0x1002f418c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f4190: mov      x23, x0
0x1002f4194: ldr      x1, [sp, #0x78]
0x1002f4198: mov      x0, x24
0x1002f419c: bl       #0x10034f07c  ; -> IMPORT _objc_storeStrong
0x1002f41a0: tbz      w25, #0, #0x1002f4220
0x1002f41a4: ldrb     w8, [sp, #0x8f]
0x1002f41a8: cmp      w8, #1
0x1002f41ac: b.ne     #0x1002f43f8
0x1002f41b0: adrp     x8, #0x1003d1000
0x1002f41b4: add      x8, x8, #0x120
0x1002f41b8: ldr      x2, [x8]
0x1002f41bc: adrp     x0, #0x1003b8000
0x1002f41c0: add      x0, x0, #0xb7b
0x1002f41c4: adrp     x5, #0x1003f0000
0x1002f41c8: add      x5, x5, #0x128  ; STR 'Invalid activation record type (actual, expected): (temporal, production)'
0x1002f41cc: mov      w1, #0xee4
0x1002f41d0: mov      x3, #-1
0x1002f41d4: mov      x4, #0
0x1002f41d8: bl       #0x1002d7bd0  ; -> _createAndLogError
0x1002f41dc: mov      x29, x29
0x1002f41e0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f41e4: ldr      x9, [sp, #0x98]
0x1002f41e8: ldr      x8, [x9, #0x28]
0x1002f41ec: str      x0, [x9, #0x28]
0x1002f41f0: mov      x0, x8
0x1002f41f4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f41f8: bl       #0x1002d7818  ; -> _copyLoggingHandle
0x1002f41fc: mov      x29, x29
0x1002f4200: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4204: mov      x24, x0
0x1002f4208: mov      w1, #0x11
0x1002f420c: bl       #0x10034f10c  ; -> IMPORT _os_log_type_enabled
0x1002f4210: cbnz     w0, #0x1002f47b8
0x1002f4214: mov      x0, x24
0x1002f4218: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f421c: b        #0x1002f42e4  ; -> _dealwith_activation+0x2c8
0x1002f4220: adrp     x8, #0x1003d1000
0x1002f4224: add      x8, x8, #0x120
0x1002f4228: ldr      x2, [x8]
0x1002f422c: ldr      x8, [sp, #0x98]
0x1002f4230: ldr      x4, [x8, #0x28]
0x1002f4234: adrp     x0, #0x1003b8000
0x1002f4238: add      x0, x0, #0xb7b
0x1002f423c: adrp     x5, #0x1003f0000
0x1002f4240: add      x5, x5, #0x108  ; STR 'Failed to load or validate activation record.'
0x1002f4244: mov      w1, #0xed0
0x1002f4248: mov      x3, #-1
0x1002f424c: bl       #0x1002d7bd0  ; -> _createAndLogError
0x1002f4250: mov      x29, x29
0x1002f4254: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4258: ldr      x9, [sp, #0x98]
0x1002f425c: ldr      x8, [x9, #0x28]
0x1002f4260: str      x0, [x9, #0x28]
0x1002f4264: mov      x0, x8
0x1002f4268: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f426c: bl       #0x100321bf4  ; -> _isRunningInRecovery
0x1002f4270: tbnz     w0, #0, #0x1002f42f0
0x1002f4274: adrp     x8, #0x1003d1000
0x1002f4278: add      x8, x8, #0x348
0x1002f427c: ldr      x2, [x8]
0x1002f4280: mov      x0, x21
0x1002f4284: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002f4288: cbz      w0, #0x1002f42e4
0x1002f428c: bl       #0x1002d7818  ; -> _copyLoggingHandle
0x1002f4290: mov      x29, x29
0x1002f4294: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4298: mov      x24, x0
0x1002f429c: mov      w1, #0x11
0x1002f42a0: bl       #0x10034f10c  ; -> IMPORT _os_log_type_enabled
0x1002f42a4: cbnz     w0, #0x1002f4930
0x1002f42a8: mov      x0, x24
0x1002f42ac: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f42b0: ldr      x8, [sp, #0x98]
0x1002f42b4: ldr      x8, [x8, #0x28]
0x1002f42b8: str      x8, [sp]
0x1002f42bc: adrp     x3, #0x1003b8000
0x1002f42c0: add      x3, x3, #0xb7b
0x1002f42c4: adrp     x6, #0x1003ec000
0x1002f42c8: add      x6, x6, #0x588  ; STR '%@'
0x1002f42cc: mov      x0, x19
0x1002f42d0: mov      w1, #0x22
0x1002f42d4: mov      x2, #-1
0x1002f42d8: mov      w4, #0xed8
0x1002f42dc: mov      x5, #0
0x1002f42e0: bl       #0x10030dbb0  ; -> _writeSplunkLog
0x1002f42e4: mov      x0, x19
0x1002f42e8: mov      w1, #1
0x1002f42ec: bl       #0x1002fc178  ; -> _handle_deactivate
0x1002f42f0: mov      x25, #0
0x1002f42f4: mov      x26, #0
0x1002f42f8: mov      x27, #0
0x1002f42fc: mov      x24, #0
0x1002f4300: mov      w28, #0
0x1002f4304: mov      x0, x19
0x1002f4308: mov      x1, #0
0x1002f430c: mov      x2, x22
0x1002f4310: bl       #0x1000020e0  ; -> _data_ark_copy
0x1002f4314: mov      x29, x29
0x1002f4318: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f431c: mov      x22, x0
0x1002f4320: adrp     x0, #0x1003b8000
0x1002f4324: add      x0, x0, #0xb7b
0x1002f4328: str      x22, [sp]
0x1002f432c: adrp     x2, #0x1003f0000
0x1002f4330: add      x2, x2, #0x1e8  ; STR 'Activation State: %@'
0x1002f4334: mov      w1, #0
0x1002f4338: bl       #0x1002d7aec  ; -> _maLog
0x1002f433c: mov      x0, x22
0x1002f4340: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4344: adrp     x8, #0x1003d1000
0x1002f4348: add      x8, x8, #0x6c8
0x1002f434c: ldr      x2, [x8]
0x1002f4350: adrp     x3, #0x1003fb000
0x1002f4354: ldr      x3, [x3, #0x190]
0x1002f4358: mov      x0, x19
0x1002f435c: mov      x1, #0
0x1002f4360: mov      w4, #1
0x1002f4364: bl       #0x1002e1788  ; -> _data_ark_set
0x1002f4368: cmp      x20, #0
0x1002f436c: csinc    w8, w28, wzr, ne
0x1002f4370: tbnz     w8, #0, #0x1002f4384
0x1002f4374: ldr      x8, [sp, #0x98]
0x1002f4378: ldr      x0, [x8, #0x28]
0x1002f437c: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002f4380: str      x0, [x20]
0x1002f4384: mov      x0, x27
0x1002f4388: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f438c: mov      x0, x26
0x1002f4390: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4394: mov      x0, x25
0x1002f4398: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f439c: mov      x0, x21
0x1002f43a0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f43a4: mov      x0, x23
0x1002f43a8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f43ac: mov      x0, x24
0x1002f43b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f43b4: add      x0, sp, #0x90
0x1002f43b8: mov      w1, #8
0x1002f43bc: bl       #0x10034e75c  ; -> IMPORT __Block_object_dispose
0x1002f43c0: ldr      x0, [sp, #0xb8]
0x1002f43c4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f43c8: mov      x0, x19
0x1002f43cc: bl       #0x10034f00c  ; -> IMPORT _objc_release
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
0x1002f43f8: adrp     x8, #0x1003d1000
0x1002f43fc: add      x8, x8, #0x7c8
0x1002f4400: ldr      x25, [x8]
0x1002f4404: mov      x0, x19
0x1002f4408: mov      x1, #0
0x1002f440c: mov      x2, x25
0x1002f4410: bl       #0x1002e20b8  ; -> _data_ark_exists
0x1002f4414: cbz      w0, #0x1002f44ec
0x1002f4418: bl       #0x100006480  ; -> _copy_suinfo_directory_path
0x1002f441c: mov      x29, x29
0x1002f4420: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4424: mov      x26, x0
0x1002f4428: adrp     x2, #0x1003f0000
0x1002f442c: add      x2, x2, #0xc8  ; STR 'psc.sui'
0x1002f4430: bl       #0x100352380  ; -> _objc_msgSend$stringByAppendingPathComponent:
0x1002f4434: mov      x29, x29
0x1002f4438: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f443c: mov      x24, x0
0x1002f4440: mov      x0, x26
0x1002f4444: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4448: cbz      x24, #0x1002f44f0
0x1002f444c: adrp     x8, #0x1003fb000
0x1002f4450: ldr      x0, [x8, #0x220]
0x1002f4454: bl       #0x1003503e0  ; -> _objc_msgSend$defaultManager
0x1002f4458: mov      x29, x29
0x1002f445c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4460: mov      x26, x0
0x1002f4464: mov      x2, x24
0x1002f4468: mov      x3, #0
0x1002f446c: bl       #0x1003506a0  ; -> _objc_msgSend$fileExistsAtPath:isDirectory:
0x1002f4470: mov      x27, x0
0x1002f4474: mov      x0, x26
0x1002f4478: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f447c: tbnz     w27, #0, #0x1002f44f0
0x1002f4480: mov      x0, x19
0x1002f4484: mov      x1, #0
0x1002f4488: mov      x2, x25
0x1002f448c: bl       #0x1000020e0  ; -> _data_ark_copy
0x1002f4490: mov      x29, x29
0x1002f4494: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4498: mov      x26, x0
0x1002f449c: adrp     x0, #0x1003b8000
0x1002f44a0: add      x0, x0, #0xb7b
0x1002f44a4: str      x26, [sp]
0x1002f44a8: adrp     x2, #0x1003f0000
0x1002f44ac: add      x2, x2, #0x148  ; STR 'suinfo from %@ is now missing.'
0x1002f44b0: mov      w1, #0
0x1002f44b4: bl       #0x1002d7aec  ; -> _maLog
0x1002f44b8: mov      x0, x26
0x1002f44bc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f44c0: adrp     x8, #0x1003d1000
0x1002f44c4: add      x8, x8, #0x7b0
0x1002f44c8: ldr      x2, [x8]
0x1002f44cc: mov      x0, x19
0x1002f44d0: mov      x1, #0
0x1002f44d4: bl       #0x1002e1d78  ; -> _data_ark_remove
0x1002f44d8: mov      x0, x19
0x1002f44dc: mov      x1, #0
0x1002f44e0: mov      x2, x25
0x1002f44e4: bl       #0x1002e1d78  ; -> _data_ark_remove
0x1002f44e8: b        #0x1002f44f0  ; -> _dealwith_activation+0x4d4
0x1002f44ec: mov      x24, #0
0x1002f44f0: adrp     x8, #0x1003d1000
0x1002f44f4: add      x8, x8, #0x6c8
0x1002f44f8: ldr      x2, [x8]
0x1002f44fc: mov      x0, x19
0x1002f4500: mov      x1, #0
0x1002f4504: bl       #0x1000020e0  ; -> _data_ark_copy
0x1002f4508: mov      x29, x29
0x1002f450c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4510: mov      x26, x0
0x1002f4514: bl       #0x10000240c  ; -> _isNSNumber
0x1002f4518: mov      x29, x29
0x1002f451c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4520: mov      x25, x0
0x1002f4524: mov      x0, x26
0x1002f4528: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f452c: mov      x0, x25
0x1002f4530: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1002f4534: cbz      w0, #0x1002f4568
0x1002f4538: adrp     x0, #0x1003b8000
0x1002f453c: add      x0, x0, #0xb7b
0x1002f4540: adrp     x2, #0x1003f0000
0x1002f4544: add      x2, x2, #0x168  ; STR 'Activation has expired, deactivating device.'
0x1002f4548: mov      w1, #0
0x1002f454c: bl       #0x1002d7aec  ; -> _maLog
0x1002f4550: mov      x0, x19
0x1002f4554: mov      w1, #1
0x1002f4558: bl       #0x1002fc178  ; -> _handle_deactivate
0x1002f455c: mov      x26, #0
0x1002f4560: mov      x27, #0
0x1002f4564: b        #0x1002f4300  ; -> _dealwith_activation+0x2e4
0x1002f4568: adrp     x8, #0x1003d1000
0x1002f456c: add      x8, x8, #0x6f8
0x1002f4570: ldr      x2, [x8]
0x1002f4574: adrp     x3, #0x1003fb000
0x1002f4578: ldr      x3, [x3, #0x190]
0x1002f457c: mov      x0, x19
0x1002f4580: mov      x1, #0
0x1002f4584: mov      w4, #1
0x1002f4588: bl       #0x1002e1788  ; -> _data_ark_set
0x1002f458c: adrp     x8, #0x1003d1000
0x1002f4590: add      x8, x8, #0x348
0x1002f4594: ldr      x3, [x8]
0x1002f4598: mov      x0, x19
0x1002f459c: mov      x1, #0
0x1002f45a0: mov      x2, x22
0x1002f45a4: mov      w4, #1
0x1002f45a8: bl       #0x1002e1788  ; -> _data_ark_set
0x1002f45ac: adrp     x8, #0x1003d1000
0x1002f45b0: add      x8, x8, #0x908
0x1002f45b4: ldr      x2, [x8]
0x1002f45b8: mov      x0, x19
0x1002f45bc: mov      x1, #0
0x1002f45c0: bl       #0x1000020e0  ; -> _data_ark_copy
0x1002f45c4: mov      x29, x29
0x1002f45c8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f45cc: mov      x27, x0
0x1002f45d0: bl       #0x100002480  ; -> _isNSString
0x1002f45d4: mov      x29, x29
0x1002f45d8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f45dc: mov      x26, x0
0x1002f45e0: mov      x0, x27
0x1002f45e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f45e8: bl       #0x1002ecb4c  ; -> _copy_bootsession_uuid
0x1002f45ec: mov      x29, x29
0x1002f45f0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f45f4: mov      x27, x0
0x1002f45f8: cbz      x0, #0x1002f4940
0x1002f45fc: mov      x0, x27
0x1002f4600: mov      x2, x26
0x1002f4604: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002f4608: tbnz     w0, #0, #0x1002f415c
0x1002f460c: add      x8, sp, #0x40
0x1002f4610: adrp     x16, #0x1003fb000
0x1002f4614: ldr      x16, [x16, #0x498]
0x1002f4618: mov      x17, x8
0x1002f461c: movk     x17, #0x6ae1, lsl #48
0x1002f4620: pacda    x16, x17
0x1002f4624: str      x16, [sp, #0x40]
0x1002f4628: adrp     x9, #0x100353000
0x1002f462c: ldr      d8, [x9, #0x8a0]
0x1002f4630: str      d8, [sp, #0x48]
0x1002f4634: add      x8, x8, #0x10
0x1002f4638: adrp     x9, #0x1003d0000
0x1002f463c: add      x9, x9, #0x790
0x1002f4640: adrp     x16, #0x1002fc000
0x1002f4644: add      x16, x16, #0xa04
0x1002f4648: pacia    x16, x8
0x1002f464c: stp      x16, x9, [sp, #0x50]
0x1002f4650: add      x8, sp, #0x90
0x1002f4654: str      x8, [sp, #0x70]
0x1002f4658: mov      x0, x19
0x1002f465c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f4660: mov      x28, x0
0x1002f4664: str      x0, [sp, #0x60]
0x1002f4668: mov      x0, x27
0x1002f466c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f4670: mov      x27, x0
0x1002f4674: str      x0, [sp, #0x68]
0x1002f4678: mov      x0, x28
0x1002f467c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f4680: mov      x28, x0
0x1002f4684: mov      x0, x23
0x1002f4688: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f468c: mov      x23, x0
0x1002f4690: add      x0, sp, #0x40
0x1002f4694: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f4698: str      x0, [sp, #0x18]
0x1002f469c: mov      x0, #0
0x1002f46a0: mov      w1, #0x9400
0x1002f46a4: movk     w1, #0x7735, lsl #16
0x1002f46a8: bl       #0x10034ed5c  ; -> IMPORT _dispatch_time
0x1002f46ac: str      x0, [sp, #0x20]
0x1002f46b0: mov      x0, #0
0x1002f46b4: mov      x1, #0
0x1002f46b8: bl       #0x10034eccc  ; -> IMPORT _dispatch_get_global_queue
0x1002f46bc: mov      x29, x29
0x1002f46c0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f46c4: str      x0, [sp, #0x28]
0x1002f46c8: sub      x8, x29, #0x90
0x1002f46cc: stp      xzr, x8, [x29, #-0x90]
0x1002f46d0: adrp     x8, #0x100353000
0x1002f46d4: ldr      d0, [x8, #0xf40]
0x1002f46d8: stur     d0, [x29, #-0x80]
0x1002f46dc: stur     xzr, [x29, #-0x78]
0x1002f46e0: mov      x0, x28
0x1002f46e4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f46e8: str      xzr, [sp, #0xc0]
0x1002f46ec: add      x1, sp, #0xc0
0x1002f46f0: str      x0, [sp, #0x38]
0x1002f46f4: bl       #0x1002db660  ; -> _copyUCRT
0x1002f46f8: mov      x28, x0
0x1002f46fc: ldr      x0, [sp, #0xc0]
0x1002f4700: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f4704: mov      x9, x0
0x1002f4708: str      x0, [sp, #0x30]
0x1002f470c: cbz      x28, #0x1002f4774
0x1002f4710: stur     x9, [x29, #-0x70]
0x1002f4714: sub      x2, x29, #0x70
0x1002f4718: str      x28, [sp, #0x10]
0x1002f471c: mov      w0, #2
0x1002f4720: mov      w1, #2
0x1002f4724: bl       #0x100339298  ; -> _libaks_system_key_get_public
0x1002f4728: mov      x29, x29
0x1002f472c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4730: mov      x28, x0
0x1002f4734: ldur     x0, [x29, #-0x70]
0x1002f4738: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f473c: str      x0, [sp, #8]
0x1002f4740: ldr      x0, [sp, #0x30]
0x1002f4744: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4748: cbz      x28, #0x1002f47c8
0x1002f474c: ldr      x0, [sp, #0x10]
0x1002f4750: bl       #0x10034e2ac  ; -> IMPORT _CFRetain
0x1002f4754: stur     x0, [x29, #-0x78]
0x1002f4758: mov      x0, x28
0x1002f475c: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002f4760: ldr      x0, [sp, #0x10]
0x1002f4764: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002f4768: str      xzr, [sp, #0x30]
0x1002f476c: ldr      x0, [sp, #8]
0x1002f4770: b        #0x1002f4820  ; -> _dealwith_activation+0x804
0x1002f4774: adrp     x8, #0x1003d1000
0x1002f4778: add      x8, x8, #0x120
0x1002f477c: ldr      x2, [x8]
0x1002f4780: adrp     x0, #0x1003b9000
0x1002f4784: add      x0, x0, #0xfec
0x1002f4788: adrp     x5, #0x1003ec000
0x1002f478c: add      x5, x5, #0xdc8  ; STR 'Failed to copy UCRT.'
0x1002f4790: mov      w1, #0x844
0x1002f4794: mov      x3, #-1
0x1002f4798: mov      x4, x9
0x1002f479c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002f47a0: mov      x29, x29
0x1002f47a4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f47a8: mov      x28, x0
0x1002f47ac: ldr      x0, [sp, #0x30]
0x1002f47b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f47b4: b        #0x1002f4810  ; -> _dealwith_activation+0x7f4
0x1002f47b8: add      x0, x26, #8
0x1002f47bc: mov      x1, x24
0x1002f47c0: bl       #0x10034acd4  ; -> _dealwith_activation.cold.2
0x1002f47c4: b        #0x1002f4214  ; -> _dealwith_activation+0x1f8
0x1002f47c8: adrp     x8, #0x1003d1000
0x1002f47cc: add      x8, x8, #0x120
0x1002f47d0: ldr      x2, [x8]
0x1002f47d4: adrp     x0, #0x1003b9000
0x1002f47d8: add      x0, x0, #0xfec
0x1002f47dc: adrp     x5, #0x1003f1000
0x1002f47e0: add      x5, x5, #0x48  ; STR 'Failed to copy UIK public key data.'
0x1002f47e4: mov      w1, #0x84a
0x1002f47e8: mov      x3, #-1
0x1002f47ec: ldr      x4, [sp, #8]
0x1002f47f0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002f47f4: mov      x29, x29
0x1002f47f8: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f47fc: mov      x28, x0
0x1002f4800: ldr      x0, [sp, #8]
0x1002f4804: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4808: ldr      x0, [sp, #0x10]
0x1002f480c: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002f4810: mov      x0, x28
0x1002f4814: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002f4818: mov      x28, #0
0x1002f481c: str      x0, [sp, #0x30]
0x1002f4820: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4824: mov      x0, x28
0x1002f4828: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f482c: ldr      x0, [sp, #0x38]
0x1002f4830: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4834: mov      x0, x28
0x1002f4838: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f483c: mov      x28, x0
0x1002f4840: ldr      x0, [sp, #0x30]
0x1002f4844: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f4848: add      x8, sp, #0xc0
0x1002f484c: adrp     x16, #0x1003fb000
0x1002f4850: ldr      x16, [x16, #0x498]
0x1002f4854: mov      x17, x8
0x1002f4858: movk     x17, #0x6ae1, lsl #48
0x1002f485c: pacda    x16, x17
0x1002f4860: str      x16, [sp, #0xc0]
0x1002f4864: str      d8, [sp, #0xc8]
0x1002f4868: add      x8, x8, #0x10
0x1002f486c: adrp     x16, #0x10030a000
0x1002f4870: add      x16, x16, #0xef4
0x1002f4874: pacia    x16, x8
0x1002f4878: adrp     x8, #0x1003d0000
0x1002f487c: add      x8, x8, #0xb90
0x1002f4880: stp      x16, x8, [sp, #0xd0]
0x1002f4884: ldr      x8, [sp, #0x38]
0x1002f4888: stp      x8, x23, [sp, #0xe0]
0x1002f488c: sub      x8, x29, #0x90
0x1002f4890: mov      x9, x28
0x1002f4894: stp      x28, x0, [sp, #0xf0]
0x1002f4898: mov      x28, x0
0x1002f489c: str      x8, [sp, #0x108]
0x1002f48a0: ldr      x8, [sp, #0x18]
0x1002f48a4: str      x8, [sp, #0x100]
0x1002f48a8: mov      x0, x9
0x1002f48ac: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f48b0: str      x0, [sp, #0x30]
0x1002f48b4: mov      x0, x28
0x1002f48b8: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002f48bc: str      x0, [sp, #0x18]
0x1002f48c0: add      x2, sp, #0xc0
0x1002f48c4: ldp      x0, x28, [sp, #0x20]
0x1002f48c8: mov      x1, x28
0x1002f48cc: bl       #0x10034ec5c  ; -> IMPORT _dispatch_after
0x1002f48d0: ldr      x0, [sp, #0x100]
0x1002f48d4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f48d8: ldr      x0, [sp, #0xf8]
0x1002f48dc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f48e0: ldr      x0, [sp, #0xf0]
0x1002f48e4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f48e8: ldr      x0, [sp, #0x30]
0x1002f48ec: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f48f0: ldr      x0, [sp, #0x18]
0x1002f48f4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f48f8: sub      x0, x29, #0x90
0x1002f48fc: mov      w1, #8
0x1002f4900: bl       #0x10034e75c  ; -> IMPORT __Block_object_dispose
0x1002f4904: mov      x0, x28
0x1002f4908: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f490c: mov      x0, x23
0x1002f4910: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4914: ldr      x0, [sp, #0x38]
0x1002f4918: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f491c: ldr      x0, [sp, #0x68]
0x1002f4920: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4924: ldr      x0, [sp, #0x60]
0x1002f4928: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f492c: b        #0x1002f415c  ; -> _dealwith_activation+0x140
0x1002f4930: add      x0, x26, #8
0x1002f4934: mov      x1, x24
0x1002f4938: bl       #0x10034ac98  ; -> _dealwith_activation.cold.1
0x1002f493c: b        #0x1002f42a8  ; -> _dealwith_activation+0x28c
0x1002f4940: adrp     x8, #0x1003d1000
0x1002f4944: add      x8, x8, #0x120
0x1002f4948: ldr      x2, [x8]
0x1002f494c: adrp     x0, #0x1003b8000
0x1002f4950: add      x0, x0, #0xb7b
0x1002f4954: adrp     x5, #0x1003f0000
0x1002f4958: add      x5, x5, #0x188  ; STR 'Failed to retrieve boot session UUID.'
0x1002f495c: mov      w1, #0xf10
0x1002f4960: mov      x3, #-1
0x1002f4964: mov      x4, #0
0x1002f4968: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002f496c: mov      x29, x29
0x1002f4970: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f4974: ldr      x9, [sp, #0x98]
0x1002f4978: ldr      x8, [x9, #0x28]
0x1002f497c: str      x0, [x9, #0x28]
0x1002f4980: mov      x0, x8
0x1002f4984: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f4988: ldr      x8, [sp, #0x98]
0x1002f498c: ldr      x0, [x8, #0x28]
0x1002f4990: bl       #0x100350440  ; -> _objc_msgSend$description
0x1002f4994: mov      x29, x29
0x1002f4998: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002f499c: mov      x19, x0
0x1002f49a0: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002f49a4: bl       #0x10034f5c0  ; -> _objc_msgSend$UTF8String
0x1002f49a8: bl       #0x10034e82c  ; -> IMPORT __os_crash
0x1002f49ac: mov      x0, x19
0x1002f49b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002f49b4: brk      #1
0x1002f49b8: b        #0x1002f49d4  ; -> _dealwith_activation+0x9b8
0x1002f49bc: mov      x19, x0
0x1002f49c0: sub      x0, x29, #0x90
0x1002f49c4: mov      w1, #8
0x1002f49c8: bl       #0x10034e75c  ; -> IMPORT __Block_object_dispose
0x1002f49cc: b        #0x1002f49d8  ; -> _dealwith_activation+0x9bc
0x1002f49d0: b        #0x1002f49d4  ; -> _dealwith_activation+0x9b8
0x1002f49d4: mov      x19, x0
0x1002f49d8: add      x0, sp, #0x90
0x1002f49dc: mov      w1, #8
0x1002f49e0: bl       #0x10034e75c  ; -> IMPORT __Block_object_dispose
0x1002f49e4: mov      x0, x19
0x1002f49e8: bl       #0x10034e7cc  ; -> IMPORT __Unwind_Resume
