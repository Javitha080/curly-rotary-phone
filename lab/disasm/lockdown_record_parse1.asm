0x1002e5cc0: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0x700
0x1002e5cc4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5cc8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e5ccc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e5cd0: str      x21, [sp]
0x1002e5cd4: mov      x0, x24
0x1002e5cd8: mov      x1, x23
0x1002e5cdc: mov      x3, #-2
0x1002e5ce0: mov      x4, #0
0x1002e5ce4: mov      x5, x22
0x1002e5ce8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0x728
0x1002e5cec: mov      x29, x29
0x1002e5cf0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x730
0x1002e5cf4: mov      x26, #0
0x1002e5cf8: mov      x27, #0
0x1002e5cfc: mov      x28, #0
0x1002e5d00: mov      x23, #0
0x1002e5d04: mov      x25, #0
0x1002e5d08: b        #0x1002e57bc
0x1002e5d0c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5d10: add      x8, x8, #0x568  ; _kMAHandleActivationInfoWithSessionRequest+0x0
0x1002e5d14: ldr      x2, [x8]  ; -> cf@"HandleActivationInfoWithSessionRequest"
0x1002e5d18: ldr      x0, [sp, #0x28]
0x1002e5d1c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0x75c
0x1002e5d20: cbz      w0, #0x1002e5e60
0x1002e5d24: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5d28: add      x8, x8, #0x648  ; _kMAValueKey+0x0
0x1002e5d2c: ldr      x21, [x8]  ; -> cf@"Value"
0x1002e5d30: ldr      x0, [sp, #0x20]
0x1002e5d34: mov      x2, x21
0x1002e5d38: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x778
0x1002e5d3c: mov      x29, x29
0x1002e5d40: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x780
0x1002e5d44: mov      x27, x0
0x1002e5d48: bl       #0x10033a1f0  ; _isNSData+0x0  ; ___init_lockdown_server_block_invoke+0x788
0x1002e5d4c: mov      x29, x29
0x1002e5d50: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x790
0x1002e5d54: cmp      x0, #0
0x1002e5d58: cset     w22, eq
0x1002e5d5c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x79c
0x1002e5d60: cbnz     w22, #0x1002e603c
0x1002e5d64: str      xzr, [sp, #0x1c0]
0x1002e5d68: add      x1, sp, #0x1c0
0x1002e5d6c: mov      x0, x27
0x1002e5d70: bl       #0x1003215d0  ; _getActivationRecordFromData+0x0  ; ___init_lockdown_server_block_invoke+0x7b0
0x1002e5d74: mov      x29, x29
0x1002e5d78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x7b8
0x1002e5d7c: mov      x26, x0
0x1002e5d80: ldr      x0, [sp, #0x1c0]
0x1002e5d84: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0x7c4
0x1002e5d88: mov      x24, x0
0x1002e5d8c: cbz      x26, #0x1002e6144
0x1002e5d90: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5d94: add      x8, x8, #0x618  ; c@"hC?"
0x1002e5d98: ldr      x21, [x20, #0x20]
0x1002e5d9c: ldr      x8, [x8]  ; -> cf@"ActivationRecord"
0x1002e5da0: stp      x8, x26, [x29, #-0x70]
0x1002e5da4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e5da8: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002e5dac: sub      x2, x29, #0x68
0x1002e5db0: sub      x3, x29, #0x70
0x1002e5db4: mov      w4, #1
0x1002e5db8: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___init_lockdown_server_block_invoke+0x7f8
0x1002e5dbc: mov      x29, x29
0x1002e5dc0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x800
0x1002e5dc4: mov      x22, x0
0x1002e5dc8: add      x8, sp, #0x138
0x1002e5dcc: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e5dd0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e5dd4: mov      x17, x8
0x1002e5dd8: movk     x17, #0x6ae1, lsl #48
0x1002e5ddc: pacda    x16, x17
0x1002e5de0: str      x16, [sp, #0x138]
0x1002e5de4: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e5de8: ldr      d0, [x9, #0x8a0]
0x1002e5dec: str      d0, [sp, #0x140]
0x1002e5df0: add      x8, x8, #0x10
0x1002e5df4: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e5df8: add      x16, x16, #0x8d8  ; ___init_lockdown_server_block_invoke_4+0x0
0x1002e5dfc: pacia    x16, x8
0x1002e5e00: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e5e04: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e5e08: stp      x16, x8, [sp, #0x148]
0x1002e5e0c: sub      x8, x29, #0xe8
0x1002e5e10: sub      x9, x29, #0xb8
0x1002e5e14: stp      x8, x9, [sp, #0x160]
0x1002e5e18: ldr      x8, [sp, #0x30]
0x1002e5e1c: str      x8, [sp, #0x170]
0x1002e5e20: mov      x0, x19
0x1002e5e24: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0x864
0x1002e5e28: str      x0, [sp, #0x158]
0x1002e5e2c: add      x3, sp, #0x138
0x1002e5e30: mov      x0, x21
0x1002e5e34: mov      x2, x22
0x1002e5e38: bl       #0x1003508c0  ; objc_msgSend$handleActivationInfo:withCompletionBlock:  ; ___init_lockdown_server_block_invoke+0x878
0x1002e5e3c: mov      x0, x22