0x1002ed340: mov      x0, x19
0x1002ed344: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0xdc
0x1002ed348: mov      x22, x0
0x1002ed34c: mov      x0, x26
0x1002ed350: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0xe8
0x1002ed354: mov      x26, x0
0x1002ed358: mov      x0, x20
0x1002ed35c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0xf4
0x1002ed360: mov      x27, x0
0x1002ed364: mov      x0, x26
0x1002ed368: mov      x2, x26
0x1002ed36c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___bridge_init_server_block_invoke_2+0x104
0x1002ed370: cbz      w0, #0x1002ed390
0x1002ed374: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed378: add      x0, x0, #0x4df  ; c@"send_reply"
0x1002ed37c: str      x27, [sp]
0x1002ed380: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x1002ed384: add      x2, x2, #0x68  ; cf@"Error occurred processing host-bridge request: %@"
0x1002ed388: mov      w1, #0
0x1002ed38c: bl       #0x1002d7aec  ; _maLog+0x0  ; ___bridge_init_server_block_invoke_2+0x124
0x1002ed390: cmp      x27, #0
0x1002ed394: ccmp     x26, #0, #4, ne
0x1002ed398: str      x23, [sp, #0x28]
0x1002ed39c: b.ne     #0x1002ed3d0
0x1002ed3a0: adrp     x21, #0x1003fb000  ; page 0x1003fb000
0x1002ed3a4: ldr      x21, [x21, #0x188]  ; -> __mh_execute_header+0x198
0x1002ed3a8: mov      x20, x27
0x1002ed3ac: b        #0x1002ed480
0x1002ed3b0: mov      x26, #0
0x1002ed3b4: mov      x27, #0
0x1002ed3b8: mov      x23, #0
0x1002ed3bc: mov      x25, #0
0x1002ed3c0: mov      x28, #0
0x1002ed3c4: mov      x22, #0
0x1002ed3c8: mov      x21, #0
0x1002ed3cc: b        #0x1002ed6f8
0x1002ed3d0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ed3d4: ldr      x0, [x8, #0x218]  ; -> c@"hlist"
0x1002ed3d8: bl       #0x10034efdc  ; __merge_dict_cb.cold.1+0xe1c  ; ___bridge_init_server_block_invoke_2+0x170
0x1002ed3dc: mov      x1, x0
0x1002ed3e0: mov      x0, x27
0x1002ed3e4: bl       #0x10034efec  ; __merge_dict_cb.cold.1+0xe2c  ; ___bridge_init_server_block_invoke_2+0x17c
0x1002ed3e8: mov      x20, x27
0x1002ed3ec: tbz      w0, #0, #0x1002ed458
0x1002ed3f0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ed3f4: ldr      x20, [x8, #0x258]  ; -> c@"TEXT"
0x1002ed3f8: mov      x0, x27
0x1002ed3fc: bl       #0x100351220  ; objc_msgSend$localizedDescription  ; ___bridge_init_server_block_invoke_2+0x194
0x1002ed400: mov      x29, x29
0x1002ed404: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x19c
0x1002ed408: mov      x21, x0
0x1002ed40c: mov      x0, x27
0x1002ed410: bl       #0x100352620  ; objc_msgSend$userInfo  ; ___bridge_init_server_block_invoke_2+0x1a8
0x1002ed414: mov      x29, x29
0x1002ed418: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x1b0
0x1002ed41c: mov      x23, x0
0x1002ed420: stp      x21, x0, [sp]
0x1002ed424: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ed428: add      x2, x2, #0x48  ; cf@"%@ (%@)"
0x1002ed42c: mov      x0, x20
0x1002ed430: bl       #0x100352420  ; objc_msgSend$stringWithFormat:  ; ___bridge_init_server_block_invoke_2+0x1c8
0x1002ed434: mov      x29, x29
0x1002ed438: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x1d0
0x1002ed43c: mov      x20, x0
0x1002ed440: mov      x0, x27
0x1002ed444: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x1dc
0x1002ed448: mov      x0, x23
0x1002ed44c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x1e4
0x1002ed450: mov      x0, x21
0x1002ed454: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x1ec
0x1002ed458: stp      x26, x20, [sp, #0x38]
0x1002ed45c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ed460: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002ed464: add      x2, sp, #0x40
0x1002ed468: add      x3, sp, #0x38
0x1002ed46c: mov      w4, #1
0x1002ed470: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___bridge_init_server_block_invoke_2+0x208
0x1002ed474: mov      x29, x29
0x1002ed478: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x210
0x1002ed47c: mov      x21, x0
0x1002ed480: mov      x0, x21
0x1002ed484: bl       #0x10034e77c  ; __merge_dict_cb.cold.1+0x5bc  ; ___bridge_init_server_block_invoke_2+0x21c
0x1002ed488: mov      x23, x0
0x1002ed48c: cbz      x0, #0x1002ed684
0x1002ed490: mov      x25, x24
0x1002ed494: mov      x0, x22
0x1002ed498: bl       #0x10034f3bc  ; __merge_dict_cb.cold.1+0x11fc  ; ___bridge_init_server_block_invoke_2+0x230
0x1002ed49c: cbz      x0, #0x1002ed6a0
0x1002ed4a0: mov      x24, x0
0x1002ed4a4: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002ed4a8: add      x8, x8, #0x1a0  ; _kMABridgeXPCResponseEncodedDictionary+0x0
0x1002ed4ac: ldr      x0, [x8]  ; -> cf@"BridgeXPCResponseEncodedDictionary"
0x1002ed4b0: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___bridge_init_server_block_invoke_2+0x248
0x1002ed4b4: mov      x1, x0
0x1002ed4b8: mov      x0, x24
0x1002ed4bc: mov      x2, x23
0x1002ed4c0: bl       #0x10034f42c  ; __merge_dict_cb.cold.1+0x126c  ; ___bridge_init_server_block_invoke_2+0x258
0x1002ed4c4: mov      x0, x28
0x1002ed4c8: mov      x1, x24
0x1002ed4cc: bl       #0x10034f47c  ; __merge_dict_cb.cold.1+0x12bc  ; ___bridge_init_server_block_invoke_2+0x264
0x1002ed4d0: mov      x0, x24
0x1002ed4d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x26c
0x1002ed4d8: b        #0x1002ed6b8
0x1002ed4dc: adrp     x8, #0x1003d2000  ; page 0x1003d2000