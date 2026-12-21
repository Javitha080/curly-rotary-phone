# range_1002f4560_1002f4900  0x1002f4560..0x1002f4900  (0x3a0 bytes, 232 insns)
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
