0x1002fccd0: pacibsp  
0x1002fccd4: stp      x20, x19, [sp, #-0x20]!
0x1002fccd8: stp      x29, x30, [sp, #0x10]
0x1002fccdc: add      x29, sp, #0x10
0x1002fcce0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcce4: add      x8, x8, #0x668  ; c@"hD?"
0x1002fcce8: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x1002fccec: mov      x1, #0
0x1002fccf0: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _is_temporal_activation+0x20
0x1002fccf4: mov      x29, x29
0x1002fccf8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_temporal_activation+0x28
0x1002fccfc: mov      x19, x0
0x1002fcd00: bl       #0x100002480  ; _isNSString+0x0  ; _is_temporal_activation+0x30
0x1002fcd04: mov      x29, x29
0x1002fcd08: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_temporal_activation+0x38
0x1002fcd0c: mov      x20, x0
0x1002fcd10: mov      x0, x19
0x1002fcd14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_temporal_activation+0x44
0x1002fcd18: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcd1c: add      x8, x8, #0x350  ; _kMAActivationStateFactoryActivated+0x0
0x1002fcd20: ldr      x2, [x8]  ; -> cf@"FactoryActivated"
0x1002fcd24: mov      x0, x20
0x1002fcd28: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _is_temporal_activation+0x58
0x1002fcd2c: mov      x19, x0
0x1002fcd30: mov      x0, x20
0x1002fcd34: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_temporal_activation+0x64
0x1002fcd38: mov      x0, x19
0x1002fcd3c: ldp      x29, x30, [sp, #0x10]
0x1002fcd40: ldp      x20, x19, [sp], #0x20
0x1002fcd44: retab    
0x1002fcd48: mov      w0, #1
0x1002fcd4c: ret      
0x1002fcd50: pacibsp  
0x1002fcd54: sub      sp, sp, #0x50
0x1002fcd58: stp      x22, x21, [sp, #0x20]
0x1002fcd5c: stp      x20, x19, [sp, #0x30]
0x1002fcd60: stp      x29, x30, [sp, #0x40]
0x1002fcd64: add      x29, sp, #0x40
0x1002fcd68: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _delete_an_item+0x18
0x1002fcd6c: mov      x19, x0
0x1002fcd70: adrp     x22, #0x1003fb000  ; page 0x1003fb000
0x1002fcd74: ldr      x0, [x22, #0x220]  ; -> c@"list"
0x1002fcd78: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _delete_an_item+0x28
0x1002fcd7c: mov      x29, x29
0x1002fcd80: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _delete_an_item+0x30
0x1002fcd84: mov      x20, x0
0x1002fcd88: mov      x2, x19
0x1002fcd8c: bl       #0x100350680  ; objc_msgSend$fileExistsAtPath:  ; _delete_an_item+0x3c
0x1002fcd90: mov      x21, x0
0x1002fcd94: mov      x0, x20
0x1002fcd98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0x48
0x1002fcd9c: cbz      w21, #0x1002fce14
0x1002fcda0: ldr      x0, [x22, #0x220]  ; -> c@"list"
0x1002fcda4: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _delete_an_item+0x54
0x1002fcda8: mov      x29, x29
0x1002fcdac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _delete_an_item+0x5c
0x1002fcdb0: mov      x21, x0
0x1002fcdb4: str      xzr, [sp, #0x18]
0x1002fcdb8: add      x3, sp, #0x18
0x1002fcdbc: mov      x2, x19
0x1002fcdc0: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _delete_an_item+0x70
0x1002fcdc4: mov      x22, x0
0x1002fcdc8: ldr      x0, [sp, #0x18]
0x1002fcdcc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _delete_an_item+0x7c
0x1002fcdd0: mov      x20, x0
0x1002fcdd4: mov      x0, x21
0x1002fcdd8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0x88
0x1002fcddc: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x1002fcde0: add      x0, x0, #0x121  ; c@"delete_an_item"
0x1002fcde4: tbz      w22, #0, #0x1002fcdf8
0x1002fcde8: str      x19, [sp]
0x1002fcdec: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x1002fcdf0: add      x2, x2, #0x108  ; cf@"Successfully deleted %@"
0x1002fcdf4: b        #0x1002fce04
0x1002fcdf8: stp      x19, x20, [sp]
0x1002fcdfc: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002fce00: add      x2, x2, #0x8a8  ; cf@"Failed to delete %@: %@"
0x1002fce04: mov      w1, #0
0x1002fce08: bl       #0x1002d7aec  ; _maLog+0x0  ; _delete_an_item+0xb8
0x1002fce0c: mov      x0, x20
0x1002fce10: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0xc0
0x1002fce14: mov      x0, x19
0x1002fce18: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0xc8
0x1002fce1c: ldp      x29, x30, [sp, #0x40]
0x1002fce20: ldp      x20, x19, [sp, #0x30]
0x1002fce24: ldp      x22, x21, [sp, #0x20]
0x1002fce28: add      sp, sp, #0x50
0x1002fce2c: retab    