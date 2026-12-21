0x1002ed4dc: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x1002ed4e0: add      x8, x8, #0x198  ; _kMABridgeXPCRequestEncodedDictionary+0x0
0x1002ed4e4: ldr      x20, [x8]  ; -> cf@"BridgeXPCRequestEncodedDictionary"
0x1002ed4e8: mov      x0, x20
0x1002ed4ec: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___bridge_init_server_block_invoke_2+0x284
0x1002ed4f0: mov      x1, x0
0x1002ed4f4: mov      x0, x19
0x1002ed4f8: bl       #0x10034f3ec  ; __merge_dict_cb.cold.1+0x122c  ; ___bridge_init_server_block_invoke_2+0x290
0x1002ed4fc: mov      x29, x29
0x1002ed500: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x298
0x1002ed504: cbz      x0, #0x1002ed7a0
0x1002ed508: mov      x22, x0
0x1002ed50c: bl       #0x10034e76c  ; __merge_dict_cb.cold.1+0x5ac  ; ___bridge_init_server_block_invoke_2+0x2a4
0x1002ed510: mov      x23, x0
0x1002ed514: bl       #0x10033a108  ; _isNSDictionary+0x0  ; ___bridge_init_server_block_invoke_2+0x2ac
0x1002ed518: mov      x29, x29
0x1002ed51c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x2b4
0x1002ed520: mov      x20, x0
0x1002ed524: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x2bc
0x1002ed528: str      x22, [sp, #0x30]
0x1002ed52c: cbz      x20, #0x1002ed7dc
0x1002ed530: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed534: add      x8, x8, #0x830  ; c@"HK?"
0x1002ed538: ldr      x20, [x8]  ; -> cf@"HostProcessName"
0x1002ed53c: mov      x0, x23
0x1002ed540: mov      x2, x20
0x1002ed544: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___bridge_init_server_block_invoke_2+0x2dc
0x1002ed548: mov      x29, x29
0x1002ed54c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x2e4
0x1002ed550: mov      x26, x0
0x1002ed554: bl       #0x100002480  ; _isNSString+0x0  ; ___bridge_init_server_block_invoke_2+0x2ec
0x1002ed558: mov      x29, x29
0x1002ed55c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x2f4
0x1002ed560: mov      x21, x0
0x1002ed564: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x2fc
0x1002ed568: cbnz     x21, #0x1002ed57c
0x1002ed56c: mov      x0, x26
0x1002ed570: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x308
0x1002ed574: adrp     x26, #0x1003ee000  ; page 0x1003ee000
0x1002ed578: add      x26, x26, #0xc8  ; cf@"unknown"
0x1002ed57c: ldr      x0, [x24, #0x20]
0x1002ed580: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___bridge_init_server_block_invoke_2+0x318
0x1002ed584: mov      x29, x29
0x1002ed588: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x320
0x1002ed58c: mov      x21, x0
0x1002ed590: mov      x1, #0
0x1002ed594: mov      x2, x20
0x1002ed598: mov      x3, x26
0x1002ed59c: mov      w4, #0
0x1002ed5a0: bl       #0x1002e1788  ; _data_ark_set+0x0  ; ___bridge_init_server_block_invoke_2+0x338
0x1002ed5a4: mov      x0, x21
0x1002ed5a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x340
0x1002ed5ac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed5b0: add      x8, x8, #0x550  ; c@"H@?"
0x1002ed5b4: ldr      x20, [x8]  ; -> cf@"Command"
0x1002ed5b8: mov      x0, x23
0x1002ed5bc: mov      x2, x20
0x1002ed5c0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___bridge_init_server_block_invoke_2+0x358
0x1002ed5c4: mov      x29, x29
0x1002ed5c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x360
0x1002ed5cc: mov      x27, x0
0x1002ed5d0: bl       #0x100002480  ; _isNSString+0x0  ; ___bridge_init_server_block_invoke_2+0x368
0x1002ed5d4: mov      x29, x29
0x1002ed5d8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x370
0x1002ed5dc: mov      x21, x0
0x1002ed5e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x378
0x1002ed5e4: stp      x27, x26, [sp, #0x18]
0x1002ed5e8: cbz      x21, #0x1002ed82c
0x1002ed5ec: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed5f0: add      x8, x8, #0x428  ; _kMAHostOptions+0x0
0x1002ed5f4: ldr      x20, [x8]  ; -> cf@"Options"
0x1002ed5f8: mov      x0, x23
0x1002ed5fc: mov      x2, x20
0x1002ed600: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___bridge_init_server_block_invoke_2+0x398
0x1002ed604: mov      x29, x29
0x1002ed608: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x3a0
0x1002ed60c: str      x0, [sp, #0x10]
0x1002ed610: cbz      x0, #0x1002ed62c
0x1002ed614: bl       #0x10033a108  ; _isNSDictionary+0x0  ; ___bridge_init_server_block_invoke_2+0x3ac
0x1002ed618: mov      x29, x29
0x1002ed61c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x3b4
0x1002ed620: mov      x21, x0
0x1002ed624: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x3bc
0x1002ed628: cbz      x21, #0x1002ed884
0x1002ed62c: adrp     x20, #0x1003b7000  ; page 0x1003b7000
0x1002ed630: add      x20, x20, #0x448  ; c@"bridge_init_server_block_invoke_2"
0x1002ed634: stp      x26, x27, [sp]
0x1002ed638: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002ed63c: add      x2, x2, #0x188  ; cf@"Host connection (%@): %@"
0x1002ed640: mov      x0, x20
0x1002ed644: mov      w1, #0
0x1002ed648: bl       #0x1002d7aec  ; _maLog+0x0  ; ___bridge_init_server_block_invoke_2+0x3e0
0x1002ed64c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed650: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002ed654: ldr      x0, [x8]  ; -> cf@"Error"
0x1002ed658: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0x3f0
0x1002ed65c: mov      x26, x0
0x1002ed660: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed664: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ed668: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ed66c: str      x27, [sp]
0x1002ed670: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002ed674: add      x5, x5, #0x2a8  ; cf@"Received unknown command: %@"
0x1002ed678: mov      x0, x20
0x1002ed67c: mov      w1, #0x1b0
0x1002ed680: b        #0x1002ed8bc
0x1002ed684: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed688: add      x0, x0, #0x4df  ; c@"send_reply"
0x1002ed68c: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x1002ed690: add      x2, x2, #0x88  ; cf@"Failed to create XPC dictionary."
0x1002ed694: mov      w1, #0
0x1002ed698: bl       #0x1002d7aec  ; _maLog+0x0  ; ___bridge_init_server_block_invoke_2+0x430
0x1002ed69c: b        #0x1002ed6bc
0x1002ed6a0: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed6a4: add      x0, x0, #0x4df  ; c@"send_reply"
0x1002ed6a8: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x1002ed6ac: add      x2, x2, #0xa8  ; cf@"Failed to create XPC reply."
0x1002ed6b0: mov      w1, #0
0x1002ed6b4: bl       #0x1002d7aec  ; _maLog+0x0  ; ___bridge_init_server_block_invoke_2+0x44c
0x1002ed6b8: mov      x24, x25
0x1002ed6bc: mov      x0, x23
0x1002ed6c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x458
0x1002ed6c4: mov      x0, x21
0x1002ed6c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x460
0x1002ed6cc: mov      x0, x20
0x1002ed6d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x468
0x1002ed6d4: mov      x0, x26
0x1002ed6d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x470
0x1002ed6dc: mov      x0, x22
0x1002ed6e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x478
0x1002ed6e4: mov      x0, x28
0x1002ed6e8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x480
0x1002ed6ec: ldp      x22, x21, [sp, #0x28]
0x1002ed6f0: ldp      x28, x23, [sp, #0x18]
0x1002ed6f4: ldr      x25, [sp, #0x10]
0x1002ed6f8: ldr      x0, [x24, #0x20]
0x1002ed6fc: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___bridge_init_server_block_invoke_2+0x494
0x1002ed700: mov      x29, x29
0x1002ed704: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x49c
0x1002ed708: mov      x20, x0
0x1002ed70c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed710: add      x8, x8, #0x830  ; c@"HK?"
0x1002ed714: ldr      x2, [x8]  ; -> cf@"HostProcessName"
0x1002ed718: mov      x1, #0
0x1002ed71c: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; ___bridge_init_server_block_invoke_2+0x4b4
0x1002ed720: mov      x0, x20
0x1002ed724: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x4bc
0x1002ed728: mov      x0, x26
0x1002ed72c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x4c4
0x1002ed730: mov      x0, x27
0x1002ed734: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x4cc
0x1002ed738: mov      x0, x23
0x1002ed73c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x4d4
0x1002ed740: mov      x0, x25
0x1002ed744: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x4dc
0x1002ed748: mov      x0, x28
0x1002ed74c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x4e4
0x1002ed750: mov      x0, x21
0x1002ed754: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x4ec
0x1002ed758: mov      x0, x22
0x1002ed75c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x4f4
0x1002ed760: mov      x0, x19
0x1002ed764: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___bridge_init_server_block_invoke_2+0x4fc
0x1002ed768: ldr      x8, [sp, #0x48]
0x1002ed76c: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002ed770: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002ed774: ldr      x9, [x9]
0x1002ed778: cmp      x9, x8
0x1002ed77c: b.ne     #0x1002ed8d8