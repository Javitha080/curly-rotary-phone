0x1003120b4: pacibsp  
0x1003120b8: sub      sp, sp, #0x50
0x1003120bc: stp      x24, x23, [sp, #0x10]
0x1003120c0: stp      x22, x21, [sp, #0x20]
0x1003120c4: stp      x20, x19, [sp, #0x30]
0x1003120c8: stp      x29, x30, [sp, #0x40]
0x1003120cc: add      x29, sp, #0x40
0x1003120d0: mov      x19, x0
0x1003120d4: cmp      x1, #0
0x1003120d8: cset     w24, eq
0x1003120dc: cbz      x1, #0x10031211c
0x1003120e0: mov      x21, x1
0x1003120e4: mov      x0, x1
0x1003120e8: bl       #0x10034ebbc  ; __merge_dict_cb.cold.1+0x9fc  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x34
0x1003120ec: cbz      x0, #0x100312114
0x1003120f0: mov      x20, x0
0x1003120f4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003120f8: add      x8, x8, #0xc68  ; _kMAApplicationID+0x0
0x1003120fc: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd"
0x100312100: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x4c
0x100312104: mov      x1, x0
0x100312108: mov      x0, x20
0x10031210c: bl       #0x10034f24c  ; __merge_dict_cb.cold.1+0x108c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x58
0x100312110: cbz      w0, #0x1003121e0
0x100312114: mov      w0, #1
0x100312118: b        #0x100312220
0x10031211c: mov      x20, x2
0x100312120: mov      w0, #1
0x100312124: cbz      x2, #0x100312220
0x100312128: ldr      x8, [x19, #0x20]
0x10031212c: ldr      x8, [x8, #8]  ; -> cf@"com.apple.mobileactivationd.collection"
0x100312130: ldr      x8, [x8, #0x28]  ; -> __mh_execute_header+0x7c8
0x100312134: cbnz     x8, #0x100312220
0x100312138: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10031213c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100312140: ldr      x22, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100312144: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100312148: ldr      x21, [x8, #0x218]  ; -> c@"hlist"
0x10031214c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100312150: ldr      x8, [x8, #0x1e8]  ; -> c@"jc_methlist"
0x100312154: ldr      x23, [x8]
0x100312158: mov      x0, x20
0x10031215c: bl       #0x10034ebac  ; __merge_dict_cb.cold.1+0x9ec  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xa8
0x100312160: sxtw     x3, w0
0x100312164: mov      x0, x21
0x100312168: mov      x2, x23
0x10031216c: mov      x4, #0
0x100312170: bl       #0x100350640  ; objc_msgSend$errorWithDomain:code:userInfo:  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xbc
0x100312174: mov      x29, x29
0x100312178: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xc4
0x10031217c: mov      x21, x0
0x100312180: mov      x0, x20
0x100312184: bl       #0x10034eb9c  ; __merge_dict_cb.cold.1+0x9dc  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xd0
0x100312188: mov      x23, x0
0x10031218c: mov      x0, x20
0x100312190: bl       #0x10034eb8c  ; __merge_dict_cb.cold.1+0x9cc  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0xdc
0x100312194: stp      x23, x0, [sp]
0x100312198: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x10031219c: add      x0, x0, #0xa00  ; c@"copy_activation_records_directory_path_for_mount_path_block_"
0x1003121a0: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x1003121a4: add      x5, x5, #0x8e8  ; cf@"Failed to enumerate the container at %s: %s"
0x1003121a8: mov      w1, #0x116
0x1003121ac: mov      x2, x22
0x1003121b0: mov      x3, #-1
0x1003121b4: mov      x4, x21
0x1003121b8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x104
0x1003121bc: mov      x29, x29
0x1003121c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x10c
0x1003121c4: ldr      x8, [x19, #0x20]
0x1003121c8: ldr      x9, [x8, #8]
0x1003121cc: ldr      x8, [x9, #0x28]
0x1003121d0: str      x0, [x9, #0x28]
0x1003121d4: mov      x0, x8
0x1003121d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x124
0x1003121dc: b        #0x100312214
0x1003121e0: mov      x0, x21
0x1003121e4: bl       #0x10034ebcc  ; __merge_dict_cb.cold.1+0xa0c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x130
0x1003121e8: cbz      x0, #0x100312114
0x1003121ec: mov      x2, x0
0x1003121f0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003121f4: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x1003121f8: bl       #0x100352460  ; objc_msgSend$stringWithUTF8String:  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x144
0x1003121fc: mov      x29, x29
0x100312200: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x14c
0x100312204: ldr      x8, [x19, #0x28]
0x100312208: ldr      x8, [x8, #8]  ; -> __mh_execute_header+0x16c
0x10031220c: ldr      x21, [x8, #0x28]  ; -> __mh_execute_header+0x0
0x100312210: str      x0, [x8, #0x28]
0x100312214: mov      x0, x21
0x100312218: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_activation_records_directory_path_for_mount_path_block_invoke+0x164
0x10031221c: mov      x0, x24
0x100312220: ldp      x29, x30, [sp, #0x40]
0x100312224: ldp      x20, x19, [sp, #0x30]
0x100312228: ldp      x22, x21, [sp, #0x20]
0x10031222c: ldp      x24, x23, [sp, #0x10]
0x100312230: add      sp, sp, #0x50
0x100312234: retab    
0x100312238: pacibsp  
0x10031223c: stp      x20, x19, [sp, #-0x20]!
0x100312240: stp      x29, x30, [sp, #0x10]
0x100312244: add      x29, sp, #0x10
0x100312248: mov      x19, x1
0x10031224c: mov      x20, x0
0x100312250: ldr      x1, [x1, #0x20]
0x100312254: add      x0, x0, #0x20
0x100312258: mov      w2, #8
0x10031225c: bl       #0x10034e74c  ; __merge_dict_cb.cold.1+0x58c  ; ___copy_helper_block_e8_32r40r+0x24
0x100312260: ldr      x1, [x19, #0x28]  ; -> __mh_execute_header+0x7c8
0x100312264: add      x0, x20, #0x28
0x100312268: mov      w2, #8
0x10031226c: ldp      x29, x30, [sp, #0x10]
0x100312270: ldp      x20, x19, [sp], #0x20
0x100312274: autibsp  
0x100312278: eor      x16, x30, x30, lsl #1
0x10031227c: tbz      x16, #0x3e, #0x100312284
0x100312280: brk      #0xc471
0x100312284: b        #0x10034e74c
0x100312288: pacibsp  
0x10031228c: stp      x20, x19, [sp, #-0x20]!
0x100312290: stp      x29, x30, [sp, #0x10]
0x100312294: add      x29, sp, #0x10
0x100312298: mov      x19, x0
0x10031229c: ldr      x0, [x0, #0x28]
0x1003122a0: mov      w1, #8
0x1003122a4: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___destroy_helper_block_e8_32r40r+0x1c
0x1003122a8: ldr      x0, [x19, #0x20]
0x1003122ac: mov      w1, #8
0x1003122b0: ldp      x29, x30, [sp, #0x10]
0x1003122b4: ldp      x20, x19, [sp], #0x20
0x1003122b8: autibsp  
0x1003122bc: eor      x16, x30, x30, lsl #1