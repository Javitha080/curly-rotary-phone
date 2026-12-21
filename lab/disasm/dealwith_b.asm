0x1002f4500: mov      x1, #0
0x1002f4504: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _dealwith_activation+0x4e8
0x1002f4508: mov      x29, x29
0x1002f450c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x4f0
0x1002f4510: mov      x26, x0
0x1002f4514: bl       #0x10000240c  ; _isNSNumber+0x0  ; _dealwith_activation+0x4f8
0x1002f4518: mov      x29, x29
0x1002f451c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x500
0x1002f4520: mov      x25, x0
0x1002f4524: mov      x0, x26
0x1002f4528: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x50c
0x1002f452c: mov      x0, x25
0x1002f4530: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _dealwith_activation+0x514
0x1002f4534: cbz      w0, #0x1002f4568
0x1002f4538: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f453c: add      x0, x0, #0xb7b  ; c@"dealwith_activation"
0x1002f4540: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f4544: add      x2, x2, #0x168  ; cf@"Activation has expired, deactivating device."
0x1002f4548: mov      w1, #0
0x1002f454c: bl       #0x1002d7aec  ; _maLog+0x0  ; _dealwith_activation+0x530
0x1002f4550: mov      x0, x19
0x1002f4554: mov      w1, #1
0x1002f4558: bl       #0x1002fc178  ; _handle_deactivate+0x0  ; _dealwith_activation+0x53c
0x1002f455c: mov      x26, #0
0x1002f4560: mov      x27, #0
0x1002f4564: b        #0x1002f4300
0x1002f4568: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f456c: add      x8, x8, #0x6f8  ; c@"hF?"
0x1002f4570: ldr      x2, [x8]  ; -> cf@"BrickState"
0x1002f4574: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x1002f4578: ldr      x3, [x3, #0x190]  ; -> __mh_execute_header+0x199
0x1002f457c: mov      x0, x19
0x1002f4580: mov      x1, #0
0x1002f4584: mov      w4, #1
0x1002f4588: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _dealwith_activation+0x56c
0x1002f458c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f4590: add      x8, x8, #0x348  ; c@"h8?"
0x1002f4594: ldr      x3, [x8]  ; -> cf@"Activated"
0x1002f4598: mov      x0, x19
0x1002f459c: mov      x1, #0
0x1002f45a0: mov      x2, x22
0x1002f45a4: mov      w4, #1
0x1002f45a8: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _dealwith_activation+0x58c
0x1002f45ac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f45b0: add      x8, x8, #0x908  ; _kMAEnhancedActivationValidationBootSessionUUID+0x0
0x1002f45b4: ldr      x2, [x8]  ; -> cf@"EnhancedActivationValidationBootSessionUUID"
0x1002f45b8: mov      x0, x19
0x1002f45bc: mov      x1, #0
0x1002f45c0: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _dealwith_activation+0x5a4
0x1002f45c4: mov      x29, x29
0x1002f45c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x5ac
0x1002f45cc: mov      x27, x0
0x1002f45d0: bl       #0x100002480  ; _isNSString+0x0  ; _dealwith_activation+0x5b4
0x1002f45d4: mov      x29, x29
0x1002f45d8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x5bc
0x1002f45dc: mov      x26, x0
0x1002f45e0: mov      x0, x27
0x1002f45e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x5c8
0x1002f45e8: bl       #0x1002ecb4c  ; _copy_bootsession_uuid+0x0  ; _dealwith_activation+0x5cc
0x1002f45ec: mov      x29, x29
0x1002f45f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x5d4
0x1002f45f4: mov      x27, x0
0x1002f45f8: cbz      x0, #0x1002f4940
0x1002f45fc: mov      x0, x27
0x1002f4600: mov      x2, x26
0x1002f4604: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _dealwith_activation+0x5e8
0x1002f4608: tbnz     w0, #0, #0x1002f415c
0x1002f460c: add      x8, sp, #0x40
0x1002f4610: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f4614: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f4618: mov      x17, x8
0x1002f461c: movk     x17, #0x6ae1, lsl #48
0x1002f4620: pacda    x16, x17
0x1002f4624: str      x16, [sp, #0x40]
0x1002f4628: adrp     x9, #0x100353000  ; page 0x100353000
0x1002f462c: ldr      d8, [x9, #0x8a0]
0x1002f4630: str      d8, [sp, #0x48]
0x1002f4634: add      x8, x8, #0x10
0x1002f4638: adrp     x9, #0x1003d0000  ; page 0x1003d0000
0x1002f463c: add      x9, x9, #0x790  ; ___block_descriptor_56_e8_32s40s48r_e29_v24?0"NSError"8"NSError"16l+0x0
0x1002f4640: adrp     x16, #0x1002fc000  ; page 0x1002fc000
0x1002f4644: add      x16, x16, #0xa04  ; ___dealwith_activation_block_invoke+0x0
0x1002f4648: pacia    x16, x8
0x1002f464c: stp      x16, x9, [sp, #0x50]
0x1002f4650: add      x8, sp, #0x90
0x1002f4654: str      x8, [sp, #0x70]
0x1002f4658: mov      x0, x19
0x1002f465c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x640
0x1002f4660: mov      x28, x0
0x1002f4664: str      x0, [sp, #0x60]
0x1002f4668: mov      x0, x27
0x1002f466c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x650
0x1002f4670: mov      x27, x0
0x1002f4674: str      x0, [sp, #0x68]
0x1002f4678: mov      x0, x28
0x1002f467c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x660
0x1002f4680: mov      x28, x0
0x1002f4684: mov      x0, x23
0x1002f4688: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x66c
0x1002f468c: mov      x23, x0
0x1002f4690: add      x0, sp, #0x40
0x1002f4694: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x678
0x1002f4698: str      x0, [sp, #0x18]
0x1002f469c: mov      x0, #0
0x1002f46a0: mov      w1, #0x9400
0x1002f46a4: movk     w1, #0x7735, lsl #16
0x1002f46a8: bl       #0x10034ed5c  ; __merge_dict_cb.cold.1+0xb9c  ; _dealwith_activation+0x68c
0x1002f46ac: str      x0, [sp, #0x20]
0x1002f46b0: mov      x0, #0
0x1002f46b4: mov      x1, #0
0x1002f46b8: bl       #0x10034eccc  ; __merge_dict_cb.cold.1+0xb0c  ; _dealwith_activation+0x69c
0x1002f46bc: mov      x29, x29
0x1002f46c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x6a4
0x1002f46c4: str      x0, [sp, #0x28]
0x1002f46c8: sub      x8, x29, #0x90
0x1002f46cc: stp      xzr, x8, [x29, #-0x90]
0x1002f46d0: adrp     x8, #0x100353000  ; page 0x100353000
0x1002f46d4: ldr      d0, [x8, #0xf40]
0x1002f46d8: stur     d0, [x29, #-0x80]
0x1002f46dc: stur     xzr, [x29, #-0x78]
0x1002f46e0: mov      x0, x28
0x1002f46e4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x6c8
0x1002f46e8: str      xzr, [sp, #0xc0]
0x1002f46ec: add      x1, sp, #0xc0
0x1002f46f0: str      x0, [sp, #0x38]
0x1002f46f4: bl       #0x1002db660  ; _copyUCRT+0x0  ; _dealwith_activation+0x6d8
0x1002f46f8: mov      x28, x0
0x1002f46fc: ldr      x0, [sp, #0xc0]
0x1002f4700: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x6e4
0x1002f4704: mov      x9, x0
0x1002f4708: str      x0, [sp, #0x30]
0x1002f470c: cbz      x28, #0x1002f4774
0x1002f4710: stur     x9, [x29, #-0x70]
0x1002f4714: sub      x2, x29, #0x70
0x1002f4718: str      x28, [sp, #0x10]
0x1002f471c: mov      w0, #2
0x1002f4720: mov      w1, #2
0x1002f4724: bl       #0x100339298  ; _libaks_system_key_get_public+0x0  ; _dealwith_activation+0x708
0x1002f4728: mov      x29, x29
0x1002f472c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x710
0x1002f4730: mov      x28, x0
0x1002f4734: ldur     x0, [x29, #-0x70]
0x1002f4738: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x71c
0x1002f473c: str      x0, [sp, #8]
0x1002f4740: ldr      x0, [sp, #0x30]
0x1002f4744: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x728
0x1002f4748: cbz      x28, #0x1002f47c8
0x1002f474c: ldr      x0, [sp, #0x10]
0x1002f4750: bl       #0x10034e2ac  ; __merge_dict_cb.cold.1+0xec  ; _dealwith_activation+0x734
0x1002f4754: stur     x0, [x29, #-0x78]
0x1002f4758: mov      x0, x28
0x1002f475c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _dealwith_activation+0x740
0x1002f4760: ldr      x0, [sp, #0x10]
0x1002f4764: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _dealwith_activation+0x748
0x1002f4768: str      xzr, [sp, #0x30]
0x1002f476c: ldr      x0, [sp, #8]
0x1002f4770: b        #0x1002f4820
0x1002f4774: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f4778: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f477c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f4780: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f4784: add      x0, x0, #0xfec  ; c@"copyUCRTAndUIKPubKeyData"
0x1002f4788: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002f478c: add      x5, x5, #0xdc8  ; cf@"Failed to copy UCRT."
0x1002f4790: mov      w1, #0x844
0x1002f4794: mov      x3, #-1
0x1002f4798: mov      x4, x9
0x1002f479c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _dealwith_activation+0x780
0x1002f47a0: mov      x29, x29
0x1002f47a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x788
0x1002f47a8: mov      x28, x0
0x1002f47ac: ldr      x0, [sp, #0x30]
0x1002f47b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x794
0x1002f47b4: b        #0x1002f4810
0x1002f47b8: add      x0, x26, #8
0x1002f47bc: mov      x1, x24
0x1002f47c0: bl       #0x10034acd4  ; _dealwith_activation.cold.2+0x0  ; _dealwith_activation+0x7a4
0x1002f47c4: b        #0x1002f4214
0x1002f47c8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f47cc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f47d0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f47d4: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002f47d8: add      x0, x0, #0xfec  ; c@"copyUCRTAndUIKPubKeyData"
0x1002f47dc: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x1002f47e0: add      x5, x5, #0x48  ; cf@"Failed to copy UIK public key data."
0x1002f47e4: mov      w1, #0x84a
0x1002f47e8: mov      x3, #-1
0x1002f47ec: ldr      x4, [sp, #8]
0x1002f47f0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _dealwith_activation+0x7d4
0x1002f47f4: mov      x29, x29
0x1002f47f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x7dc
0x1002f47fc: mov      x28, x0
0x1002f4800: ldr      x0, [sp, #8]
0x1002f4804: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x7e8
0x1002f4808: ldr      x0, [sp, #0x10]
0x1002f480c: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _dealwith_activation+0x7f0
0x1002f4810: mov      x0, x28
0x1002f4814: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _dealwith_activation+0x7f8
0x1002f4818: mov      x28, #0
0x1002f481c: str      x0, [sp, #0x30]
0x1002f4820: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x804
0x1002f4824: mov      x0, x28
0x1002f4828: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x80c
0x1002f482c: ldr      x0, [sp, #0x38]
0x1002f4830: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x814
0x1002f4834: mov      x0, x28
0x1002f4838: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x81c
0x1002f483c: mov      x28, x0
0x1002f4840: ldr      x0, [sp, #0x30]
0x1002f4844: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x828
0x1002f4848: add      x8, sp, #0xc0
0x1002f484c: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002f4850: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002f4854: mov      x17, x8
0x1002f4858: movk     x17, #0x6ae1, lsl #48
0x1002f485c: pacda    x16, x17
0x1002f4860: str      x16, [sp, #0xc0]
0x1002f4864: str      d8, [sp, #0xc8]
0x1002f4868: add      x8, x8, #0x10
0x1002f486c: adrp     x16, #0x10030a000  ; page 0x10030a000
0x1002f4870: add      x16, x16, #0xef4  ; ___activationRecordAndUCRTIsValidWithCompletion_block_invoke+0x0
0x1002f4874: pacia    x16, x8
0x1002f4878: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002f487c: add      x8, x8, #0xb90  ; ___block_descriptor_80_e8_32s40s48s56s64bs72r_e5_v8?0l+0x0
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
0x1002f48ac: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x890
0x1002f48b0: str      x0, [sp, #0x30]
0x1002f48b4: mov      x0, x28
0x1002f48b8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dealwith_activation+0x89c
0x1002f48bc: str      x0, [sp, #0x18]
0x1002f48c0: add      x2, sp, #0xc0
0x1002f48c4: ldp      x0, x28, [sp, #0x20]
0x1002f48c8: mov      x1, x28
0x1002f48cc: bl       #0x10034ec5c  ; __merge_dict_cb.cold.1+0xa9c  ; _dealwith_activation+0x8b0
0x1002f48d0: ldr      x0, [sp, #0x100]
0x1002f48d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x8b8
0x1002f48d8: ldr      x0, [sp, #0xf8]
0x1002f48dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x8c0
0x1002f48e0: ldr      x0, [sp, #0xf0]
0x1002f48e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x8c8
0x1002f48e8: ldr      x0, [sp, #0x30]
0x1002f48ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x8d0
0x1002f48f0: ldr      x0, [sp, #0x18]
0x1002f48f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x8d8
0x1002f48f8: sub      x0, x29, #0x90
0x1002f48fc: mov      w1, #8
0x1002f4900: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _dealwith_activation+0x8e4
0x1002f4904: mov      x0, x28
0x1002f4908: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x8ec
0x1002f490c: mov      x0, x23
0x1002f4910: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x8f4
0x1002f4914: ldr      x0, [sp, #0x38]
0x1002f4918: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x8fc
0x1002f491c: ldr      x0, [sp, #0x68]
0x1002f4920: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x904
0x1002f4924: ldr      x0, [sp, #0x60]
0x1002f4928: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x90c
0x1002f492c: b        #0x1002f415c
0x1002f4930: add      x0, x26, #8
0x1002f4934: mov      x1, x24
0x1002f4938: bl       #0x10034ac98  ; _dealwith_activation.cold.1+0x0  ; _dealwith_activation+0x91c
0x1002f493c: b        #0x1002f42a8
0x1002f4940: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f4944: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002f4948: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002f494c: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f4950: add      x0, x0, #0xb7b  ; c@"dealwith_activation"
0x1002f4954: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002f4958: add      x5, x5, #0x188  ; cf@"Failed to retrieve boot session UUID."
0x1002f495c: mov      w1, #0xf10
0x1002f4960: mov      x3, #-1
0x1002f4964: mov      x4, #0
0x1002f4968: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _dealwith_activation+0x94c
0x1002f496c: mov      x29, x29
0x1002f4970: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x954
0x1002f4974: ldr      x9, [sp, #0x98]
0x1002f4978: ldr      x8, [x9, #0x28]
0x1002f497c: str      x0, [x9, #0x28]
0x1002f4980: mov      x0, x8
0x1002f4984: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x968
0x1002f4988: ldr      x8, [sp, #0x98]
0x1002f498c: ldr      x0, [x8, #0x28]  ; -> cf@"com.apple.lockdown.identity.activation"
0x1002f4990: bl       #0x100350440  ; objc_msgSend$description  ; _dealwith_activation+0x974
0x1002f4994: mov      x29, x29
0x1002f4998: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x97c
0x1002f499c: mov      x19, x0
0x1002f49a0: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _dealwith_activation+0x984
0x1002f49a4: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _dealwith_activation+0x988
0x1002f49a8: bl       #0x10034e82c  ; __merge_dict_cb.cold.1+0x66c  ; _dealwith_activation+0x98c
0x1002f49ac: mov      x0, x19
0x1002f49b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x994
0x1002f49b4: brk      #1
0x1002f49b8: b        #0x1002f49d4
0x1002f49bc: mov      x19, x0
0x1002f49c0: sub      x0, x29, #0x90
0x1002f49c4: mov      w1, #8
0x1002f49c8: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _dealwith_activation+0x9ac
0x1002f49cc: b        #0x1002f49d8
0x1002f49d0: b        #0x1002f49d4
0x1002f49d4: mov      x19, x0
0x1002f49d8: add      x0, sp, #0x90
0x1002f49dc: mov      w1, #8
0x1002f49e0: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _dealwith_activation+0x9c4
0x1002f49e4: mov      x0, x19
0x1002f49e8: bl       #0x10034e7cc  ; __merge_dict_cb.cold.1+0x60c  ; _dealwith_activation+0x9cc