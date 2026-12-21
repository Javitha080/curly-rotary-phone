0x100311cb4: pacibsp  
0x100311cb8: sub      sp, sp, #0xf0
0x100311cbc: stp      x26, x25, [sp, #0xa0]
0x100311cc0: stp      x24, x23, [sp, #0xb0]
0x100311cc4: stp      x22, x21, [sp, #0xc0]
0x100311cc8: stp      x20, x19, [sp, #0xd0]
0x100311ccc: stp      x29, x30, [sp, #0xe0]
0x100311cd0: add      x29, sp, #0xe0
0x100311cd4: mov      x20, x1
0x100311cd8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _copy_activation_records_directory_path_for_mount_path+0x24
0x100311cdc: mov      x19, x0
0x100311ce0: add      x8, sp, #0x70
0x100311ce4: stp      xzr, x8, [sp, #0x70]
0x100311ce8: adrp     x9, #0x100353000  ; page 0x100353000
0x100311cec: ldr      d0, [x9, #0x8c8]
0x100311cf0: str      d0, [sp, #0x80]
0x100311cf4: add      x9, x8, #0x18
0x100311cf8: adrp     x16, #0x100312000  ; page 0x100312000
0x100311cfc: add      x16, x16, #0xa4  ; ___Block_byref_object_copy_+0x0
0x100311d00: pacia    x16, x9
0x100311d04: str      x16, [sp, #0x88]
0x100311d08: add      x8, x8, #0x20
0x100311d0c: adrp     x16, #0x100006000  ; page 0x100006000
0x100311d10: add      x16, x16, #0x560  ; ___Block_byref_object_dispose_+0x0
0x100311d14: pacia    x16, x8
0x100311d18: stp      x16, xzr, [sp, #0x90]
0x100311d1c: add      x8, sp, #0x40
0x100311d20: stp      xzr, x8, [sp, #0x40]
0x100311d24: str      d0, [sp, #0x50]
0x100311d28: add      x9, x8, #0x18
0x100311d2c: adrp     x16, #0x100312000  ; page 0x100312000
0x100311d30: add      x16, x16, #0xa4  ; ___Block_byref_object_copy_+0x0
0x100311d34: pacia    x16, x9
0x100311d38: str      x16, [sp, #0x58]
0x100311d3c: add      x8, x8, #0x20
0x100311d40: adrp     x16, #0x100006000  ; page 0x100006000
0x100311d44: add      x16, x16, #0x560  ; ___Block_byref_object_dispose_+0x0
0x100311d48: pacia    x16, x8
0x100311d4c: stp      x16, xzr, [sp, #0x60]
0x100311d50: bl       #0x100002480  ; _isNSString+0x0  ; _copy_activation_records_directory_path_for_mount_path+0x9c
0x100311d54: mov      x29, x29
0x100311d58: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copy_activation_records_directory_path_for_mount_path+0xa4
0x100311d5c: mov      x21, x0
0x100311d60: cbz      x0, #0x100311e6c
0x100311d64: mov      x0, x19
0x100311d68: bl       #0x1003511c0  ; objc_msgSend$length  ; _copy_activation_records_directory_path_for_mount_path+0xb4
0x100311d6c: mov      x22, x0
0x100311d70: mov      x0, x21
0x100311d74: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _copy_activation_records_directory_path_for_mount_path+0xc0
0x100311d78: cbz      x22, #0x100311e6c
0x100311d7c: bl       #0x10034ebdc  ; __merge_dict_cb.cold.1+0xa1c  ; _copy_activation_records_directory_path_for_mount_path+0xc8
0x100311d80: mov      x21, x0
0x100311d84: cbz      x0, #0x100311f3c
0x100311d88: mov      x0, x21
0x100311d8c: mov      w1, #0xc
0x100311d90: bl       #0x10034ebfc  ; __merge_dict_cb.cold.1+0xa3c  ; _copy_activation_records_directory_path_for_mount_path+0xdc
0x100311d94: mov      x0, x19
0x100311d98: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _copy_activation_records_directory_path_for_mount_path+0xe4
0x100311d9c: bl       #0x1003506c0  ; objc_msgSend$fileSystemRepresentation  ; _copy_activation_records_directory_path_for_mount_path+0xe8
0x100311da0: mov      w1, #1
0x100311da4: mov      x2, x21
0x100311da8: bl       #0x10034ec0c  ; __merge_dict_cb.cold.1+0xa4c  ; _copy_activation_records_directory_path_for_mount_path+0xf4
0x100311dac: mov      x22, x0
0x100311db0: cbz      x0, #0x100311f50
0x100311db4: mov      x0, x22
0x100311db8: mov      w1, #0x1100000
0x100311dbc: bl       #0x10034f0cc  ; __merge_dict_cb.cold.1+0xf0c  ; _copy_activation_records_directory_path_for_mount_path+0x108
0x100311dc0: mov      x24, x0
0x100311dc4: tbnz     w0, #0x1f, #0x100311f90
0x100311dc8: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x100311dcc: add      x0, x0, #0x9cf  ; c@"com.apple.mobileactivationd.containerEnumeration"
0x100311dd0: mov      x1, #0
0x100311dd4: bl       #0x10034ecfc  ; __merge_dict_cb.cold.1+0xb3c  ; _copy_activation_records_directory_path_for_mount_path+0x120
0x100311dd8: mov      x23, x0
0x100311ddc: add      x8, sp, #0x10
0x100311de0: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x100311de4: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x100311de8: mov      x17, x8
0x100311dec: movk     x17, #0x6ae1, lsl #48
0x100311df0: pacda    x16, x17
0x100311df4: str      x16, [sp, #0x10]
0x100311df8: adrp     x9, #0x100353000  ; page 0x100353000
0x100311dfc: ldr      d0, [x9, #0x8a0]
0x100311e00: str      d0, [sp, #0x18]
0x100311e04: add      x8, x8, #0x10
0x100311e08: adrp     x16, #0x100312000  ; page 0x100312000
0x100311e0c: add      x16, x16, #0xb4  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x0
0x100311e10: pacia    x16, x8
0x100311e14: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100311e18: add      x8, x8, #0x10  ; ___block_descriptor_48_e8_32r40r_e63_B24?0r^{container_object_s=}8r^{container_error_extended_s=}16l+0x0
0x100311e1c: stp      x16, x8, [sp, #0x20]
0x100311e20: add      x8, sp, #0x40
0x100311e24: add      x9, sp, #0x70
0x100311e28: stp      x8, x9, [sp, #0x30]
0x100311e2c: add      x3, sp, #0x10
0x100311e30: mov      x0, x24
0x100311e34: mov      x1, x23
0x100311e38: mov      x2, x21
0x100311e3c: bl       #0x10034ec1c  ; __merge_dict_cb.cold.1+0xa5c  ; _copy_activation_records_directory_path_for_mount_path+0x188