0x1002ed780: ldp      x29, x30, [sp, #0xa0]
0x1002ed784: ldp      x20, x19, [sp, #0x90]
0x1002ed788: ldp      x22, x21, [sp, #0x80]
0x1002ed78c: ldp      x24, x23, [sp, #0x70]
0x1002ed790: ldp      x26, x25, [sp, #0x60]
0x1002ed794: ldp      x28, x27, [sp, #0x50]
0x1002ed798: add      sp, sp, #0xb0
0x1002ed79c: retab    
0x1002ed7a0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed7a4: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002ed7a8: ldr      x0, [x8]  ; -> cf@"Error"
0x1002ed7ac: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0x544
0x1002ed7b0: mov      x26, x0
0x1002ed7b4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed7b8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ed7bc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ed7c0: stp      x20, x19, [sp]
0x1002ed7c4: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed7c8: add      x0, x0, #0x448  ; c@"bridge_init_server_block_invoke_2"
0x1002ed7cc: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002ed7d0: add      x5, x5, #8  ; cf@"XPC message missing key (%@) : %@"
0x1002ed7d4: mov      w1, #0x85
0x1002ed7d8: b        #0x1002ed30c
0x1002ed7dc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed7e0: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002ed7e4: ldr      x0, [x8]  ; -> cf@"Error"
0x1002ed7e8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0x580
0x1002ed7ec: mov      x26, x0
0x1002ed7f0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed7f4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ed7f8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ed7fc: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed800: add      x0, x0, #0x448  ; c@"bridge_init_server_block_invoke_2"
0x1002ed804: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002ed808: add      x5, x5, #0x28  ; cf@"Failed to create dictionary from XPC message."
0x1002ed80c: mov      w1, #0x8c
0x1002ed810: mov      x3, #-1
0x1002ed814: mov      x4, #0
0x1002ed818: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___bridge_init_server_block_invoke_2+0x5b0
0x1002ed81c: mov      x29, x29
0x1002ed820: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x5b8
0x1002ed824: mov      x20, x0
0x1002ed828: b        #0x1002ed32c
0x1002ed82c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed830: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002ed834: ldr      x0, [x8]  ; -> cf@"Error"
0x1002ed838: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0x5d0
0x1002ed83c: mov      x26, x0
0x1002ed840: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed844: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ed848: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ed84c: str      x20, [sp]
0x1002ed850: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed854: add      x0, x0, #0x448  ; c@"bridge_init_server_block_invoke_2"
0x1002ed858: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002ed85c: add      x5, x5, #0x148  ; cf@"Request missing required key: %@"
0x1002ed860: mov      w1, #0x9a
0x1002ed864: mov      x3, #-2
0x1002ed868: mov      x4, #0
0x1002ed86c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___bridge_init_server_block_invoke_2+0x604
0x1002ed870: mov      x29, x29
0x1002ed874: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x60c
0x1002ed878: mov      x20, x0
0x1002ed87c: str      xzr, [sp, #0x10]
0x1002ed880: b        #0x1002ed334
0x1002ed884: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed888: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002ed88c: ldr      x0, [x8]  ; -> cf@"Error"
0x1002ed890: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___bridge_init_server_block_invoke_2+0x628
0x1002ed894: mov      x26, x0
0x1002ed898: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ed89c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002ed8a0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002ed8a4: str      x20, [sp]
0x1002ed8a8: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002ed8ac: add      x0, x0, #0x448  ; c@"bridge_init_server_block_invoke_2"
0x1002ed8b0: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002ed8b4: add      x5, x5, #0x48  ; cf@"Invalid key: %@"
0x1002ed8b8: mov      w1, #0xa1
0x1002ed8bc: mov      x3, #-2
0x1002ed8c0: mov      x4, #0
0x1002ed8c4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___bridge_init_server_block_invoke_2+0x65c
0x1002ed8c8: mov      x29, x29
0x1002ed8cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___bridge_init_server_block_invoke_2+0x664
0x1002ed8d0: mov      x20, x0
0x1002ed8d4: b        #0x1002ed334
0x1002ed8d8: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; ___bridge_init_server_block_invoke_2+0x670
0x1002ed8dc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002ed8e0: ldr      x8, [x8, #0x510]  ; -> __mh_execute_header+0xb8
0x1002ed8e4: cbz      x8, #0x1002ed900
0x1002ed8e8: pacibsp  
0x1002ed8ec: stp      x29, x30, [sp, #-0x10]!
0x1002ed8f0: mov      x29, sp
0x1002ed8f4: bl       #0x10034e72c  ; __merge_dict_cb.cold.1+0x56c  ; _copyRTCResetCount+0x18
0x1002ed8f8: ldp      x29, x30, [sp], #0x10
0x1002ed8fc: retab    
0x1002ed900: mov      w0, #0
0x1002ed904: ret      
0x1002ed908: pacibsp  
0x1002ed90c: sub      sp, sp, #0x50
0x1002ed910: stp      x24, x23, [sp, #0x10]
0x1002ed914: stp      x22, x21, [sp, #0x20]
0x1002ed918: stp      x20, x19, [sp, #0x30]
0x1002ed91c: stp      x29, x30, [sp, #0x40]
0x1002ed920: add      x29, sp, #0x40
0x1002ed924: mov      x21, x2
0x1002ed928: mov      x20, x1
0x1002ed92c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _evaluateUCRTTrust+0x24
0x1002ed930: mov      x19, x0
0x1002ed934: mov      x0, x20
0x1002ed938: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _evaluateUCRTTrust+0x30
0x1002ed93c: mov      x20, x0
0x1002ed940: cbz      x19, #0x1002ed9c4
0x1002ed944: mov      x0, x19
0x1002ed948: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _evaluateUCRTTrust+0x40
0x1002ed94c: bl       #0x10034fae0  ; objc_msgSend$bytes  ; _evaluateUCRTTrust+0x44
0x1002ed950: mov      x22, x0
0x1002ed954: mov      x0, x19
0x1002ed958: bl       #0x1003511c0  ; objc_msgSend$length  ; _evaluateUCRTTrust+0x50
0x1002ed95c: mov      x23, x0