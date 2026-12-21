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