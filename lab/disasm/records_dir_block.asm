0x100311c44: pacibsp  
0x100311c48: stp      x20, x19, [sp, #-0x20]!
0x100311c4c: stp      x29, x30, [sp, #0x10]
0x100311c50: add      x29, sp, #0x10
0x100311c54: bl       #0x100311710  ; _copy_system_container_path+0x0  ; ___copy_activation_records_directory_path_block_invoke+0x10
0x100311c58: mov      x29, x29
0x100311c5c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_activation_records_directory_path_block_invoke+0x18
0x100311c60: mov      x19, x0
0x100311c64: cbz      x0, #0x100311c94
0x100311c68: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x100311c6c: add      x2, x2, #0x848  ; cf@"Library/activation_records"
0x100311c70: mov      x0, x19
0x100311c74: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___copy_activation_records_directory_path_block_invoke+0x30
0x100311c78: mov      x29, x29
0x100311c7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_activation_records_directory_path_block_invoke+0x38
0x100311c80: adrp     x9, #0x100400000  ; page 0x100400000
0x100311c84: ldr      x8, [x9, #0xce8]  ; -> __mh_execute_header+0x0
0x100311c88: str      x0, [x9, #0xce8]
0x100311c8c: mov      x0, x8
0x100311c90: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_activation_records_directory_path_block_invoke+0x4c
0x100311c94: mov      x0, x19
0x100311c98: ldp      x29, x30, [sp, #0x10]
0x100311c9c: ldp      x20, x19, [sp], #0x20
0x100311ca0: autibsp  
0x100311ca4: eor      x16, x30, x30, lsl #1
0x100311ca8: tbz      x16, #0x3e, #0x100311cb0
0x100311cac: brk      #0xc471
0x100311cb0: b        #0x10034f00c