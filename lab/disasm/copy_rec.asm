0x100002b04: pacibsp  
0x100002b08: stp      x22, x21, [sp, #-0x30]!
0x100002b0c: stp      x20, x19, [sp, #0x10]
0x100002b10: stp      x29, x30, [sp, #0x20]
0x100002b14: add      x29, sp, #0x20
0x100002b18: bl       #0x1000024f4  ; _load_activation_records+0x0  ; _copy_activation_record+0x14
0x100002b1c: mov      x29, x29
0x100002b20: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_record+0x1c
0x100002b24: mov      x19, x0
0x100002b28: bl       #0x100350020  ; objc_msgSend$count  ; _copy_activation_record+0x24
0x100002b2c: cbz      x0, #0x100002b74
0x100002b30: mov      x0, x19
0x100002b34: bl       #0x10034f880  ; objc_msgSend$allValues  ; _copy_activation_record+0x30
0x100002b38: mov      x29, x29
0x100002b3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_record+0x38
0x100002b40: mov      x21, x0
0x100002b44: mov      x2, #0
0x100002b48: bl       #0x100351520  ; objc_msgSend$objectAtIndex:  ; _copy_activation_record+0x44
0x100002b4c: mov      x29, x29
0x100002b50: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_record+0x4c
0x100002b54: mov      x22, x0
0x100002b58: bl       #0x100351360  ; objc_msgSend$mutableCopy  ; _copy_activation_record+0x54
0x100002b5c: mov      x20, x0
0x100002b60: mov      x0, x22
0x100002b64: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_record+0x60
0x100002b68: mov      x0, x21
0x100002b6c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_record+0x68
0x100002b70: b        #0x100002b78
0x100002b74: mov      x20, #0
0x100002b78: mov      x0, x20
0x100002b7c: bl       #0x10034fda0  ; objc_msgSend$copy  ; _copy_activation_record+0x78
0x100002b80: mov      x21, x0
0x100002b84: mov      x0, x20
0x100002b88: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_record+0x84
0x100002b8c: mov      x0, x19
0x100002b90: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_record+0x8c
0x100002b94: mov      x0, x21
0x100002b98: ldp      x29, x30, [sp, #0x20]
0x100002b9c: ldp      x20, x19, [sp, #0x10]
0x100002ba0: ldp      x22, x21, [sp], #0x30
0x100002ba4: autibsp  
0x100002ba8: eor      x16, x30, x30, lsl #1
0x100002bac: tbz      x16, #0x3e, #0x100002bb4
0x100002bb0: brk      #0xc471
0x100002bb4: b        #0x10034ef5c
0x100002bb8: adrp     x8, #0x100400000  ; page 0x100400000
0x100002bbc: ldr      x8, [x8, #0xcf0]  ; -> __mh_execute_header+0x0
0x100002bc0: cmn      x8, #1
0x100002bc4: b.ne     #0x100002be0
0x100002bc8: adrp     x8, #0x100400000  ; page 0x100400000
0x100002bcc: ldr      x0, [x8, #0xce8]  ; -> __mh_execute_header+0x0
0x100002bd0: eor      x16, x30, x30, lsl #1
0x100002bd4: tbz      x16, #0x3e, #0x100002bdc
0x100002bd8: brk      #0xc471
0x100002bdc: b        #0x10034f03c
0x100002be0: pacibsp  
0x100002be4: stp      x29, x30, [sp, #-0x10]!
0x100002be8: mov      x29, sp
0x100002bec: bl       #0x10034b8bc  ; _copy_activation_records_directory_path.cold.1+0x0  ; _copy_activation_records_directory_path+0x34
0x100002bf0: ldp      x29, x30, [sp], #0x10
0x100002bf4: autibsp  
0x100002bf8: b        #0x100002bc8
0x100002bfc: cbz      x0, #0x100002c2c
0x100002c00: pacibsp  
0x100002c04: stp      x29, x30, [sp, #-0x10]!
0x100002c08: mov      x29, sp
0x100002c0c: mov      x2, x0
0x100002c10: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100002c14: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x100002c18: bl       #0x100350500  ; objc_msgSend$dictionaryWithContentsOfFile:  ; _load_dict+0x1c
0x100002c1c: mov      x29, x29
0x100002c20: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_dict+0x24
0x100002c24: ldp      x29, x30, [sp], #0x10
0x100002c28: autibsp  
0x100002c2c: eor      x16, x30, x30, lsl #1
0x100002c30: tbz      x16, #0x3e, #0x100002c38
0x100002c34: brk      #0xc471
0x100002c38: b        #0x10034ef5c
0x100002c3c: pacibsp  
0x100002c40: sub      sp, sp, #0x70
0x100002c44: stp      x29, x30, [sp, #0x60]
0x100002c48: add      x29, sp, #0x60
0x100002c4c: bl       #0x10033fb28  ; _OUTLINED_FUNCTION_12+0x0  ; __merge_dict_cb.cold.2+0x10
0x100002c50: stp      x8, x8, [sp, #0x50]
0x100002c54: mov      w9, #0x280
0x100002c58: bl       #0x10033fb68  ; _OUTLINED_FUNCTION_17+0x0  ; __merge_dict_cb.cold.2+0x1c
0x100002c5c: adrp     x1, #0x1003c3000  ; page 0x1003c3000
0x100002c60: add      x1, x1, #0x515  ; 0x1003c3515
0x100002c64: stp      x9, x8, [sp]
0x100002c68: bl       #0x10034ed9c  ; __merge_dict_cb.cold.1+0xbdc  ; __merge_dict_cb.cold.2+0x2c
0x100002c6c: ldp      x29, x30, [sp, #0x60]
0x100002c70: add      sp, sp, #0x70
0x100002c74: retab    
0x100002c78: pacibsp  
0x100002c7c: sub      sp, sp, #0x50
0x100002c80: stp      x20, x19, [sp, #0x30]
0x100002c84: stp      x29, x30, [sp, #0x40]
0x100002c88: add      x29, sp, #0x40
0x100002c8c: mov      x19, x0
0x100002c90: mov      x0, x2
0x100002c94: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]+0x1c
0x100002c98: mov      x20, x0
0x100002c9c: mov      x0, x19
0x100002ca0: bl       #0x100350100  ; objc_msgSend$creationQueue  ; -[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]+0x28
0x100002ca4: mov      x29, x29
0x100002ca8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]+0x30
0x100002cac: mov      x19, x0
0x100002cb0: add      x8, sp, #8
0x100002cb4: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x100002cb8: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x100002cbc: mov      x17, x8
0x100002cc0: movk     x17, #0x6ae1, lsl #48
0x100002cc4: pacda    x16, x17
0x100002cc8: str      x16, [sp, #8]
0x100002ccc: adrp     x9, #0x100353000  ; page 0x100353000
0x100002cd0: ldr      d0, [x9, #0x8a0]
0x100002cd4: str      d0, [sp, #0x10]
0x100002cd8: add      x8, x8, #0x10
0x100002cdc: adrp     x16, #0x100002000  ; page 0x100002000
0x100002ce0: add      x16, x16, #0xd38  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0x0
0x100002ce4: pacia    x16, x8
0x100002ce8: adrp     x8, #0x1003d2000  ; page 0x1003d2000
0x100002cec: add      x8, x8, #0x2a8  ; ___block_descriptor_40_e8_32bs_e5_v8?0l+0x0
0x100002cf0: stp      x16, x8, [sp, #0x18]
0x100002cf4: str      x20, [sp, #0x28]
0x100002cf8: mov      x0, x20
0x100002cfc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]+0x84
0x100002d00: mov      x20, x0
0x100002d04: add      x1, sp, #8
0x100002d08: mov      x0, x19
0x100002d0c: bl       #0x10034ec8c  ; __merge_dict_cb.cold.1+0xacc  ; -[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]+0x94
0x100002d10: mov      x0, x19
0x100002d14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]+0x9c
0x100002d18: ldr      x0, [sp, #0x28]
0x100002d1c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]+0xa4
0x100002d20: mov      x0, x20
0x100002d24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]+0xac
0x100002d28: ldp      x29, x30, [sp, #0x40]
0x100002d2c: ldp      x20, x19, [sp, #0x30]
0x100002d30: add      sp, sp, #0x50
0x100002d34: retab    
0x100002d38: pacibsp  
0x100002d3c: sub      sp, sp, #0x60
0x100002d40: stp      d9, d8, [sp, #0x20]
0x100002d44: stp      x22, x21, [sp, #0x30]
0x100002d48: stp      x20, x19, [sp, #0x40]
0x100002d4c: stp      x29, x30, [sp, #0x50]
0x100002d50: add      x29, sp, #0x50
0x100002d54: mov      x20, x0
0x100002d58: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100002d5c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100002d60: ldr      x8, [x8]
0x100002d64: str      x8, [sp, #0x18]
0x100002d68: str      xzr, [sp]
0x100002d6c: mov      x0, sp
0x100002d70: bl       #0x100002e8c  ; _copyMonotonicClockTimeInterval+0x0  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0x38
0x100002d74: mov      v8.16b, v0.16b
0x100002d78: ldr      x0, [sp]
0x100002d7c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0x44
0x100002d80: mov      x19, x0
0x100002d84: fcmp     d8, #0.0
0x100002d88: b.ls     #0x100002de4
0x100002d8c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100002d90: add      x8, x8, #0x8e0  ; _kMAMonotonicClockNow+0x0
0x100002d94: ldr      x8, [x8]  ; -> cf@"MonotonicClockNow"
0x100002d98: str      x8, [sp, #8]
0x100002d9c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100002da0: ldr      x0, [x8, #0x240]  ; -> __mh_execute_header+0x1af
0x100002da4: mov      v0.16b, v8.16b
0x100002da8: bl       #0x100351400  ; objc_msgSend$numberWithDouble:  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0x70
0x100002dac: mov      x29, x29
0x100002db0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0x78
0x100002db4: mov      x22, x0
0x100002db8: str      x0, [sp, #0x10]
0x100002dbc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100002dc0: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x100002dc4: add      x2, sp, #0x10
0x100002dc8: add      x3, sp, #8
0x100002dcc: mov      w4, #1
0x100002dd0: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0x98
0x100002dd4: mov      x29, x29
0x100002dd8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0xa0
0x100002ddc: mov      x21, x0
0x100002de0: b        #0x100002e24
0x100002de4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100002de8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100002dec: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100002df0: adrp     x0, #0x1003c0000  ; page 0x1003c0000
0x100002df4: add      x0, x0, #0x448  ; c@"-[MobileActivationDaemon copyMonotonicClockWithCompletionBlo"
0x100002df8: adrp     x5, #0x1003f7000  ; page 0x1003f7000
0x100002dfc: add      x5, x5, #0x4c8  ; cf@"Failed to retrieve monotonic clock interval."
0x100002e00: mov      w1, #0x279
0x100002e04: mov      x3, #-1
0x100002e08: mov      x4, x19
0x100002e0c: bl       #0x1002d7bd0  ; _createAndLogError+0x0  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0xd4
0x100002e10: mov      x29, x29
0x100002e14: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0xdc
0x100002e18: mov      x21, #0
0x100002e1c: mov      x22, x19
0x100002e20: mov      x19, x0
0x100002e24: mov      x0, x22
0x100002e28: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0xf0
0x100002e2c: ldr      x0, [x20, #0x20]
0x100002e30: cbz      x0, #0x100002e48
0x100002e34: mov      x8, x0
0x100002e38: ldr      x9, [x8, #0x10]!
0x100002e3c: mov      x1, x21
0x100002e40: mov      x2, x19
0x100002e44: blraa    x9, x8
0x100002e48: mov      x0, x21
0x100002e4c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0x114
0x100002e50: mov      x0, x19
0x100002e54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0x11c
0x100002e58: ldr      x8, [sp, #0x18]
0x100002e5c: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x100002e60: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100002e64: ldr      x9, [x9]
0x100002e68: cmp      x9, x8
0x100002e6c: b.ne     #0x100002e88
0x100002e70: ldp      x29, x30, [sp, #0x50]
0x100002e74: ldp      x20, x19, [sp, #0x40]
0x100002e78: ldp      x22, x21, [sp, #0x30]
0x100002e7c: ldp      d9, d8, [sp, #0x20]
0x100002e80: add      sp, sp, #0x60
0x100002e84: retab    
0x100002e88: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; ___64-[MobileActivationDaemon copyMonotonicClockWithCompletionBlock:]_block_invoke+0x150
0x100002e8c: pacibsp  
0x100002e90: stp      d9, d8, [sp, #-0x30]!
0x100002e94: stp      x20, x19, [sp, #0x10]
0x100002e98: stp      x29, x30, [sp, #0x20]
0x100002e9c: add      x29, sp, #0x20
0x100002ea0: mov      x19, x0
0x100002ea4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100002ea8: ldr      x8, [x8, #0x508]  ; -> __mh_execute_header+0xb7
0x100002eac: cbz      x8, #0x100002ecc
0x100002eb0: bl       #0x10034e71c  ; __merge_dict_cb.cold.1+0x55c  ; _copyMonotonicClockTimeInterval+0x24
0x100002eb4: fcmp     d0, #0.0
0x100002eb8: b.ls     #0x100002ecc
0x100002ebc: mov      v8.16b, v0.16b
0x100002ec0: mov      x0, #0
0x100002ec4: cbnz     x19, #0x100002f08
0x100002ec8: b        #0x100002f18
0x100002ecc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100002ed0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100002ed4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100002ed8: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x100002edc: add      x0, x0, #0x559  ; c@"copyMonotonicClockTimeInterval"
0x100002ee0: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x100002ee4: add      x5, x5, #0xc8  ; cf@"Failed to query monotonic clock time."
0x100002ee8: mov      w1, #0x4e
0x100002eec: mov      x3, #-1
0x100002ef0: mov      x4, #0
0x100002ef4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _copyMonotonicClockTimeInterval+0x68
0x100002ef8: mov      x29, x29
0x100002efc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copyMonotonicClockTimeInterval+0x70