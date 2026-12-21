0x1002e6548: pacibsp  
0x1002e654c: stp      x22, x21, [sp, #-0x30]!
0x1002e6550: stp      x20, x19, [sp, #0x10]
0x1002e6554: stp      x29, x30, [sp, #0x20]
0x1002e6558: add      x29, sp, #0x20
0x1002e655c: mov      x20, x2
0x1002e6560: mov      x21, x0
0x1002e6564: mov      x0, x1
0x1002e6568: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke_2+0x20
0x1002e656c: mov      x19, x0
0x1002e6570: mov      x0, x20
0x1002e6574: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke_2+0x2c
0x1002e6578: mov      x20, x0
0x1002e657c: ldr      x8, [x21, #0x28]
0x1002e6580: ldr      x8, [x8, #8]
0x1002e6584: cbz      x19, #0x1002e65ac
0x1002e6588: cbnz     x20, #0x1002e65ac
0x1002e658c: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x1002e6590: add      x9, x9, #0x648  ; _kMAValueKey+0x0
0x1002e6594: ldr      x1, [x9]  ; -> cf@"Value"
0x1002e6598: add      x0, x8, #0x28
0x1002e659c: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke_2+0x54
0x1002e65a0: mov      x0, x19
0x1002e65a4: bl       #0x10034fda0  ; objc_msgSend$copy  ; ___init_lockdown_server_block_invoke_2+0x5c
0x1002e65a8: b        #0x1002e65f4
0x1002e65ac: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x1002e65b0: add      x9, x9, #0x640  ; _kErrorKey+0x0
0x1002e65b4: ldr      x1, [x9]  ; -> cf@"Error"
0x1002e65b8: add      x0, x8, #0x28
0x1002e65bc: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke_2+0x74
0x1002e65c0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e65c4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e65c8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e65cc: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e65d0: add      x0, x0, #0x354  ; c@"init_lockdown_server_block_invoke_2"
0x1002e65d4: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e65d8: add      x5, x5, #0x1a8  ; cf@"Failed to retrieve activation info."
0x1002e65dc: mov      w1, #0x97
0x1002e65e0: mov      x3, #-2
0x1002e65e4: mov      x4, x20
0x1002e65e8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke_2+0xa0
0x1002e65ec: mov      x29, x29
0x1002e65f0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke_2+0xa8
0x1002e65f4: ldr      x8, [x21, #0x30]
0x1002e65f8: ldr      x9, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x1002e65fc: ldr      x8, [x9, #0x28]  ; -> __mh_execute_header+0x7c8
0x1002e6600: str      x0, [x9, #0x28]
0x1002e6604: mov      x0, x8
0x1002e6608: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke_2+0xc0
0x1002e660c: ldp      x1, x8, [x21, #0x20]
0x1002e6610: ldr      x8, [x8, #8]
0x1002e6614: ldr      x2, [x8, #0x28]
0x1002e6618: ldp      x8, x0, [x21, #0x30]
0x1002e661c: ldr      x8, [x8, #8]
0x1002e6620: ldr      x3, [x8, #0x28]
0x1002e6624: bl       #0x1002e5240  ; _reply_and_disconnect+0x0  ; ___init_lockdown_server_block_invoke_2+0xdc
0x1002e6628: mov      x0, x20
0x1002e662c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke_2+0xe4
0x1002e6630: mov      x0, x19
0x1002e6634: ldp      x29, x30, [sp, #0x20]
0x1002e6638: ldp      x20, x19, [sp, #0x10]
0x1002e663c: ldp      x22, x21, [sp], #0x30
0x1002e6640: autibsp  
0x1002e6644: eor      x16, x30, x30, lsl #1
0x1002e6648: tbz      x16, #0x3e, #0x1002e6650
0x1002e664c: brk      #0xc471
0x1002e6650: b        #0x10034f00c
0x1002e6654: pacibsp  
0x1002e6658: stp      x20, x19, [sp, #-0x20]!
0x1002e665c: stp      x29, x30, [sp, #0x10]
0x1002e6660: add      x29, sp, #0x10
0x1002e6664: mov      x19, x1
0x1002e6668: mov      x20, x0
0x1002e666c: ldr      x0, [x1, #0x20]
0x1002e6670: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40r48r+0x1c
0x1002e6674: ldr      x1, [x19, #0x28]
0x1002e6678: add      x0, x20, #0x28
0x1002e667c: mov      w2, #8
0x1002e6680: bl       #0x10034e74c  ; __merge_dict_cb.cold.1+0x58c  ; ___copy_helper_block_e8_32s40r48r+0x2c
0x1002e6684: ldr      x1, [x19, #0x30]
0x1002e6688: add      x0, x20, #0x30
0x1002e668c: mov      w2, #8
0x1002e6690: ldp      x29, x30, [sp, #0x10]
0x1002e6694: ldp      x20, x19, [sp], #0x20
0x1002e6698: autibsp  
0x1002e669c: eor      x16, x30, x30, lsl #1
0x1002e66a0: tbz      x16, #0x3e, #0x1002e66a8
0x1002e66a4: brk      #0xc471
0x1002e66a8: b        #0x10034e74c
0x1002e66ac: pacibsp  
0x1002e66b0: stp      x20, x19, [sp, #-0x20]!
0x1002e66b4: stp      x29, x30, [sp, #0x10]
0x1002e66b8: add      x29, sp, #0x10
0x1002e66bc: mov      x19, x0
0x1002e66c0: ldr      x0, [x0, #0x30]
0x1002e66c4: mov      w1, #8
0x1002e66c8: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___destroy_helper_block_e8_32s40r48r+0x1c
0x1002e66cc: ldr      x0, [x19, #0x28]
0x1002e66d0: mov      w1, #8
0x1002e66d4: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___destroy_helper_block_e8_32s40r48r+0x28
0x1002e66d8: ldr      x0, [x19, #0x20]
0x1002e66dc: ldp      x29, x30, [sp, #0x10]
0x1002e66e0: ldp      x20, x19, [sp], #0x20
0x1002e66e4: autibsp  
0x1002e66e8: eor      x16, x30, x30, lsl #1
0x1002e66ec: tbz      x16, #0x3e, #0x1002e66f4
0x1002e66f0: brk      #0xc471
0x1002e66f4: b        #0x10034f00c
0x1002e66f8: pacibsp  
0x1002e66fc: stp      x22, x21, [sp, #-0x30]!
0x1002e6700: stp      x20, x19, [sp, #0x10]
0x1002e6704: stp      x29, x30, [sp, #0x20]
0x1002e6708: add      x29, sp, #0x20
0x1002e670c: mov      x20, x2
0x1002e6710: mov      x21, x0
0x1002e6714: mov      x0, x1
0x1002e6718: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke.40+0x20
0x1002e671c: mov      x19, x0
0x1002e6720: mov      x0, x20
0x1002e6724: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke.40+0x2c
0x1002e6728: mov      x20, x0
0x1002e672c: ldr      x8, [x21, #0x28]
0x1002e6730: ldr      x8, [x8, #8]
0x1002e6734: cbz      x19, #0x1002e675c
0x1002e6738: cbnz     x20, #0x1002e675c
0x1002e673c: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x1002e6740: add      x9, x9, #0x648  ; _kMAValueKey+0x0
0x1002e6744: ldr      x1, [x9]  ; -> cf@"Value"
0x1002e6748: add      x0, x8, #0x28
0x1002e674c: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke.40+0x54
0x1002e6750: mov      x0, x19
0x1002e6754: bl       #0x10034fda0  ; objc_msgSend$copy  ; ___init_lockdown_server_block_invoke.40+0x5c
0x1002e6758: b        #0x1002e67a4
0x1002e675c: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x1002e6760: add      x9, x9, #0x640  ; _kErrorKey+0x0
0x1002e6764: ldr      x1, [x9]  ; -> cf@"Error"
0x1002e6768: add      x0, x8, #0x28
0x1002e676c: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke.40+0x74
0x1002e6770: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6774: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e6778: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e677c: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e6780: add      x0, x0, #0x299  ; c@"init_lockdown_server_block_invoke"
0x1002e6784: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e6788: add      x5, x5, #0x1a8  ; cf@"Failed to retrieve activation info."
0x1002e678c: mov      w1, #0xa7
0x1002e6790: mov      x3, #-2
0x1002e6794: mov      x4, x20
0x1002e6798: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke.40+0xa0
0x1002e679c: mov      x29, x29
0x1002e67a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke.40+0xa8
0x1002e67a4: ldr      x8, [x21, #0x30]
0x1002e67a8: ldr      x9, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x1002e67ac: ldr      x8, [x9, #0x28]  ; -> __mh_execute_header+0x7c8
0x1002e67b0: str      x0, [x9, #0x28]
0x1002e67b4: mov      x0, x8
0x1002e67b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke.40+0xc0
0x1002e67bc: ldp      x1, x8, [x21, #0x20]
0x1002e67c0: ldr      x8, [x8, #8]
0x1002e67c4: ldr      x2, [x8, #0x28]
0x1002e67c8: ldp      x8, x0, [x21, #0x30]
0x1002e67cc: ldr      x8, [x8, #8]
0x1002e67d0: ldr      x3, [x8, #0x28]
0x1002e67d4: bl       #0x1002e5240  ; _reply_and_disconnect+0x0  ; ___init_lockdown_server_block_invoke.40+0xdc
0x1002e67d8: mov      x0, x20
0x1002e67dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke.40+0xe4
0x1002e67e0: mov      x0, x19
0x1002e67e4: ldp      x29, x30, [sp, #0x20]
0x1002e67e8: ldp      x20, x19, [sp, #0x10]
0x1002e67ec: ldp      x22, x21, [sp], #0x30
0x1002e67f0: autibsp  
0x1002e67f4: eor      x16, x30, x30, lsl #1
0x1002e67f8: tbz      x16, #0x3e, #0x1002e6800
0x1002e67fc: brk      #0xc471
0x1002e6800: b        #0x10034f00c
0x1002e6804: pacibsp  
0x1002e6808: stp      x22, x21, [sp, #-0x30]!
0x1002e680c: stp      x20, x19, [sp, #0x10]
0x1002e6810: stp      x29, x30, [sp, #0x20]
0x1002e6814: add      x29, sp, #0x20
0x1002e6818: mov      x19, x0
0x1002e681c: cbz      x2, #0x1002e68a0
0x1002e6820: mov      x20, x2
0x1002e6824: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6828: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e682c: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e6830: ldr      x8, [x19, #0x28]
0x1002e6834: ldr      x8, [x8, #8]  ; -> cf@"Value"
0x1002e6838: add      x0, x8, #0x28  ; 0x1003f4410
0x1002e683c: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke_3+0x38
0x1002e6840: mov      x0, x20
0x1002e6844: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke_3+0x40
0x1002e6848: mov      x20, x0
0x1002e684c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6850: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e6854: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e6858: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e685c: add      x0, x0, #0x422  ; c@"init_lockdown_server_block_invoke_3"
0x1002e6860: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e6864: add      x5, x5, #0x228  ; cf@"Failed to activate device."
0x1002e6868: mov      w1, #0xe6
0x1002e686c: mov      x3, #-1
0x1002e6870: mov      x4, x20
0x1002e6874: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke_3+0x70
0x1002e6878: mov      x29, x29
0x1002e687c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke_3+0x78
0x1002e6880: mov      x21, x0
0x1002e6884: mov      x0, x20
0x1002e6888: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke_3+0x84
0x1002e688c: ldr      x8, [x19, #0x30]
0x1002e6890: ldr      x8, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x1002e6894: ldr      x0, [x8, #0x28]  ; -> __mh_execute_header+0x7c8
0x1002e6898: str      x21, [x8, #0x28]
0x1002e689c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke_3+0x98
0x1002e68a0: ldp      x1, x8, [x19, #0x20]
0x1002e68a4: ldr      x8, [x8, #8]
0x1002e68a8: ldr      x2, [x8, #0x28]
0x1002e68ac: ldp      x8, x0, [x19, #0x30]
0x1002e68b0: ldr      x8, [x8, #8]
0x1002e68b4: ldr      x3, [x8, #0x28]
0x1002e68b8: ldp      x29, x30, [sp, #0x20]
0x1002e68bc: ldp      x20, x19, [sp, #0x10]
0x1002e68c0: ldp      x22, x21, [sp], #0x30
0x1002e68c4: autibsp  
0x1002e68c8: eor      x16, x30, x30, lsl #1
0x1002e68cc: tbz      x16, #0x3e, #0x1002e68d4
0x1002e68d0: brk      #0xc471
0x1002e68d4: b        #0x1002e5240
0x1002e68d8: pacibsp  
0x1002e68dc: stp      x22, x21, [sp, #-0x30]!