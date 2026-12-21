# range_1002f41a0_1002f4260  0x1002f41a0..0x1002f4260  (0xc0 bytes, 48 insns)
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
