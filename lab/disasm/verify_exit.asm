0x1002fd45c: mov      x21, #0
0x1002fd460: adrp     x25, #0x1003d1000  ; page 0x1003d1000
0x1002fd464: add      x25, x25, #0x668  ; c@"hD?"
0x1002fd468: cbz      x22, #0x1002fd498
0x1002fd46c: stp      x21, x21, [sp, #0x50]
0x1002fd470: stp      x21, x21, [sp, #0xa0]
0x1002fd474: mov      x27, x21
0x1002fd478: mov      x23, x21
0x1002fd47c: mov      x28, x21
0x1002fd480: mov      x26, x21
0x1002fd484: mov      x20, x21
0x1002fd488: mov      x24, x21
0x1002fd48c: stp      x21, x21, [sp, #0x80]
0x1002fd490: str      x21, [sp, #0x90]
0x1002fd494: b        #0x1002fd7b0
0x1002fd498: mov      w27, #1
0x1002fd49c: ldr      x24, [sp, #0xb8]
0x1002fd4a0: stur     x21, [x29, #-0xb0]
0x1002fd4a4: sub      x1, x29, #0xb0
0x1002fd4a8: mov      x0, x24
0x1002fd4ac: bl       #0x100323e34  ; _extract_account_token+0x0  ; _handle_activate+0x67c
0x1002fd4b0: mov      x29, x29
0x1002fd4b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x684
0x1002fd4b8: mov      x19, x0
0x1002fd4bc: ldur     x0, [x29, #-0xb0]
0x1002fd4c0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x690
0x1002fd4c4: mov      x20, x0
0x1002fd4c8: mov      x0, x21
0x1002fd4cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x69c
0x1002fd4d0: cbz      x19, #0x1002fd744
0x1002fd4d4: ldr      x0, [sp, #0x60]
0x1002fd4d8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x6a8
0x1002fd4dc: str      x0, [sp, #0x30]
0x1002fd4e0: mov      x0, x24
0x1002fd4e4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0x6b4
0x1002fd4e8: mov      x23, x0
0x1002fd4ec: str      x0, [sp, #0xb8]
0x1002fd4f0: str      x19, [sp, #0xa8]
0x1002fd4f4: str      w27, [sp, #0x4c]
0x1002fd4f8: cbz      x0, #0x1002fd958
0x1002fd4fc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fd500: add      x8, x8, #0xa78  ; c@"(T?"
0x1002fd504: ldr      x26, [x8]  ; -> cf@"RegulatoryImages"
0x1002fd508: mov      x0, x23
0x1002fd50c: mov      x2, x26
0x1002fd510: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _handle_activate+0x6e0
0x1002fd514: mov      x29, x29
0x1002fd518: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x6e8
0x1002fd51c: mov      x22, x0
0x1002fd520: bl       #0x10033a17c  ; _isNSArray+0x0  ; _handle_activate+0x6f0
0x1002fd524: mov      x29, x29
0x1002fd528: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0x6f8
0x1002fd52c: mov      x21, x0
0x1002fd530: mov      x0, x22
0x1002fd534: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0x704
0x1002fd538: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fd53c: add      x8, x8, #0xc40  ; _kMARegulatoryImagesRequestInfo+0x0