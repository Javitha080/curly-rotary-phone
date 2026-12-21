0x1002e8d58: pacibsp  
0x1002e8d5c: stp      x22, x21, [sp, #-0x30]!
0x1002e8d60: stp      x20, x19, [sp, #0x10]
0x1002e8d64: stp      x29, x30, [sp, #0x20]
0x1002e8d68: add      x29, sp, #0x20
0x1002e8d6c: mov      x21, x1
0x1002e8d70: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_digest_data+0x18
0x1002e8d74: mov      x19, x0
0x1002e8d78: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e8d7c: ldr      x0, [x8, #0x158]  ; -> __mh_execute_header+0x192
0x1002e8d80: mov      w2, #0x14
0x1002e8d84: bl       #0x1003502e0  ; objc_msgSend$dataWithLength:  ; _lockcrypto_digest_data+0x2c
0x1002e8d88: mov      x29, x29
0x1002e8d8c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_digest_data+0x34
0x1002e8d90: mov      x20, x0
0x1002e8d94: cbz      x0, #0x1002e8e10
0x1002e8d98: mov      x0, x19
0x1002e8d9c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_digest_data+0x44
0x1002e8da0: bl       #0x10034fae0  ; objc_msgSend$bytes  ; _lockcrypto_digest_data+0x48
0x1002e8da4: mov      x21, x0
0x1002e8da8: mov      x0, x19
0x1002e8dac: bl       #0x1003511c0  ; objc_msgSend$length  ; _lockcrypto_digest_data+0x54
0x1002e8db0: mov      x22, x0
0x1002e8db4: mov      x0, x20
0x1002e8db8: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_digest_data+0x60
0x1002e8dbc: bl       #0x100351340  ; objc_msgSend$mutableBytes  ; _lockcrypto_digest_data+0x64
0x1002e8dc0: mov      x3, x0
0x1002e8dc4: mov      w0, #8
0x1002e8dc8: mov      x1, x21
0x1002e8dcc: mov      x2, x22
0x1002e8dd0: bl       #0x10034e1fc  ; __merge_dict_cb.cold.1+0x3c  ; _lockcrypto_digest_data+0x78
0x1002e8dd4: cbz      w0, #0x1002e8e50
0x1002e8dd8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e8ddc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e8de0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e8de4: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002e8de8: add      x0, x0, #0x14a  ; c@"lockcrypto_digest_data"
0x1002e8dec: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002e8df0: add      x5, x5, #0x128  ; cf@"Failed to digest data."
0x1002e8df4: mov      w1, #0xe1
0x1002e8df8: mov      x3, #-1
0x1002e8dfc: mov      x4, #0
0x1002e8e00: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_digest_data+0xa8
0x1002e8e04: mov      x29, x29
0x1002e8e08: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_digest_data+0xb0
0x1002e8e0c: b        #0x1002e8e4c
0x1002e8e10: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e8e14: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e8e18: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e8e1c: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002e8e20: add      x0, x0, #0x14a  ; c@"lockcrypto_digest_data"
0x1002e8e24: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e8e28: add      x5, x5, #0x528  ; cf@"Failed to allocate memory."
0x1002e8e2c: mov      w1, #0xd6
0x1002e8e30: mov      x3, #-1
0x1002e8e34: mov      x4, #0
0x1002e8e38: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_digest_data+0xe0
0x1002e8e3c: mov      x29, x29
0x1002e8e40: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_digest_data+0xe8
0x1002e8e44: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_digest_data+0xec
0x1002e8e48: str      x0, [x21]
0x1002e8e4c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_digest_data+0xf4
0x1002e8e50: mov      x0, x19
0x1002e8e54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_digest_data+0xfc
0x1002e8e58: mov      x0, x20
0x1002e8e5c: ldp      x29, x30, [sp, #0x20]
0x1002e8e60: ldp      x20, x19, [sp, #0x10]
0x1002e8e64: ldp      x22, x21, [sp], #0x30
0x1002e8e68: autibsp  
0x1002e8e6c: eor      x16, x30, x30, lsl #1
0x1002e8e70: tbz      x16, #0x3e, #0x1002e8e78
0x1002e8e74: brk      #0xc471
0x1002e8e78: b        #0x10034ef5c