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