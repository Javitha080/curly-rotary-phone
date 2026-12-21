0x10031259c: adrp     x8, #0x100400000  ; page 0x100400000
0x1003125a0: ldr      x8, [x8, #0xd40]  ; -> __mh_execute_header+0x0
0x1003125a4: cmn      x8, #1
0x1003125a8: b.ne     #0x1003125c4
0x1003125ac: adrp     x8, #0x100400000  ; page 0x100400000
0x1003125b0: ldr      x0, [x8, #0xd38]  ; -> __mh_execute_header+0x0
0x1003125b4: eor      x16, x30, x30, lsl #1
0x1003125b8: tbz      x16, #0x3e, #0x1003125c0
0x1003125bc: brk      #0xc471
0x1003125c0: b        #0x10034f03c
0x1003125c4: pacibsp  
0x1003125c8: stp      x29, x30, [sp, #-0x10]!
0x1003125cc: mov      x29, sp
0x1003125d0: bl       #0x10034b920  ; _copy_data_ark_directory_path.cold.1+0x0  ; _copy_data_ark_directory_path+0x34
0x1003125d4: ldp      x29, x30, [sp], #0x10
0x1003125d8: autibsp  
0x1003125dc: b        #0x1003125ac
0x1003125e0: pacibsp  
0x1003125e4: stp      x20, x19, [sp, #-0x20]!
0x1003125e8: stp      x29, x30, [sp, #0x10]
0x1003125ec: add      x29, sp, #0x10
0x1003125f0: bl       #0x100311710  ; _copy_system_container_path+0x0  ; ___copy_data_ark_directory_path_block_invoke+0x10
0x1003125f4: mov      x29, x29
0x1003125f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_data_ark_directory_path_block_invoke+0x18
0x1003125fc: mov      x19, x0
0x100312600: cbz      x0, #0x100312630
0x100312604: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x100312608: add      x2, x2, #0x988  ; cf@"Library/internal"
0x10031260c: mov      x0, x19
0x100312610: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___copy_data_ark_directory_path_block_invoke+0x30
0x100312614: mov      x29, x29
0x100312618: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_data_ark_directory_path_block_invoke+0x38
0x10031261c: adrp     x9, #0x100400000  ; page 0x100400000
0x100312620: ldr      x8, [x9, #0xd38]  ; -> __mh_execute_header+0x0
0x100312624: str      x0, [x9, #0xd38]
0x100312628: mov      x0, x8
0x10031262c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_data_ark_directory_path_block_invoke+0x4c
0x100312630: mov      x0, x19
0x100312634: ldp      x29, x30, [sp, #0x10]
0x100312638: ldp      x20, x19, [sp], #0x20
0x10031263c: autibsp  
0x100312640: eor      x16, x30, x30, lsl #1
0x100312644: tbz      x16, #0x3e, #0x10031264c
0x100312648: brk      #0xc471
0x10031264c: b        #0x10034f00c
0x100312650: adrp     x8, #0x100400000  ; page 0x100400000
0x100312654: ldr      x8, [x8, #0xd50]  ; -> __mh_execute_header+0x0
0x100312658: cmn      x8, #1
0x10031265c: b.ne     #0x100312678
0x100312660: adrp     x8, #0x100400000  ; page 0x100400000
0x100312664: ldr      x0, [x8, #0xd48]  ; -> __mh_execute_header+0x0
0x100312668: eor      x16, x30, x30, lsl #1
0x10031266c: tbz      x16, #0x3e, #0x100312674
0x100312670: brk      #0xc471
0x100312674: b        #0x10034f03c
0x100312678: pacibsp  
0x10031267c: stp      x29, x30, [sp, #-0x10]!
0x100312680: mov      x29, sp
0x100312684: bl       #0x10034b934  ; _copy_log_directory_path.cold.1+0x0  ; _copy_log_directory_path+0x34
0x100312688: ldp      x29, x30, [sp], #0x10
0x10031268c: autibsp  
0x100312690: b        #0x100312660
0x100312694: adrp     x8, #0x100400000  ; page 0x100400000
0x100312698: ldr      x0, [x8, #0xd48]  ; -> __mh_execute_header+0x0
0x10031269c: adrp     x9, #0x1003ec000  ; page 0x1003ec000
0x1003126a0: add      x9, x9, #0x528  ; cf@"/private/var/mobile/Library/Logs/mobileactivationd"
0x1003126a4: str      x9, [x8, #0xd48]
0x1003126a8: b        #0x10034f00c
0x1003126ac: adrp     x8, #0x100400000  ; page 0x100400000
0x1003126b0: ldr      x8, [x8, #0xd60]  ; -> __mh_execute_header+0x0
0x1003126b4: cmn      x8, #1
0x1003126b8: b.ne     #0x1003126d4
0x1003126bc: adrp     x8, #0x100400000  ; page 0x100400000
0x1003126c0: ldr      x0, [x8, #0xd58]  ; -> __mh_execute_header+0x0
0x1003126c4: eor      x16, x30, x30, lsl #1
0x1003126c8: tbz      x16, #0x3e, #0x1003126d0
0x1003126cc: brk      #0xc471
0x1003126d0: b        #0x10034f03c
0x1003126d4: pacibsp  
0x1003126d8: stp      x29, x30, [sp, #-0x10]!
0x1003126dc: mov      x29, sp
0x1003126e0: bl       #0x10034b948  ; _copy_splunk_directory_path.cold.1+0x0  ; _copy_splunk_directory_path+0x34
0x1003126e4: ldp      x29, x30, [sp], #0x10
0x1003126e8: autibsp  
0x1003126ec: b        #0x1003126bc
0x1003126f0: pacibsp  
0x1003126f4: stp      x20, x19, [sp, #-0x20]!
0x1003126f8: stp      x29, x30, [sp, #0x10]
0x1003126fc: add      x29, sp, #0x10
0x100312700: bl       #0x100311710  ; _copy_system_container_path+0x0  ; ___copy_splunk_directory_path_block_invoke+0x10
0x100312704: mov      x29, x29
0x100312708: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_splunk_directory_path_block_invoke+0x18
0x10031270c: mov      x19, x0
0x100312710: cbz      x0, #0x100312740
0x100312714: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x100312718: add      x2, x2, #0x9a8  ; cf@"Library/splunk"
0x10031271c: mov      x0, x19
0x100312720: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___copy_splunk_directory_path_block_invoke+0x30
0x100312724: mov      x29, x29
0x100312728: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_splunk_directory_path_block_invoke+0x38
0x10031272c: adrp     x9, #0x100400000  ; page 0x100400000
0x100312730: ldr      x8, [x9, #0xd58]  ; -> __mh_execute_header+0x0
0x100312734: str      x0, [x9, #0xd58]
0x100312738: mov      x0, x8
0x10031273c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___copy_splunk_directory_path_block_invoke+0x4c
0x100312740: mov      x0, x19
0x100312744: ldp      x29, x30, [sp, #0x10]
0x100312748: ldp      x20, x19, [sp], #0x20
0x10031274c: autibsp  
0x100312750: eor      x16, x30, x30, lsl #1
0x100312754: tbz      x16, #0x3e, #0x10031275c
0x100312758: brk      #0xc471
0x10031275c: b        #0x10034f00c