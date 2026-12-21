# range_1002f401c_1002f4260  0x1002f401c..0x1002f4260  (0x244 bytes, 145 insns)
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
