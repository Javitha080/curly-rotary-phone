# range_1002f4260_1002f4560  0x1002f4260..0x1002f4560  (0x300 bytes, 192 insns)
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
