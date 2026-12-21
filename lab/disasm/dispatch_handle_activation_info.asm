0x1002e5e64: add      x8, x8, #0x560
0x1002e5e68: ldr      x2, [x8]
0x1002e5e6c: ldr      x0, [sp, #0x28]
0x1002e5e70: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0x8b0
0x1002e5e74: cbz      w0, #0x1002e5f8c
0x1002e5e78: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5e7c: add      x8, x8, #0x648  ; _kMAValueKey+0x0
0x1002e5e80: ldr      x21, [x8]  ; -> cf@"Value"
0x1002e5e84: ldr      x0, [sp, #0x20]
0x1002e5e88: mov      x2, x21
0x1002e5e8c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x8cc
0x1002e5e90: mov      x29, x29
0x1002e5e94: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x8d4
0x1002e5e98: mov      x26, x0
0x1002e5e9c: bl       #0x10033a108  ; _isNSDictionary+0x0  ; ___init_lockdown_server_block_invoke+0x8dc
0x1002e5ea0: mov      x29, x29
0x1002e5ea4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x8e4
0x1002e5ea8: cmp      x0, #0
0x1002e5eac: cset     w22, eq
0x1002e5eb0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x8f0
0x1002e5eb4: cbnz     w22, #0x1002e62a8
0x1002e5eb8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5ebc: add      x8, x8, #0x618  ; c@"hC?"
0x1002e5ec0: ldr      x21, [x20, #0x20]
0x1002e5ec4: ldr      x8, [x8]  ; -> cf@"ActivationRecord"
0x1002e5ec8: stp      x8, x26, [x29, #-0x80]
0x1002e5ecc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e5ed0: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002e5ed4: sub      x2, x29, #0x78
0x1002e5ed8: sub      x3, x29, #0x80
0x1002e5edc: mov      w4, #1
0x1002e5ee0: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___init_lockdown_server_block_invoke+0x920
0x1002e5ee4: mov      x29, x29
0x1002e5ee8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x928
0x1002e5eec: mov      x22, x0
0x1002e5ef0: add      x8, sp, #0xf8
0x1002e5ef4: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e5ef8: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e5efc: mov      x17, x8
0x1002e5f00: movk     x17, #0x6ae1, lsl #48
0x1002e5f04: pacda    x16, x17
0x1002e5f08: str      x16, [sp, #0xf8]
0x1002e5f0c: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e5f10: ldr      d0, [x9, #0x8a0]
0x1002e5f14: str      d0, [sp, #0x100]
0x1002e5f18: add      x8, x8, #0x10
0x1002e5f1c: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e5f20: add      x16, x16, #0x9ac  ; ___init_lockdown_server_block_invoke_5+0x0
0x1002e5f24: pacia    x16, x8
0x1002e5f28: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e5f2c: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e5f30: stp      x16, x8, [sp, #0x108]
0x1002e5f34: sub      x8, x29, #0xe8
0x1002e5f38: sub      x9, x29, #0xb8
0x1002e5f3c: stp      x8, x9, [sp, #0x120]
0x1002e5f40: ldr      x8, [sp, #0x30]
0x1002e5f44: str      x8, [sp, #0x130]
0x1002e5f48: mov      x0, x19
0x1002e5f4c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0x98c
0x1002e5f50: str      x0, [sp, #0x118]
0x1002e5f54: add      x3, sp, #0xf8
0x1002e5f58: mov      x0, x21
0x1002e5f5c: mov      x2, x22
0x1002e5f60: bl       #0x1003508c0  ; objc_msgSend$handleActivationInfo:withCompletionBlock:  ; ___init_lockdown_server_block_invoke+0x9a0
0x1002e5f64: mov      x0, x22
0x1002e5f68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x9a8
0x1002e5f6c: mov      x25, #0
0x1002e5f70: mov      x22, #0
0x1002e5f74: mov      x23, #0
0x1002e5f78: mov      x28, #0
0x1002e5f7c: mov      x27, #0
0x1002e5f80: mov      x21, #0
0x1002e5f84: ldr      x0, [sp, #0x118]
0x1002e5f88: b        #0x1002e5c8c
0x1002e5f8c: adrp     x8, #0x1003d1000  ; page 0x1003d1000