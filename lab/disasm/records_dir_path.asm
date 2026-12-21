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