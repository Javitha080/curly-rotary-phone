0x1002ed148: pacibsp  
0x1002ed14c: sub      sp, sp, #0x60
0x1002ed150: stp      x20, x19, [sp, #0x40]
0x1002ed154: stp      x29, x30, [sp, #0x50]
0x1002ed158: add      x29, sp, #0x50
0x1002ed15c: mov      x20, x0
0x1002ed160: mov      x0, x1
0x1002ed164: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke+0x1c
0x1002ed168: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke+0x20
0x1002ed16c: mov      x19, x0
0x1002ed170: bl       #0x10034f43c  ; __merge_dict_cb.cold.1+0x127c  ; ___bridge_init_server_block_invoke+0x28
0x1002ed174: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ed178: ldr      x8, [x8, #0x420]  ; -> __mh_execute_header+0x1eb
0x1002ed17c: cmp      x0, x8
0x1002ed180: b.eq     #0x1002ed1bc
0x1002ed184: mov      x0, x19
0x1002ed188: bl       #0x10034f38c  ; __merge_dict_cb.cold.1+0x11cc  ; ___bridge_init_server_block_invoke+0x40
0x1002ed18c: mov      x20, x0
0x1002ed190: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed194: add      x0, x0, #0x413  ; c@"bridge_init_server_block_invoke"
0x1002ed198: str      x20, [sp]
0x1002ed19c: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ed1a0: add      x2, x2, #0xfc8  ; cf@"Unexpected event: %s"
0x1002ed1a4: mov      w1, #0
0x1002ed1a8: bl       #0x1002d7aec  ; _maLog+0x0  ; ___bridge_init_server_block_invoke+0x60
0x1002ed1ac: cbz      x20, #0x1002ed248
0x1002ed1b0: mov      x0, x20
0x1002ed1b4: bl       #0x10034edac  ; __merge_dict_cb.cold.1+0xbec  ; ___bridge_init_server_block_invoke+0x6c
0x1002ed1b8: b        #0x1002ed248
0x1002ed1bc: ldr      x1, [x20, #0x20]
0x1002ed1c0: mov      x0, x19
0x1002ed1c4: bl       #0x10034f4ac  ; __merge_dict_cb.cold.1+0x12ec  ; ___bridge_init_server_block_invoke+0x7c
0x1002ed1c8: add      x8, sp, #0x10
0x1002ed1cc: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002ed1d0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002ed1d4: mov      x17, x8
0x1002ed1d8: movk     x17, #0x6ae1, lsl #48
0x1002ed1dc: pacda    x16, x17
0x1002ed1e0: str      x16, [sp, #0x10]
0x1002ed1e4: adrp     x9, #0x100353000  ; page 0x100353000
0x1002ed1e8: ldr      d0, [x9, #0x8a0]
0x1002ed1ec: str      d0, [sp, #0x18]
0x1002ed1f0: add      x8, x8, #0x10
0x1002ed1f4: adrp     x16, #0x1002ed000  ; page 0x1002ed000
0x1002ed1f8: add      x16, x16, #0x268  ; ___bridge_init_server_block_invoke_2+0x0
0x1002ed1fc: pacia    x16, x8
0x1002ed200: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002ed204: add      x8, x8, #0x3f8  ; ___block_descriptor_48_e8_32s40s_e33_v16?0"NSObject<OS_xpc_object>"8l+0x0
0x1002ed208: stp      x16, x8, [sp, #0x20]
0x1002ed20c: ldr      x0, [x20, #0x28]
0x1002ed210: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke+0xc8
0x1002ed214: str      x0, [sp, #0x30]
0x1002ed218: mov      x0, x19
0x1002ed21c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke+0xd4
0x1002ed220: mov      x20, x0
0x1002ed224: str      x0, [sp, #0x38]
0x1002ed228: add      x1, sp, #0x10
0x1002ed22c: bl       #0x10034f49c  ; __merge_dict_cb.cold.1+0x12dc  ; ___bridge_init_server_block_invoke+0xe4
0x1002ed230: mov      x0, x20
0x1002ed234: bl       #0x10034f44c  ; __merge_dict_cb.cold.1+0x128c  ; ___bridge_init_server_block_invoke+0xec
0x1002ed238: ldr      x0, [sp, #0x38]
0x1002ed23c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke+0xf4
0x1002ed240: ldr      x0, [sp, #0x30]
0x1002ed244: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke+0xfc
0x1002ed248: mov      x0, x19
0x1002ed24c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke+0x104
0x1002ed250: mov      x0, x19
0x1002ed254: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke+0x10c
0x1002ed258: ldp      x29, x30, [sp, #0x50]
0x1002ed25c: ldp      x20, x19, [sp, #0x40]
0x1002ed260: add      sp, sp, #0x60
0x1002ed264: retab    
0x1002ed268: pacibsp  
0x1002ed26c: sub      sp, sp, #0xb0
0x1002ed270: stp      x28, x27, [sp, #0x50]
0x1002ed274: stp      x26, x25, [sp, #0x60]
0x1002ed278: stp      x24, x23, [sp, #0x70]
0x1002ed27c: stp      x22, x21, [sp, #0x80]
0x1002ed280: stp      x20, x19, [sp, #0x90]
0x1002ed284: stp      x29, x30, [sp, #0xa0]
0x1002ed288: add      x29, sp, #0xa0
0x1002ed28c: mov      x24, x0
0x1002ed290: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ed294: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002ed298: ldr      x8, [x8]
0x1002ed29c: str      x8, [sp, #0x48]
0x1002ed2a0: mov      x0, x1
0x1002ed2a4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0x3c
0x1002ed2a8: mov      x19, x0
0x1002ed2ac: bl       #0x10034f43c  ; __merge_dict_cb.cold.1+0x127c  ; ___bridge_init_server_block_invoke_2+0x44
0x1002ed2b0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ed2b4: ldr      x8, [x8, #0x4d8]  ; -> c@"_TEXT"
0x1002ed2b8: cmp      x0, x8
0x1002ed2bc: b.eq     #0x1002ed3b0
0x1002ed2c0: mov      x0, x19
0x1002ed2c4: bl       #0x10034f43c  ; __merge_dict_cb.cold.1+0x127c  ; ___bridge_init_server_block_invoke_2+0x5c
0x1002ed2c8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ed2cc: ldr      x8, [x8, #0x4d0]  ; -> __mh_execute_header+0x3
0x1002ed2d0: cmp      x0, x8
0x1002ed2d4: b.eq     #0x1002ed4dc
0x1002ed2d8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed2dc: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002ed2e0: ldr      x0, [x8]  ; -> cf@"Error"
0x1002ed2e4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0x7c
0x1002ed2e8: mov      x26, x0
0x1002ed2ec: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed2f0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ed2f4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ed2f8: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed2fc: add      x0, x0, #0x448  ; c@"bridge_init_server_block_invoke_2"
0x1002ed300: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002ed304: add      x5, x5, #0xfe8  ; cf@"Invalid XPC message."
0x1002ed308: mov      w1, #0x7e
0x1002ed30c: mov      x3, #-2
0x1002ed310: mov      x4, #0
0x1002ed314: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___bridge_init_server_block_invoke_2+0xac
0x1002ed318: mov      x29, x29
0x1002ed31c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0xb4
0x1002ed320: mov      x20, x0
0x1002ed324: str      xzr, [sp, #0x30]
0x1002ed328: mov      x23, #0
0x1002ed32c: stp      xzr, xzr, [sp, #0x10]
0x1002ed330: str      xzr, [sp, #0x20]
0x1002ed334: ldr      x0, [x24, #0x28]
0x1002ed338: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0xd0
0x1002ed33c: mov      x28, x0