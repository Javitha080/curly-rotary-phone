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