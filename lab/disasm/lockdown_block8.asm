0x1002e6c60: pacibsp  
0x1002e6c64: stp      x22, x21, [sp, #-0x30]!
0x1002e6c68: stp      x20, x19, [sp, #0x10]
0x1002e6c6c: stp      x29, x30, [sp, #0x20]
0x1002e6c70: add      x29, sp, #0x20
0x1002e6c74: mov      x20, x2
0x1002e6c78: mov      x21, x0
0x1002e6c7c: mov      x0, x1
0x1002e6c80: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke_8+0x20
0x1002e6c84: mov      x19, x0
0x1002e6c88: mov      x0, x20
0x1002e6c8c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke_8+0x2c
0x1002e6c90: mov      x20, x0
0x1002e6c94: ldr      x8, [x21, #0x28]
0x1002e6c98: ldr      x8, [x8, #8]
0x1002e6c9c: cbz      x19, #0x1002e6cf8
0x1002e6ca0: cbnz     x20, #0x1002e6cf8
0x1002e6ca4: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x1002e6ca8: add      x9, x9, #0x648  ; _kMAValueKey+0x0
0x1002e6cac: ldr      x1, [x9]  ; -> cf@"Value"
0x1002e6cb0: add      x0, x8, #0x28
0x1002e6cb4: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke_8+0x54
0x1002e6cb8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6cbc: add      x8, x8, #0x668  ; c@"hD?"
0x1002e6cc0: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x1002e6cc4: mov      x0, x19
0x1002e6cc8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke_8+0x68
0x1002e6ccc: mov      x29, x29
0x1002e6cd0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke_8+0x70
0x1002e6cd4: mov      x22, x0
0x1002e6cd8: bl       #0x10034fda0  ; objc_msgSend$copy  ; ___init_lockdown_server_block_invoke_8+0x78
0x1002e6cdc: ldr      x8, [x21, #0x30]
0x1002e6ce0: ldr      x9, [x8, #8]  ; -> cf@"LastActivated"
0x1002e6ce4: ldr      x8, [x9, #0x28]  ; -> __mh_execute_header+0x7c8
0x1002e6ce8: str      x0, [x9, #0x28]
0x1002e6cec: mov      x0, x8
0x1002e6cf0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke_8+0x90
0x1002e6cf4: b        #0x1002e6d50
0x1002e6cf8: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x1002e6cfc: add      x9, x9, #0x640  ; _kErrorKey+0x0
0x1002e6d00: ldr      x1, [x9]  ; -> cf@"Error"
0x1002e6d04: add      x0, x8, #0x28  ; c@"ONST"
0x1002e6d08: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke_8+0xa8
0x1002e6d0c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6d10: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e6d14: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e6d18: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e6d1c: add      x0, x0, #0x52f  ; c@"init_lockdown_server_block_invoke_8"
0x1002e6d20: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e6d24: add      x5, x5, #0x288  ; cf@"Failed to retrieve activation state."
0x1002e6d28: mov      w1, #0x12b
0x1002e6d2c: mov      x3, #-1
0x1002e6d30: mov      x4, x20
0x1002e6d34: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke_8+0xd4
0x1002e6d38: mov      x29, x29
0x1002e6d3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke_8+0xdc
0x1002e6d40: ldr      x8, [x21, #0x30]
0x1002e6d44: ldr      x8, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x1002e6d48: ldr      x22, [x8, #0x28]  ; -> __mh_execute_header+0x7c8
0x1002e6d4c: str      x0, [x8, #0x28]
0x1002e6d50: mov      x0, x22
0x1002e6d54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke_8+0xf4
0x1002e6d58: ldp      x1, x8, [x21, #0x20]
0x1002e6d5c: ldr      x8, [x8, #8]
0x1002e6d60: ldr      x2, [x8, #0x28]
0x1002e6d64: ldp      x8, x0, [x21, #0x30]
0x1002e6d68: ldr      x8, [x8, #8]
0x1002e6d6c: ldr      x3, [x8, #0x28]
0x1002e6d70: bl       #0x1002e5240  ; _reply_and_disconnect+0x0  ; ___init_lockdown_server_block_invoke_8+0x110
0x1002e6d74: mov      x0, x20
0x1002e6d78: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke_8+0x118
0x1002e6d7c: mov      x0, x19
0x1002e6d80: ldp      x29, x30, [sp, #0x20]
0x1002e6d84: ldp      x20, x19, [sp, #0x10]
0x1002e6d88: ldp      x22, x21, [sp], #0x30
0x1002e6d8c: autibsp  
0x1002e6d90: eor      x16, x30, x30, lsl #1
0x1002e6d94: tbz      x16, #0x3e, #0x1002e6d9c
0x1002e6d98: brk      #0xc471
0x1002e6d9c: b        #0x10034f00c
0x1002e6da0: pacibsp  
0x1002e6da4: stp      x28, x27, [sp, #-0x60]!
0x1002e6da8: stp      x26, x25, [sp, #0x10]
0x1002e6dac: stp      x24, x23, [sp, #0x20]
0x1002e6db0: stp      x22, x21, [sp, #0x30]
0x1002e6db4: stp      x20, x19, [sp, #0x40]
0x1002e6db8: stp      x29, x30, [sp, #0x50]
0x1002e6dbc: add      x29, sp, #0x50
0x1002e6dc0: sub      sp, sp, #0x270
0x1002e6dc4: mov      x28, x2
0x1002e6dc8: mov      x19, x0
0x1002e6dcc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e6dd0: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002e6dd4: ldr      x8, [x8]
0x1002e6dd8: stur     x8, [x29, #-0x60]
0x1002e6ddc: mov      x0, x1
0x1002e6de0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_query_certificate_properties+0x40
0x1002e6de4: mov      x20, x0
0x1002e6de8: stp      xzr, xzr, [sp, #0xd0]
0x1002e6dec: stp      xzr, xzr, [sp, #0xc0]
0x1002e6df0: stp      xzr, xzr, [sp, #0xb0]
0x1002e6df4: stp      xzr, xzr, [sp, #0xa0]
0x1002e6df8: stp      xzr, xzr, [sp, #0x88]
0x1002e6dfc: str      xzr, [sp, #0x98]
0x1002e6e00: str      wzr, [sp, #0x84]
0x1002e6e04: str      xzr, [sp, #0x78]
0x1002e6e08: strb     wzr, [sp, #0x77]
0x1002e6e0c: cbz      x19, #0x1002e6ee8
0x1002e6e10: cbz      x20, #0x1002e6ee8
0x1002e6e14: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e6e18: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x1002e6e1c: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _lockcrypto_query_certificate_properties+0x7c
0x1002e6e20: mov      x21, x0
0x1002e6e24: cbz      x0, #0x1002e6f28
0x1002e6e28: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e6e2c: ldr      x8, [x8, #0x500]  ; -> __mh_execute_header+0x7e
0x1002e6e30: cbz      x8, #0x1002e6f78
0x1002e6e34: mov      x0, x19
0x1002e6e38: mov      x1, x20
0x1002e6e3c: mov      x2, #0
0x1002e6e40: bl       #0x10034e46c  ; __merge_dict_cb.cold.1+0x2ac  ; _lockcrypto_query_certificate_properties+0xa0
0x1002e6e44: mov      x22, x0
0x1002e6e48: mov      x23, #0
0x1002e6e4c: cbz      x22, #0x1002e7c54
0x1002e6e50: mov      x0, x22
0x1002e6e54: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_query_certificate_properties+0xb4
0x1002e6e58: bl       #0x10034fae0  ; objc_msgSend$bytes  ; _lockcrypto_query_certificate_properties+0xb8
0x1002e6e5c: str      x0, [sp, #0xd0]