0x1002ecff0: ldp      x29, x30, [sp, #0x10]
0x1002ecff4: ldp      x20, x19, [sp], #0x20
0x1002ecff8: retab    
0x1002ecffc: pacibsp  
0x1002ed000: sub      sp, sp, #0x70
0x1002ed004: stp      x24, x23, [sp, #0x30]
0x1002ed008: stp      x22, x21, [sp, #0x40]
0x1002ed00c: stp      x20, x19, [sp, #0x50]
0x1002ed010: stp      x29, x30, [sp, #0x60]
0x1002ed014: add      x29, sp, #0x60
0x1002ed018: mov      x20, x1
0x1002ed01c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _bridge_init_server+0x20
0x1002ed020: mov      x19, x0
0x1002ed024: mov      x0, x20
0x1002ed028: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _bridge_init_server+0x2c
0x1002ed02c: mov      x20, x0
0x1002ed030: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed034: add      x0, x0, #0x3bb  ; c@"com.apple.mobileactivationd.bridge"
0x1002ed038: mov      x1, #0
0x1002ed03c: bl       #0x10034ecfc  ; __merge_dict_cb.cold.1+0xb3c  ; _bridge_init_server+0x40
0x1002ed040: mov      x21, x0
0x1002ed044: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed048: add      x8, x8, #0xcb0  ; _kMABridgeConnectionID+0x0
0x1002ed04c: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.bridge"
0x1002ed050: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _bridge_init_server+0x54
0x1002ed054: mov      x1, x21
0x1002ed058: mov      x2, #0
0x1002ed05c: bl       #0x10034f45c  ; __merge_dict_cb.cold.1+0x129c  ; _bridge_init_server+0x60
0x1002ed060: mov      x22, x0
0x1002ed064: cbz      x0, #0x1002ed0ec
0x1002ed068: mov      x8, sp
0x1002ed06c: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002ed070: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002ed074: mov      x17, x8
0x1002ed078: movk     x17, #0x6ae1, lsl #48
0x1002ed07c: pacda    x16, x17
0x1002ed080: str      x16, [sp]
0x1002ed084: adrp     x9, #0x100353000  ; page 0x100353000
0x1002ed088: ldr      d0, [x9, #0x8a0]
0x1002ed08c: str      d0, [sp, #8]
0x1002ed090: add      x8, x8, #0x10
0x1002ed094: adrp     x16, #0x1002ed000  ; page 0x1002ed000
0x1002ed098: add      x16, x16, #0x148  ; ___bridge_init_server_block_invoke+0x0
0x1002ed09c: pacia    x16, x8
0x1002ed0a0: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002ed0a4: add      x8, x8, #0x3f8  ; ___block_descriptor_48_e8_32s40s_e33_v16?0"NSObject<OS_xpc_object>"8l+0x0
0x1002ed0a8: stp      x16, x8, [sp, #0x10]
0x1002ed0ac: mov      x0, x20
0x1002ed0b0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _bridge_init_server+0xb4
0x1002ed0b4: str      x0, [sp, #0x20]
0x1002ed0b8: mov      x0, x19
0x1002ed0bc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _bridge_init_server+0xc0
0x1002ed0c0: str      x0, [sp, #0x28]
0x1002ed0c4: mov      x1, sp
0x1002ed0c8: mov      x0, x22
0x1002ed0cc: bl       #0x10034f49c  ; __merge_dict_cb.cold.1+0x12dc  ; _bridge_init_server+0xd0
0x1002ed0d0: mov      x0, x22
0x1002ed0d4: bl       #0x10034f44c  ; __merge_dict_cb.cold.1+0x128c  ; _bridge_init_server+0xd8
0x1002ed0d8: ldr      x0, [sp, #0x28]
0x1002ed0dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _bridge_init_server+0xe0
0x1002ed0e0: ldr      x0, [sp, #0x20]
0x1002ed0e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _bridge_init_server+0xe8
0x1002ed0e8: b        #0x1002ed104
0x1002ed0ec: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed0f0: add      x0, x0, #0x3de  ; c@"bridge_init_server"
0x1002ed0f4: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ed0f8: add      x2, x2, #0xfa8  ; cf@"Failed to create remote listener."
0x1002ed0fc: mov      w1, #0
0x1002ed100: bl       #0x1002d7aec  ; _maLog+0x0  ; _bridge_init_server+0x104
0x1002ed104: cmp      x22, #0
0x1002ed108: cset     w23, ne
0x1002ed10c: mov      x0, x21
0x1002ed110: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _bridge_init_server+0x114
0x1002ed114: mov      x0, x22
0x1002ed118: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _bridge_init_server+0x11c
0x1002ed11c: mov      x0, x20
0x1002ed120: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _bridge_init_server+0x124
0x1002ed124: mov      x0, x19
0x1002ed128: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _bridge_init_server+0x12c
0x1002ed12c: mov      x0, x23
0x1002ed130: ldp      x29, x30, [sp, #0x60]
0x1002ed134: ldp      x20, x19, [sp, #0x50]
0x1002ed138: ldp      x22, x21, [sp, #0x40]
0x1002ed13c: ldp      x24, x23, [sp, #0x30]
0x1002ed140: add      sp, sp, #0x70
0x1002ed144: retab    
0x1002ed148: pacibsp  
0x1002ed14c: sub      sp, sp, #0x60
0x1002ed150: stp      x20, x19, [sp, #0x40]
0x1002ed154: stp      x29, x30, [sp, #0x50]
0x1002ed158: add      x29, sp, #0x50
0x1002ed15c: mov      x20, x0