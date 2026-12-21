0x1002e1930: pacibsp  
0x1002e1934: stp      x26, x25, [sp, #-0x50]!
0x1002e1938: stp      x24, x23, [sp, #0x10]
0x1002e193c: stp      x22, x21, [sp, #0x20]
0x1002e1940: stp      x20, x19, [sp, #0x30]
0x1002e1944: stp      x29, x30, [sp, #0x40]
0x1002e1948: add      x29, sp, #0x40
0x1002e194c: mov      x20, x0
0x1002e1950: ldr      x0, [x0, #0x20]
0x1002e1954: bl       #0x1003515e0  ; objc_msgSend$path  ; ___data_ark_set_block_invoke+0x24
0x1002e1958: mov      x29, x29
0x1002e195c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x2c
0x1002e1960: mov      x21, x0
0x1002e1964: bl       #0x100002bfc  ; _load_dict+0x0  ; ___data_ark_set_block_invoke+0x34
0x1002e1968: mov      x29, x29
0x1002e196c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x3c
0x1002e1970: mov      x19, x0
0x1002e1974: mov      x0, x21
0x1002e1978: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_set_block_invoke+0x48
0x1002e197c: ldr      x8, [x20, #0x28]
0x1002e1980: cbz      x8, #0x1002e1a2c
0x1002e1984: ldr      x0, [x20, #0x20]
0x1002e1988: bl       #0x100352320  ; objc_msgSend$store  ; ___data_ark_set_block_invoke+0x58
0x1002e198c: mov      x29, x29
0x1002e1990: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x60
0x1002e1994: mov      x21, x0
0x1002e1998: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_set_block_invoke+0x68
0x1002e199c: cbz      x21, #0x1002e1c94
0x1002e19a0: cbnz     x19, #0x1002e19b4
0x1002e19a4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e19a8: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x1002e19ac: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; ___data_ark_set_block_invoke+0x7c
0x1002e19b0: mov      x19, x0
0x1002e19b4: ldp      x0, x1, [x20, #0x30]
0x1002e19b8: bl       #0x100001bb0  ; __create_mapkey+0x0  ; ___data_ark_set_block_invoke+0x88
0x1002e19bc: mov      x29, x29
0x1002e19c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x90
0x1002e19c4: mov      x21, x0
0x1002e19c8: ldr      x0, [x20, #0x30]
0x1002e19cc: mov      x1, #0
0x1002e19d0: bl       #0x100001bb0  ; __create_mapkey+0x0  ; ___data_ark_set_block_invoke+0xa0
0x1002e19d4: mov      x29, x29
0x1002e19d8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0xa8
0x1002e19dc: mov      x22, x0
0x1002e19e0: ldr      x0, [x20, #0x20]
0x1002e19e4: bl       #0x100352320  ; objc_msgSend$store  ; ___data_ark_set_block_invoke+0xb4
0x1002e19e8: mov      x29, x29
0x1002e19ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0xbc
0x1002e19f0: mov      x24, x0
0x1002e19f4: mov      x2, x21
0x1002e19f8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___data_ark_set_block_invoke+0xc8
0x1002e19fc: mov      x29, x29
0x1002e1a00: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0xd0
0x1002e1a04: mov      x23, x0
0x1002e1a08: mov      x0, x24
0x1002e1a0c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_set_block_invoke+0xdc
0x1002e1a10: cbz      x23, #0x1002e1a48
0x1002e1a14: ldr      x2, [x20, #0x28]
0x1002e1a18: mov      x0, x23
0x1002e1a1c: bl       #0x100350e40  ; objc_msgSend$isEqual:  ; ___data_ark_set_block_invoke+0xec
0x1002e1a20: tbz      w0, #0, #0x1002e1a48
0x1002e1a24: mov      w26, #0
0x1002e1a28: b        #0x1002e1a4c
0x1002e1a2c: adrp     x0, #0x1003b5000  ; page 0x1003b5000
0x1002e1a30: add      x0, x0, #0x9c4  ; c@"data_ark_set_block_invoke"
0x1002e1a34: adrp     x2, #0x1003ed000  ; page 0x1003ed000
0x1002e1a38: add      x2, x2, #0x968  ; cf@"invalid value"
0x1002e1a3c: mov      w1, #0
0x1002e1a40: bl       #0x1002d7aec  ; _maLog+0x0  ; ___data_ark_set_block_invoke+0x110
0x1002e1a44: b        #0x1002e1c94
0x1002e1a48: mov      w26, #1
0x1002e1a4c: ldp      x0, x24, [x20, #0x20]
0x1002e1a50: bl       #0x100352320  ; objc_msgSend$store  ; ___data_ark_set_block_invoke+0x120
0x1002e1a54: mov      x29, x29
0x1002e1a58: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x128
0x1002e1a5c: mov      x25, x0
0x1002e1a60: mov      x2, x24
0x1002e1a64: mov      x3, x21
0x1002e1a68: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; ___data_ark_set_block_invoke+0x138
0x1002e1a6c: mov      x0, x25
0x1002e1a70: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_set_block_invoke+0x140
0x1002e1a74: ldrb     w8, [x20, #0x48]
0x1002e1a78: tbnz     w8, #0, #0x1002e1aa8
0x1002e1a7c: mov      x0, x19
0x1002e1a80: mov      x2, x21
0x1002e1a84: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; ___data_ark_set_block_invoke+0x154
0x1002e1a88: mov      x29, x29
0x1002e1a8c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x15c
0x1002e1a90: mov      x24, x0
0x1002e1a94: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_set_block_invoke+0x164
0x1002e1a98: cbz      x24, #0x1002e1ae0
0x1002e1a9c: ldrb     w8, [x20, #0x48]
0x1002e1aa0: cmp      w8, #1
0x1002e1aa4: b.ne     #0x1002e1b94
0x1002e1aa8: ldr      x2, [x20, #0x28]
0x1002e1aac: mov      x0, x19
0x1002e1ab0: mov      x3, x21
0x1002e1ab4: bl       #0x100351e80  ; objc_msgSend$setObject:forKey:  ; ___data_ark_set_block_invoke+0x184
0x1002e1ab8: ldr      x0, [x20, #0x20]
0x1002e1abc: bl       #0x1003515e0  ; objc_msgSend$path  ; ___data_ark_set_block_invoke+0x18c
0x1002e1ac0: mov      x29, x29
0x1002e1ac4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x194
0x1002e1ac8: mov      x24, x0
0x1002e1acc: mov      x1, x19
0x1002e1ad0: mov      x2, #0
0x1002e1ad4: bl       #0x10033a62c  ; _store_dict+0x0  ; ___data_ark_set_block_invoke+0x1a4
0x1002e1ad8: mov      x0, x24
0x1002e1adc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_set_block_invoke+0x1ac
0x1002e1ae0: cbz      w26, #0x1002e1bb0
0x1002e1ae4: ldr      x0, [x20, #0x20]
0x1002e1ae8: bl       #0x10034fb20  ; objc_msgSend$change_notifications  ; ___data_ark_set_block_invoke+0x1b8
0x1002e1aec: mov      x29, x29
0x1002e1af0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x1c0
0x1002e1af4: mov      x24, x0
0x1002e1af8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_set_block_invoke+0x1c8
0x1002e1afc: cbz      x24, #0x1002e1bb0
0x1002e1b00: ldr      x0, [x20, #0x20]
0x1002e1b04: bl       #0x10034fb20  ; objc_msgSend$change_notifications  ; ___data_ark_set_block_invoke+0x1d4
0x1002e1b08: mov      x29, x29
0x1002e1b0c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x1dc
0x1002e1b10: mov      x25, x0
0x1002e1b14: mov      x2, x21
0x1002e1b18: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___data_ark_set_block_invoke+0x1e8
0x1002e1b1c: mov      x29, x29
0x1002e1b20: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___data_ark_set_block_invoke+0x1f0
0x1002e1b24: mov      x24, x0
0x1002e1b28: mov      x0, x25
0x1002e1b2c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___data_ark_set_block_invoke+0x1fc