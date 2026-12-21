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