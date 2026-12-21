0x100312454: adrp     x8, #0x100400000  ; page 0x100400000
0x100312458: ldr      x8, [x8, #0xd20]  ; -> __mh_execute_header+0x0
0x10031245c: cmn      x8, #1
0x100312460: b.ne     #0x10031247c
0x100312464: adrp     x8, #0x100400000  ; page 0x100400000
0x100312468: ldr      x0, [x8, #0xd18]  ; -> __mh_execute_header+0x0
0x10031246c: eor      x16, x30, x30, lsl #1
0x100312470: tbz      x16, #0x3e, #0x100312478
0x100312474: brk      #0xc471
0x100312478: b        #0x10034f03c
0x10031247c: pacibsp  
0x100312480: stp      x29, x30, [sp, #-0x10]!
0x100312484: mov      x29, sp
0x100312488: bl       #0x10034b8f8  ; _copy_dcrt_path.cold.1+0x0  ; _copy_dcrt_path+0x34
0x10031248c: ldp      x29, x30, [sp], #0x10
0x100312490: autibsp  
0x100312494: b        #0x100312464
0x100312498: pacibsp  
0x10031249c: stp      x29, x30, [sp, #-0x10]!
0x1003124a0: mov      x29, sp
0x1003124a4: adrp     x0, #0x1003f1000  ; page 0x1003f1000
0x1003124a8: add      x0, x0, #0x668  ; cf@"/private/var/hardware/MobileActivation"
0x1003124ac: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x1003124b0: add      x2, x2, #0x948  ; cf@"dcrt"
0x1003124b4: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; ___copy_dcrt_path_block_invoke+0x1c
0x1003124b8: mov      x29, x29
0x1003124bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___copy_dcrt_path_block_invoke+0x24
0x1003124c0: adrp     x9, #0x100400000  ; page 0x100400000
0x1003124c4: ldr      x8, [x9, #0xd18]  ; -> __mh_execute_header+0x0
0x1003124c8: str      x0, [x9, #0xd18]
0x1003124cc: mov      x0, x8
0x1003124d0: ldp      x29, x30, [sp], #0x10
0x1003124d4: autibsp  
0x1003124d8: eor      x16, x30, x30, lsl #1
0x1003124dc: tbz      x16, #0x3e, #0x1003124e4
0x1003124e0: brk      #0xc471
0x1003124e4: b        #0x10034f00c
0x1003124e8: adrp     x8, #0x100400000  ; page 0x100400000
0x1003124ec: ldr      x8, [x8, #0xd30]  ; -> __mh_execute_header+0x0
0x1003124f0: cmn      x8, #1
0x1003124f4: b.ne     #0x100312510
0x1003124f8: adrp     x8, #0x100400000  ; page 0x100400000
0x1003124fc: ldr      x0, [x8, #0xd28]  ; -> __mh_execute_header+0x0
0x100312500: eor      x16, x30, x30, lsl #1
0x100312504: tbz      x16, #0x3e, #0x10031250c
0x100312508: brk      #0xc471
0x10031250c: b        #0x10034f03c
0x100312510: pacibsp  
0x100312514: stp      x29, x30, [sp, #-0x10]!
0x100312518: mov      x29, sp
0x10031251c: bl       #0x10034b90c  ; _copy_legacy_dcrt_path.cold.1+0x0  ; _copy_legacy_dcrt_path+0x34
0x100312520: ldp      x29, x30, [sp], #0x10
0x100312524: autibsp  
0x100312528: b        #0x1003124f8
0x10031252c: pacibsp  