0x10034b8bc: adrp     x0, #0x100400000  ; page 0x100400000
0x10034b8c0: add      x0, x0, #0xcf0  ; _copy_activation_records_directory_path.onceToken+0x0
0x10034b8c4: adrp     x1, #0x1003d0000  ; page 0x1003d0000
0x10034b8c8: add      x1, x1, #0xff0  ; ___block_literal_global.57+0x0
0x10034b8cc: b        #0x10034ecdc
0x10034b8d0: adrp     x0, #0x100400000  ; page 0x100400000
0x10034b8d4: add      x0, x0, #0xd00  ; _copy_device_region_info_path.onceToken+0x0
0x10034b8d8: adrp     x1, #0x1003d1000  ; page 0x1003d1000
0x10034b8dc: add      x1, x1, #0x40  ; ___block_literal_global.83+0x0
0x10034b8e0: b        #0x10034ecdc
0x10034b8e4: adrp     x0, #0x100400000  ; page 0x100400000
0x10034b8e8: add      x0, x0, #0xd10  ; _copy_ucrt_path.onceToken+0x0
0x10034b8ec: adrp     x1, #0x1003d1000  ; page 0x1003d1000
0x10034b8f0: add      x1, x1, #0x60  ; ___block_literal_global.88+0x0
0x10034b8f4: b        #0x10034ecdc
0x10034b8f8: adrp     x0, #0x100400000  ; page 0x100400000
0x10034b8fc: add      x0, x0, #0xd20  ; _copy_dcrt_path.onceToken+0x0
0x10034b900: adrp     x1, #0x1003d1000  ; page 0x1003d1000
0x10034b904: add      x1, x1, #0x80  ; ___block_literal_global.90+0x0
0x10034b908: b        #0x10034ecdc
0x10034b90c: adrp     x0, #0x100400000  ; page 0x100400000
0x10034b910: add      x0, x0, #0xd30  ; _copy_legacy_dcrt_path.onceToken+0x0
0x10034b914: adrp     x1, #0x1003d1000  ; page 0x1003d1000
0x10034b918: add      x1, x1, #0xa0  ; ___block_literal_global.95+0x0
0x10034b91c: b        #0x10034ecdc
0x10034b920: adrp     x0, #0x100400000  ; page 0x100400000
0x10034b924: add      x0, x0, #0xd40  ; _copy_data_ark_directory_path.onceToken+0x0
0x10034b928: adrp     x1, #0x1003d1000  ; page 0x1003d1000
0x10034b92c: add      x1, x1, #0xc0  ; ___block_literal_global.100+0x0
0x10034b930: b        #0x10034ecdc
0x10034b934: adrp     x0, #0x100400000  ; page 0x100400000
0x10034b938: add      x0, x0, #0xd50  ; _copy_log_directory_path.onceToken+0x0
0x10034b93c: adrp     x1, #0x1003d1000  ; page 0x1003d1000
0x10034b940: add      x1, x1, #0xe0  ; ___block_literal_global.105+0x0
0x10034b944: b        #0x10034ecdc
0x10034b948: adrp     x0, #0x100400000  ; page 0x100400000
0x10034b94c: add      x0, x0, #0xd60  ; _copy_splunk_directory_path.onceToken+0x0
0x10034b950: adrp     x1, #0x1003d1000  ; page 0x1003d1000
0x10034b954: add      x1, x1, #0x100  ; ___block_literal_global.110+0x0
0x10034b958: b        #0x10034ecdc
0x10034b95c: pacibsp  
0x10034b960: sub      sp, sp, #0x30
0x10034b964: stp      x20, x19, [sp, #0x10]
0x10034b968: stp      x29, x30, [sp, #0x20]
0x10034b96c: add      x29, sp, #0x20
0x10034b970: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10034b974: ldr      x0, [x8, #0x200]  ; -> c@"methlist"
0x10034b978: bl       #0x100350180  ; objc_msgSend$currentHandler  ; ___getLAContextClass_block_invoke.cold.1+0x1c
0x10034b97c: mov      x29, x29
0x10034b980: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___getLAContextClass_block_invoke.cold.1+0x24
0x10034b984: mov      x19, x0
0x10034b988: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10034b98c: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x10034b990: adrp     x2, #0x1003bb000  ; page 0x1003bb000
0x10034b994: add      x2, x2, #0x14  ; c@"Class getLAContextClass(void)_block_invoke"
0x10034b998: bl       #0x100352460  ; objc_msgSend$stringWithUTF8String:  ; ___getLAContextClass_block_invoke.cold.1+0x3c
0x10034b99c: mov      x29, x29
0x10034b9a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___getLAContextClass_block_invoke.cold.1+0x44
0x10034b9a4: mov      x20, x0
0x10034b9a8: adrp     x8, #0x1003bb000  ; page 0x1003bb000
0x10034b9ac: add      x8, x8, #0xa  ; c@"LAContext"
0x10034b9b0: adrp     x3, #0x1003f1000  ; page 0x1003f1000
0x10034b9b4: add      x3, x3, #0xd28  ; cf@"identity_support.m"
0x10034b9b8: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x10034b9bc: add      x5, x5, #0x4e8  ; cf@"Unable to find class %s"
0x10034b9c0: str      x8, [sp]
0x10034b9c4: mov      x0, x19
0x10034b9c8: mov      x2, x20
0x10034b9cc: mov      w4, #0x16
0x10034b9d0: bl       #0x100350900  ; objc_msgSend$handleFailureInFunction:file:lineNumber:description:  ; ___getLAContextClass_block_invoke.cold.1+0x74
0x10034b9d4: mov      x0, x20
0x10034b9d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___getLAContextClass_block_invoke.cold.1+0x7c
0x10034b9dc: mov      x0, x19
0x10034b9e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___getLAContextClass_block_invoke.cold.1+0x84
0x10034b9e4: brk      #1
0x10034b9e8: pacibsp  
0x10034b9ec: sub      sp, sp, #0x40
0x10034b9f0: stp      x22, x21, [sp, #0x10]
0x10034b9f4: stp      x20, x19, [sp, #0x20]
0x10034b9f8: stp      x29, x30, [sp, #0x30]
0x10034b9fc: add      x29, sp, #0x30
0x10034ba00: mov      x19, x0
0x10034ba04: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10034ba08: ldr      x0, [x8, #0x200]  ; -> c@"methlist"
0x10034ba0c: bl       #0x100350180  ; objc_msgSend$currentHandler  ; ___getLAContextClass_block_invoke.cold.2+0x24
0x10034ba10: mov      x29, x29
0x10034ba14: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___getLAContextClass_block_invoke.cold.2+0x2c
0x10034ba18: mov      x20, x0
0x10034ba1c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10034ba20: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x10034ba24: adrp     x2, #0x1003bb000  ; page 0x1003bb000
0x10034ba28: add      x2, x2, #0x52  ; c@"void *LocalAuthenticationLibrary(void)"
0x10034ba2c: bl       #0x100352460  ; objc_msgSend$stringWithUTF8String:  ; ___getLAContextClass_block_invoke.cold.2+0x44
0x10034ba30: mov      x29, x29
0x10034ba34: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___getLAContextClass_block_invoke.cold.2+0x4c
0x10034ba38: mov      x21, x0
0x10034ba3c: ldr      x8, [x19]
0x10034ba40: adrp     x3, #0x1003f1000  ; page 0x1003f1000
0x10034ba44: add      x3, x3, #0xd28  ; cf@"identity_support.m"
0x10034ba48: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x10034ba4c: add      x5, x5, #0xe48  ; cf@"%s"
0x10034ba50: str      x8, [sp]
0x10034ba54: mov      x0, x20
0x10034ba58: mov      x2, x21
0x10034ba5c: mov      w4, #0x15
0x10034ba60: bl       #0x100350900  ; objc_msgSend$handleFailureInFunction:file:lineNumber:description:  ; ___getLAContextClass_block_invoke.cold.2+0x78
0x10034ba64: mov      x0, x21
0x10034ba68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___getLAContextClass_block_invoke.cold.2+0x80
0x10034ba6c: mov      x0, x20
0x10034ba70: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___getLAContextClass_block_invoke.cold.2+0x88
0x10034ba74: brk      #1
0x10034ba78: pacibsp  
0x10034ba7c: sub      sp, sp, #0x30