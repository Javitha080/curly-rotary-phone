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