0x1002e55c0: pacibsp  
0x1002e55c4: stp      x28, x27, [sp, #-0x60]!
0x1002e55c8: stp      x26, x25, [sp, #0x10]
0x1002e55cc: stp      x24, x23, [sp, #0x20]
0x1002e55d0: stp      x22, x21, [sp, #0x30]
0x1002e55d4: stp      x20, x19, [sp, #0x40]
0x1002e55d8: stp      x29, x30, [sp, #0x50]
0x1002e55dc: add      x29, sp, #0x50
0x1002e55e0: sub      sp, sp, #0x2e0
0x1002e55e4: str      x1, [sp, #0x30]
0x1002e55e8: mov      x20, x0
0x1002e55ec: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e55f0: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002e55f4: ldr      x8, [x8]
0x1002e55f8: stur     x8, [x29, #-0x60]
0x1002e55fc: stp      xzr, xzr, [x29, #-0x90]
0x1002e5600: sub      x8, x29, #0xb8
0x1002e5604: stp      xzr, x8, [x29, #-0xb8]
0x1002e5608: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e560c: ldr      d0, [x9, #0x8c8]
0x1002e5610: stur     d0, [x29, #-0xa8]
0x1002e5614: add      x9, x8, #0x18
0x1002e5618: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e561c: add      x16, x16, #0x538  ; ___Block_byref_object_copy_+0x0
0x1002e5620: pacia    x16, x9
0x1002e5624: stur     x16, [x29, #-0xa0]
0x1002e5628: add      x8, x8, #0x20
0x1002e562c: adrp     x16, #0x100006000  ; page 0x100006000
0x1002e5630: add      x16, x16, #0x538  ; ___Block_byref_object_dispose_+0x0
0x1002e5634: pacia    x16, x8
0x1002e5638: stur     x16, [x29, #-0x98]
0x1002e563c: sub      x8, x29, #0xe8
0x1002e5640: stp      xzr, x8, [x29, #-0xe8]
0x1002e5644: stur     d0, [x29, #-0xd8]
0x1002e5648: add      x9, x8, #0x18
0x1002e564c: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e5650: add      x16, x16, #0x538  ; ___Block_byref_object_copy_+0x0
0x1002e5654: pacia    x16, x9
0x1002e5658: stur     x16, [x29, #-0xd0]
0x1002e565c: add      x8, x8, #0x20
0x1002e5660: adrp     x16, #0x100006000  ; page 0x100006000
0x1002e5664: add      x16, x16, #0x538  ; ___Block_byref_object_dispose_+0x0
0x1002e5668: pacia    x16, x8
0x1002e566c: stp      x16, xzr, [x29, #-0xc8]
0x1002e5670: cbz      x2, #0x1002e56d8
0x1002e5674: mov      x19, x2
0x1002e5678: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002e567c: add      x2, x2, #0xe8  ; cf@"ClientName"
0x1002e5680: mov      x0, x19
0x1002e5684: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0xc4
0x1002e5688: mov      x29, x29
0x1002e568c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xcc
0x1002e5690: mov      x21, x0
0x1002e5694: bl       #0x100002480  ; _isNSString+0x0  ; ___init_lockdown_server_block_invoke+0xd4
0x1002e5698: mov      x29, x29
0x1002e569c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xdc
0x1002e56a0: cmp      x0, #0
0x1002e56a4: cset     w22, eq
0x1002e56a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0xe8
0x1002e56ac: mov      x0, x21
0x1002e56b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0xf0
0x1002e56b4: tbnz     w22, #0, #0x1002e56d8
0x1002e56b8: adrp     x1, #0x1003ee000  ; page 0x1003ee000
0x1002e56bc: add      x1, x1, #0xe8  ; cf@"ClientName"
0x1002e56c0: mov      x0, x19
0x1002e56c4: bl       #0x10034e23c  ; __merge_dict_cb.cold.1+0x7c  ; ___init_lockdown_server_block_invoke+0x104
0x1002e56c8: mov      x29, x29
0x1002e56cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x10c
0x1002e56d0: mov      x19, x0
0x1002e56d4: b        #0x1002e56e0
0x1002e56d8: adrp     x19, #0x1003ee000  ; page 0x1003ee000
0x1002e56dc: add      x19, x19, #0xc8  ; cf@"unknown"
0x1002e56e0: ldr      x0, [x20, #0x20]
0x1002e56e4: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___init_lockdown_server_block_invoke+0x124
0x1002e56e8: mov      x29, x29
0x1002e56ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x12c
0x1002e56f0: mov      x21, x0
0x1002e56f4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e56f8: add      x8, x8, #0x830  ; c@"HK?"
0x1002e56fc: ldr      x2, [x8]  ; -> cf@"HostProcessName"
0x1002e5700: mov      x1, #0
0x1002e5704: str      x2, [sp, #0x10]
0x1002e5708: mov      x3, x19
0x1002e570c: mov      w4, #0
0x1002e5710: bl       #0x1002e1788  ; _data_ark_set+0x0  ; ___init_lockdown_server_block_invoke+0x150
0x1002e5714: mov      x0, x21
0x1002e5718: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x158
0x1002e571c: sub      x1, x29, #0x88
0x1002e5720: ldr      x0, [sp, #0x30]
0x1002e5724: bl       #0x10034ee2c  ; __merge_dict_cb.cold.1+0xc6c  ; ___init_lockdown_server_block_invoke+0x164
0x1002e5728: ldr      x8, [x20, #0x28]
0x1002e572c: ldr      x8, [x8, #8]  ; -> cf@"BlockInvalidSession"
0x1002e5730: str      w0, [x8, #0x18]
0x1002e5734: ldr      x8, [x20, #0x28]
0x1002e5738: ldr      x8, [x8, #8]  ; -> __mh_execute_header+0x7c8
0x1002e573c: ldr      w8, [x8, #0x18]
0x1002e5740: cbz      w8, #0x1002e58d8
0x1002e5744: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5748: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e574c: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e5750: ldur     x8, [x29, #-0xe0]
0x1002e5754: add      x0, x8, #0x28
0x1002e5758: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0x198
0x1002e575c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5760: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e5764: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e5768: ldr      x8, [x20, #0x28]
0x1002e576c: ldr      x8, [x8, #8]  ; -> cf@"com.apple.MobileActivation.ServerErrorDomain"
0x1002e5770: ldr      w8, [x8, #0x18]  ; -> c@"GEZERO"
0x1002e5774: str      x8, [sp]
0x1002e5778: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e577c: add      x0, x0, #0x299  ; c@"init_lockdown_server_block_invoke"
0x1002e5780: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e5784: add      x5, x5, #0x108  ; cf@"Failed to receive request from host: 0x%08x"
0x1002e5788: mov      w1, #0x6c
0x1002e578c: mov      x3, #-1
0x1002e5790: mov      x4, #0
0x1002e5794: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0x1d4
0x1002e5798: mov      x29, x29
0x1002e579c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x1dc
0x1002e57a0: mov      x26, #0
0x1002e57a4: mov      x27, #0
0x1002e57a8: mov      x28, #0
0x1002e57ac: mov      x23, #0
0x1002e57b0: stp      xzr, xzr, [sp, #0x18]
0x1002e57b4: mov      x25, #0
0x1002e57b8: str      xzr, [sp, #0x28]
0x1002e57bc: mov      x24, x25
0x1002e57c0: ldur     x8, [x29, #-0xb0]
0x1002e57c4: ldr      x25, [x8, #0x28]
0x1002e57c8: str      x0, [x8, #0x28]
0x1002e57cc: mov      x0, x25
0x1002e57d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x210
0x1002e57d4: ldur     x8, [x29, #-0xe0]
0x1002e57d8: ldr      x2, [x8, #0x28]
0x1002e57dc: ldur     x8, [x29, #-0xb0]
0x1002e57e0: ldr      x3, [x8, #0x28]
0x1002e57e4: ldr      x0, [sp, #0x30]
0x1002e57e8: mov      x1, x19
0x1002e57ec: bl       #0x1002e5240  ; _reply_and_disconnect+0x0  ; ___init_lockdown_server_block_invoke+0x22c
0x1002e57f0: mov      x22, #0
0x1002e57f4: mov      x21, #0
0x1002e57f8: ldr      x0, [x20, #0x20]
0x1002e57fc: bl       #0x1003501c0  ; objc_msgSend$dark  ; ___init_lockdown_server_block_invoke+0x23c
0x1002e5800: mov      x29, x29
0x1002e5804: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x244
0x1002e5808: mov      x20, x0
0x1002e580c: mov      x1, #0
0x1002e5810: ldr      x2, [sp, #0x10]
0x1002e5814: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; ___init_lockdown_server_block_invoke+0x254
0x1002e5818: mov      x0, x20
0x1002e581c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x25c
0x1002e5820: sub      x0, x29, #0xe8
0x1002e5824: mov      w1, #8
0x1002e5828: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___init_lockdown_server_block_invoke+0x268
0x1002e582c: ldur     x0, [x29, #-0xc0]
0x1002e5830: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x270
0x1002e5834: sub      x0, x29, #0xb8
0x1002e5838: mov      w1, #8
0x1002e583c: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___init_lockdown_server_block_invoke+0x27c
0x1002e5840: ldur     x0, [x29, #-0x90]
0x1002e5844: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x284
0x1002e5848: mov      x0, x24
0x1002e584c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x28c
0x1002e5850: ldr      x0, [sp, #0x18]
0x1002e5854: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x294
0x1002e5858: mov      x0, x22
0x1002e585c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x29c
0x1002e5860: mov      x0, x23
0x1002e5864: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x2a4
0x1002e5868: mov      x0, x28
0x1002e586c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x2ac
0x1002e5870: mov      x0, x27
0x1002e5874: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x2b4
0x1002e5878: mov      x0, x21
0x1002e587c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x2bc
0x1002e5880: mov      x0, x26
0x1002e5884: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x2c4
0x1002e5888: mov      x0, x19
0x1002e588c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x2cc
0x1002e5890: ldr      x0, [sp, #0x28]
0x1002e5894: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x2d4
0x1002e5898: ldr      x0, [sp, #0x20]
0x1002e589c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x2dc
0x1002e58a0: ldur     x8, [x29, #-0x60]
0x1002e58a4: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002e58a8: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002e58ac: ldr      x9, [x9]
0x1002e58b0: cmp      x9, x8
0x1002e58b4: b.ne     #0x1002e6508
0x1002e58b8: add      sp, sp, #0x2e0
0x1002e58bc: ldp      x29, x30, [sp, #0x50]
0x1002e58c0: ldp      x20, x19, [sp, #0x40]
0x1002e58c4: ldp      x22, x21, [sp, #0x30]
0x1002e58c8: ldp      x24, x23, [sp, #0x20]
0x1002e58cc: ldp      x26, x25, [sp, #0x10]
0x1002e58d0: ldp      x28, x27, [sp], #0x60
0x1002e58d4: retab    
0x1002e58d8: ldur     x0, [x29, #-0x88]
0x1002e58dc: str      x0, [sp, #0x20]
0x1002e58e0: bl       #0x10033a108  ; _isNSDictionary+0x0  ; ___init_lockdown_server_block_invoke+0x320
0x1002e58e4: mov      x29, x29
0x1002e58e8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x328
0x1002e58ec: cmp      x0, #0
0x1002e58f0: cset     w21, eq
0x1002e58f4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x334
0x1002e58f8: cbnz     w21, #0x1002e59f8
0x1002e58fc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5900: add      x8, x8, #0x550  ; c@"H@?"
0x1002e5904: ldr      x21, [x8]  ; -> cf@"Command"
0x1002e5908: ldr      x0, [sp, #0x20]
0x1002e590c: mov      x2, x21
0x1002e5910: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x350
0x1002e5914: mov      x29, x29
0x1002e5918: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x358
0x1002e591c: str      x0, [sp, #0x28]
0x1002e5920: ldr      x0, [sp, #0x28]
0x1002e5924: bl       #0x100002480  ; _isNSString+0x0  ; ___init_lockdown_server_block_invoke+0x364
0x1002e5928: mov      x29, x29
0x1002e592c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x36c
0x1002e5930: cmp      x0, #0
0x1002e5934: cset     w22, eq
0x1002e5938: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x378
0x1002e593c: cbnz     w22, #0x1002e5a5c
0x1002e5940: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5944: add      x8, x8, #0x428  ; _kMAHostOptions+0x0
0x1002e5948: ldr      x21, [x8]  ; -> cf@"Options"
0x1002e594c: ldr      x0, [sp, #0x20]
0x1002e5950: mov      x2, x21
0x1002e5954: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x394
0x1002e5958: mov      x29, x29
0x1002e595c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x39c
0x1002e5960: str      x0, [sp, #0x18]
0x1002e5964: ldr      x0, [sp, #0x18]
0x1002e5968: cbz      x0, #0x1002e5ac4
0x1002e596c: bl       #0x10033a108  ; _isNSDictionary+0x0  ; ___init_lockdown_server_block_invoke+0x3ac
0x1002e5970: mov      x29, x29
0x1002e5974: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x3b4
0x1002e5978: cmp      x0, #0
0x1002e597c: cset     w22, eq
0x1002e5980: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x3c0
0x1002e5984: tbnz     w22, #0, #0x1002e5c98
0x1002e5988: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e598c: add      x8, x8, #0x438  ; c@"(<?"
0x1002e5990: ldr      x21, [x8]  ; -> cf@"FactoryActivation"
0x1002e5994: ldr      x0, [sp, #0x18]
0x1002e5998: mov      x2, x21
0x1002e599c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x3dc
0x1002e59a0: mov      x29, x29
0x1002e59a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x3e4
0x1002e59a8: mov      x22, x0
0x1002e59ac: bl       #0x10000240c  ; _isNSNumber+0x0  ; ___init_lockdown_server_block_invoke+0x3ec
0x1002e59b0: mov      x29, x29
0x1002e59b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x3f4
0x1002e59b8: mov      x23, x0
0x1002e59bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x3fc
0x1002e59c0: mov      x0, x22
0x1002e59c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x404
0x1002e59c8: cbz      x23, #0x1002e5ac4
0x1002e59cc: ldr      x0, [sp, #0x18]
0x1002e59d0: mov      x2, x21
0x1002e59d4: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x414
0x1002e59d8: mov      x29, x29
0x1002e59dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x41c
0x1002e59e0: mov      x22, x0
0x1002e59e4: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; ___init_lockdown_server_block_invoke+0x424
0x1002e59e8: mov      x21, x0
0x1002e59ec: mov      x0, x22
0x1002e59f0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x430
0x1002e59f4: b        #0x1002e5ac8
0x1002e59f8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e59fc: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e5a00: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e5a04: ldur     x8, [x29, #-0xe0]
0x1002e5a08: add      x0, x8, #0x28
0x1002e5a0c: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0x44c
0x1002e5a10: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5a14: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e5a18: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e5a1c: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e5a20: add      x0, x0, #0x299  ; c@"init_lockdown_server_block_invoke"
0x1002e5a24: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e5a28: add      x5, x5, #0x128  ; cf@"Invalid request."
0x1002e5a2c: mov      w1, #0x73
0x1002e5a30: mov      x3, #-2
0x1002e5a34: mov      x4, #0
0x1002e5a38: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0x478
0x1002e5a3c: mov      x29, x29
0x1002e5a40: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x480
0x1002e5a44: mov      x26, #0
0x1002e5a48: mov      x27, #0
0x1002e5a4c: mov      x28, #0
0x1002e5a50: mov      x23, #0
0x1002e5a54: str      xzr, [sp, #0x18]
0x1002e5a58: b        #0x1002e57b4
0x1002e5a5c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5a60: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e5a64: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e5a68: ldur     x8, [x29, #-0xe0]
0x1002e5a6c: add      x0, x8, #0x28
0x1002e5a70: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0x4b0
0x1002e5a74: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5a78: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e5a7c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"