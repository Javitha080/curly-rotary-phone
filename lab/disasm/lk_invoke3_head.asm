0x1002e5ff0: sub      x9, x29, #0xb8
0x1002e5ff4: stp      x8, x9, [sp, #0xe0]
0x1002e5ff8: ldr      x8, [sp, #0x30]
0x1002e5ffc: str      x8, [sp, #0xf0]
0x1002e6000: mov      x0, x19
0x1002e6004: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0xa44
0x1002e6008: str      x0, [sp, #0xd8]
0x1002e600c: add      x2, sp, #0xb8
0x1002e6010: mov      x0, x21
0x1002e6014: bl       #0x1003503c0  ; objc_msgSend$deactivateDeviceWithCompletionBlock:  ; ___init_lockdown_server_block_invoke+0xa54
0x1002e6018: mov      x25, #0
0x1002e601c: mov      x22, #0
0x1002e6020: mov      x23, #0
0x1002e6024: mov      x28, #0
0x1002e6028: mov      x27, #0
0x1002e602c: mov      x21, #0
0x1002e6030: mov      x26, #0
0x1002e6034: ldr      x0, [sp, #0xd8]
0x1002e6038: b        #0x1002e5c8c
0x1002e603c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6040: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e6044: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e6048: ldur     x8, [x29, #-0xe0]
0x1002e604c: add      x0, x8, #0x28
0x1002e6050: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0xa90
0x1002e6054: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6058: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e605c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e6060: str      x21, [sp]
0x1002e6064: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e6068: add      x0, x0, #0x354  ; c@"init_lockdown_server_block_invoke_2"
0x1002e606c: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e6070: add      x5, x5, #0x148  ; cf@"Request missing required key: %@"
0x1002e6074: mov      w1, #0xbb
0x1002e6078: mov      x3, #-2
0x1002e607c: mov      x4, #0
0x1002e6080: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0xac0
0x1002e6084: mov      x29, x29
0x1002e6088: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xac8
0x1002e608c: mov      x26, #0
0x1002e6090: b        #0x1002e5cfc
0x1002e6094: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6098: add      x8, x8, #0x578  ; _kMACreateTunnel1SessionInfoRequest+0x0
0x1002e609c: ldr      x2, [x8]  ; -> cf@"CreateTunnel1SessionInfoRequest"
0x1002e60a0: ldr      x0, [sp, #0x28]
0x1002e60a4: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0xae4
0x1002e60a8: cbz      w0, #0x1002e62fc
0x1002e60ac: ldr      x21, [x20, #0x20]
0x1002e60b0: add      x8, sp, #0x78
0x1002e60b4: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e60b8: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e60bc: mov      x17, x8
0x1002e60c0: movk     x17, #0x6ae1, lsl #48
0x1002e60c4: pacda    x16, x17
0x1002e60c8: str      x16, [sp, #0x78]
0x1002e60cc: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e60d0: ldr      d0, [x9, #0x8a0]
0x1002e60d4: str      d0, [sp, #0x80]
0x1002e60d8: add      x8, x8, #0x10
0x1002e60dc: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e60e0: add      x16, x16, #0xb54  ; ___init_lockdown_server_block_invoke_7+0x0
0x1002e60e4: pacia    x16, x8
0x1002e60e8: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e60ec: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e60f0: stp      x16, x8, [sp, #0x88]
0x1002e60f4: sub      x8, x29, #0xe8
0x1002e60f8: sub      x9, x29, #0xb8
0x1002e60fc: stp      x8, x9, [sp, #0xa0]
0x1002e6100: ldr      x8, [sp, #0x30]
0x1002e6104: str      x8, [sp, #0xb0]
0x1002e6108: mov      x0, x19
0x1002e610c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0xb4c
0x1002e6110: str      x0, [sp, #0x98]
0x1002e6114: add      x2, sp, #0x78
0x1002e6118: mov      x0, x21
0x1002e611c: bl       #0x1003500e0  ; objc_msgSend$createTunnel1SessionInfoWithCompletionBlock:  ; ___init_lockdown_server_block_invoke+0xb5c
0x1002e6120: mov      x25, #0
0x1002e6124: mov      x22, #0
0x1002e6128: mov      x23, #0
0x1002e612c: mov      x28, #0
0x1002e6130: mov      x27, #0
0x1002e6134: mov      x21, #0
0x1002e6138: mov      x26, #0
0x1002e613c: ldr      x0, [sp, #0x98]
0x1002e6140: b        #0x1002e5c8c
0x1002e6144: str      x24, [sp, #0x1b8]
0x1002e6148: add      x1, sp, #0x1b8
0x1002e614c: mov      x0, x27
0x1002e6150: bl       #0x1003213fc  ; _getSessionActivationRecordFromData+0x0  ; ___init_lockdown_server_block_invoke+0xb90
0x1002e6154: mov      x29, x29
0x1002e6158: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xb98
0x1002e615c: mov      x26, x0
0x1002e6160: ldr      x0, [sp, #0x1b8]
0x1002e6164: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0xba4
0x1002e6168: mov      x25, x0
0x1002e616c: mov      x0, x24
0x1002e6170: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0xbb0
0x1002e6174: cbz      x26, #0x1002e63ac
0x1002e6178: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e617c: add      x8, x8, #0x430  ; _kMAOptionsActivationResponseHeaders+0x0
0x1002e6180: ldr      x21, [x8]  ; -> cf@"ActivationResponseHeaders"
0x1002e6184: ldr      x0, [sp, #0x20]
0x1002e6188: mov      x2, x21
0x1002e618c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0xbcc
0x1002e6190: mov      x29, x29
0x1002e6194: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xbd4
0x1002e6198: mov      x28, x0
0x1002e619c: cbz      x0, #0x1002e61c0
0x1002e61a0: mov      x0, x28
0x1002e61a4: bl       #0x10033a108  ; _isNSDictionary+0x0  ; ___init_lockdown_server_block_invoke+0xbe4
0x1002e61a8: mov      x29, x29
0x1002e61ac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xbec
0x1002e61b0: cmp      x0, #0
0x1002e61b4: cset     w22, eq
0x1002e61b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0xbf8
0x1002e61bc: cbnz     w22, #0x1002e6474