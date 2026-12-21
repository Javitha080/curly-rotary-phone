0x10000240c: pacibsp  
0x100002410: stp      x20, x19, [sp, #-0x20]!
0x100002414: stp      x29, x30, [sp, #0x10]
0x100002418: add      x29, sp, #0x10
0x10000241c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _isNSNumber+0x10
0x100002420: mov      x19, x0
0x100002424: cbz      x0, #0x100002454
0x100002428: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10000242c: ldr      x0, [x8, #0x240]  ; -> __mh_execute_header+0x1af
0x100002430: bl       #0x10034efdc  ; __merge_dict_cb.cold.1+0xe1c  ; _isNSNumber+0x24
0x100002434: mov      x1, x0
0x100002438: mov      x0, x19
0x10000243c: bl       #0x10034efec  ; __merge_dict_cb.cold.1+0xe2c  ; _isNSNumber+0x30
0x100002440: tbz      w0, #0, #0x100002454
0x100002444: mov      x0, x19
0x100002448: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _isNSNumber+0x3c
0x10000244c: mov      x20, x0
0x100002450: b        #0x100002458
0x100002454: mov      x20, #0
0x100002458: mov      x0, x19
0x10000245c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _isNSNumber+0x50
0x100002460: mov      x0, x20
0x100002464: ldp      x29, x30, [sp, #0x10]
0x100002468: ldp      x20, x19, [sp], #0x20
0x10000246c: autibsp  
0x100002470: eor      x16, x30, x30, lsl #1
0x100002474: tbz      x16, #0x3e, #0x10000247c
0x100002478: brk      #0xc471
0x10000247c: b        #0x10034ef5c
0x100002480: pacibsp  
0x100002484: stp      x20, x19, [sp, #-0x20]!
0x100002488: stp      x29, x30, [sp, #0x10]
0x10000248c: add      x29, sp, #0x10
0x100002490: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _isNSString+0x10
0x100002494: mov      x19, x0
0x100002498: cbz      x0, #0x1000024c8
0x10000249c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1000024a0: ldr      x0, [x8, #0x258]  ; -> c@"TEXT"
0x1000024a4: bl       #0x10034efdc  ; __merge_dict_cb.cold.1+0xe1c  ; _isNSString+0x24
0x1000024a8: mov      x1, x0
0x1000024ac: mov      x0, x19
0x1000024b0: bl       #0x10034efec  ; __merge_dict_cb.cold.1+0xe2c  ; _isNSString+0x30
0x1000024b4: tbz      w0, #0, #0x1000024c8
0x1000024b8: mov      x0, x19
0x1000024bc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _isNSString+0x3c
0x1000024c0: mov      x20, x0
0x1000024c4: b        #0x1000024cc
0x1000024c8: mov      x20, #0
0x1000024cc: mov      x0, x19
0x1000024d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _isNSString+0x50
0x1000024d4: mov      x0, x20
0x1000024d8: ldp      x29, x30, [sp, #0x10]
0x1000024dc: ldp      x20, x19, [sp], #0x20
0x1000024e0: autibsp  
0x1000024e4: eor      x16, x30, x30, lsl #1
0x1000024e8: tbz      x16, #0x3e, #0x1000024f0
0x1000024ec: brk      #0xc471
0x1000024f0: b        #0x10034ef5c