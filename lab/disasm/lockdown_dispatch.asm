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
0x1002e5a80: str      x21, [sp]
0x1002e5a84: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e5a88: add      x0, x0, #0x299  ; c@"init_lockdown_server_block_invoke"
0x1002e5a8c: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e5a90: add      x5, x5, #0x148  ; cf@"Request missing required key: %@"
0x1002e5a94: mov      w1, #0x7a
0x1002e5a98: mov      x3, #-2
0x1002e5a9c: mov      x4, #0
0x1002e5aa0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0x4e0
0x1002e5aa4: mov      x29, x29
0x1002e5aa8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x4e8
0x1002e5aac: mov      x26, #0
0x1002e5ab0: mov      x27, #0
0x1002e5ab4: mov      x28, #0
0x1002e5ab8: mov      x23, #0
0x1002e5abc: str      xzr, [sp, #0x18]
0x1002e5ac0: b        #0x1002e5d04
0x1002e5ac4: mov      w21, #0
0x1002e5ac8: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e5acc: add      x0, x0, #0x299  ; c@"init_lockdown_server_block_invoke"
0x1002e5ad0: ldr      x8, [sp, #0x28]
0x1002e5ad4: stp      x19, x8, [sp]
0x1002e5ad8: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002e5adc: add      x2, x2, #0x188  ; cf@"Host connection (%@): %@"
0x1002e5ae0: mov      w1, #0
0x1002e5ae4: bl       #0x1002d7aec  ; _maLog+0x0  ; ___init_lockdown_server_block_invoke+0x524
0x1002e5ae8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5aec: add      x8, x8, #0x558  ; c@"h@?"
0x1002e5af0: ldr      x2, [x8]  ; -> cf@"CreateActivationInfoRequest"
0x1002e5af4: ldr      x0, [sp, #0x28]
0x1002e5af8: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0x538
0x1002e5afc: tbnz     w0, #0, #0x1002e5b18
0x1002e5b00: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5b04: add      x8, x8, #0x570  ; _kMACreateTunnel1ActivationInfoRequest+0x0
0x1002e5b08: ldr      x2, [x8]  ; -> cf@"CreateTunnel1ActivationInfoRequest"
0x1002e5b0c: ldr      x0, [sp, #0x28]
0x1002e5b10: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0x550
0x1002e5b14: cbz      w0, #0x1002e5d0c
0x1002e5b18: cbz      w21, #0x1002e5bbc
0x1002e5b1c: ldr      x21, [x20, #0x20]
0x1002e5b20: add      x8, sp, #0x208
0x1002e5b24: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e5b28: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e5b2c: mov      x17, x8
0x1002e5b30: movk     x17, #0x6ae1, lsl #48
0x1002e5b34: pacda    x16, x17
0x1002e5b38: str      x16, [sp, #0x208]
0x1002e5b3c: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e5b40: ldr      d0, [x9, #0x8a0]
0x1002e5b44: str      d0, [sp, #0x210]
0x1002e5b48: add      x8, x8, #0x10
0x1002e5b4c: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e5b50: add      x16, x16, #0x548  ; ___init_lockdown_server_block_invoke_2+0x0
0x1002e5b54: pacia    x16, x8
0x1002e5b58: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e5b5c: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e5b60: str      x16, [sp, #0x218]
0x1002e5b64: str      x8, [sp, #0x220]
0x1002e5b68: sub      x8, x29, #0xe8
0x1002e5b6c: sub      x9, x29, #0xb8
0x1002e5b70: str      x8, [sp, #0x230]
0x1002e5b74: str      x9, [sp, #0x238]
0x1002e5b78: ldr      x8, [sp, #0x30]
0x1002e5b7c: str      x8, [sp, #0x240]
0x1002e5b80: mov      x0, x19
0x1002e5b84: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0x5c4
0x1002e5b88: str      x0, [sp, #0x228]
0x1002e5b8c: add      x2, sp, #0x208
0x1002e5b90: mov      x0, x21
0x1002e5b94: bl       #0x100350060  ; objc_msgSend$createActivationInfoWithCompletionBlock:  ; ___init_lockdown_server_block_invoke+0x5d4
0x1002e5b98: mov      x25, #0
0x1002e5b9c: mov      x22, #0
0x1002e5ba0: mov      x23, #0
0x1002e5ba4: mov      x28, #0
0x1002e5ba8: mov      x27, #0
0x1002e5bac: mov      x21, #0
0x1002e5bb0: mov      x26, #0
0x1002e5bb4: ldr      x0, [sp, #0x228]
0x1002e5bb8: b        #0x1002e5c8c
0x1002e5bbc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5bc0: add      x8, x8, #0x648  ; _kMAValueKey+0x0
0x1002e5bc4: ldr      x2, [x8]  ; -> cf@"Value"
0x1002e5bc8: ldr      x0, [sp, #0x20]
0x1002e5bcc: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x60c
0x1002e5bd0: mov      x29, x29
0x1002e5bd4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x614
0x1002e5bd8: mov      x22, x0
0x1002e5bdc: bl       #0x10033a1f0  ; _isNSData+0x0  ; ___init_lockdown_server_block_invoke+0x61c
0x1002e5be0: mov      x29, x29
0x1002e5be4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x624
0x1002e5be8: mov      x21, x0
0x1002e5bec: mov      x0, x22
0x1002e5bf0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x630
0x1002e5bf4: ldr      x22, [x20, #0x20]
0x1002e5bf8: add      x8, sp, #0x1c8
0x1002e5bfc: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e5c00: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e5c04: mov      x17, x8
0x1002e5c08: movk     x17, #0x6ae1, lsl #48
0x1002e5c0c: pacda    x16, x17
0x1002e5c10: str      x16, [sp, #0x1c8]
0x1002e5c14: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e5c18: ldr      d0, [x9, #0x8a0]
0x1002e5c1c: str      d0, [sp, #0x1d0]
0x1002e5c20: add      x8, x8, #0x10
0x1002e5c24: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e5c28: add      x16, x16, #0x6f8  ; ___init_lockdown_server_block_invoke.40+0x0
0x1002e5c2c: pacia    x16, x8
0x1002e5c30: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e5c34: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e5c38: stp      x16, x8, [sp, #0x1d8]
0x1002e5c3c: sub      x8, x29, #0xe8
0x1002e5c40: sub      x9, x29, #0xb8
0x1002e5c44: stp      x8, x9, [sp, #0x1f0]
0x1002e5c48: ldr      x8, [sp, #0x30]
0x1002e5c4c: str      x8, [sp, #0x200]
0x1002e5c50: mov      x0, x19
0x1002e5c54: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0x694
0x1002e5c58: str      x0, [sp, #0x1e8]
0x1002e5c5c: add      x4, sp, #0x1c8
0x1002e5c60: mov      x0, x22
0x1002e5c64: mov      x2, x21
0x1002e5c68: ldr      x3, [sp, #0x18]
0x1002e5c6c: bl       #0x1003500c0  ; objc_msgSend$createTunnel1ActivationInfo:options:withCompletionBlock:  ; ___init_lockdown_server_block_invoke+0x6ac
0x1002e5c70: mov      x25, #0
0x1002e5c74: mov      x22, #0
0x1002e5c78: mov      x23, #0
0x1002e5c7c: mov      x28, #0
0x1002e5c80: mov      x27, #0
0x1002e5c84: mov      x26, #0
0x1002e5c88: ldr      x0, [sp, #0x1e8]
0x1002e5c8c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x6cc
0x1002e5c90: mov      x24, x25
0x1002e5c94: b        #0x1002e57f8
0x1002e5c98: adrp     x22, #0x1003ee000  ; page 0x1003ee000
0x1002e5c9c: add      x22, x22, #0x168  ; cf@"Invalid request value for key %@."
0x1002e5ca0: mov      w23, #0x82
0x1002e5ca4: adrp     x24, #0x1003b6000  ; page 0x1003b6000
0x1002e5ca8: add      x24, x24, #0x299  ; c@"init_lockdown_server_block_invoke"
0x1002e5cac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5cb0: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e5cb4: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e5cb8: ldur     x8, [x29, #-0xe0]
0x1002e5cbc: add      x0, x8, #0x28
0x1002e5cc0: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0x700
0x1002e5cc4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5cc8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e5ccc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e5cd0: str      x21, [sp]
0x1002e5cd4: mov      x0, x24
0x1002e5cd8: mov      x1, x23
0x1002e5cdc: mov      x3, #-2
0x1002e5ce0: mov      x4, #0
0x1002e5ce4: mov      x5, x22
0x1002e5ce8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0x728
0x1002e5cec: mov      x29, x29
0x1002e5cf0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x730
0x1002e5cf4: mov      x26, #0
0x1002e5cf8: mov      x27, #0
0x1002e5cfc: mov      x28, #0
0x1002e5d00: mov      x23, #0
0x1002e5d04: mov      x25, #0
0x1002e5d08: b        #0x1002e57bc
0x1002e5d0c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5d10: add      x8, x8, #0x568  ; _kMAHandleActivationInfoWithSessionRequest+0x0
0x1002e5d14: ldr      x2, [x8]  ; -> cf@"HandleActivationInfoWithSessionRequest"
0x1002e5d18: ldr      x0, [sp, #0x28]
0x1002e5d1c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0x75c
0x1002e5d20: cbz      w0, #0x1002e5e60
0x1002e5d24: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5d28: add      x8, x8, #0x648  ; _kMAValueKey+0x0
0x1002e5d2c: ldr      x21, [x8]  ; -> cf@"Value"
0x1002e5d30: ldr      x0, [sp, #0x20]
0x1002e5d34: mov      x2, x21
0x1002e5d38: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x778
0x1002e5d3c: mov      x29, x29
0x1002e5d40: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x780
0x1002e5d44: mov      x27, x0
0x1002e5d48: bl       #0x10033a1f0  ; _isNSData+0x0  ; ___init_lockdown_server_block_invoke+0x788
0x1002e5d4c: mov      x29, x29
0x1002e5d50: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x790
0x1002e5d54: cmp      x0, #0
0x1002e5d58: cset     w22, eq
0x1002e5d5c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x79c
0x1002e5d60: cbnz     w22, #0x1002e603c
0x1002e5d64: str      xzr, [sp, #0x1c0]
0x1002e5d68: add      x1, sp, #0x1c0
0x1002e5d6c: mov      x0, x27
0x1002e5d70: bl       #0x1003215d0  ; _getActivationRecordFromData+0x0  ; ___init_lockdown_server_block_invoke+0x7b0
0x1002e5d74: mov      x29, x29
0x1002e5d78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x7b8
0x1002e5d7c: mov      x26, x0
0x1002e5d80: ldr      x0, [sp, #0x1c0]
0x1002e5d84: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0x7c4
0x1002e5d88: mov      x24, x0
0x1002e5d8c: cbz      x26, #0x1002e6144
0x1002e5d90: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5d94: add      x8, x8, #0x618  ; c@"hC?"
0x1002e5d98: ldr      x21, [x20, #0x20]
0x1002e5d9c: ldr      x8, [x8]  ; -> cf@"ActivationRecord"
0x1002e5da0: stp      x8, x26, [x29, #-0x70]
0x1002e5da4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e5da8: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002e5dac: sub      x2, x29, #0x68
0x1002e5db0: sub      x3, x29, #0x70
0x1002e5db4: mov      w4, #1
0x1002e5db8: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___init_lockdown_server_block_invoke+0x7f8
0x1002e5dbc: mov      x29, x29
0x1002e5dc0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x800
0x1002e5dc4: mov      x22, x0
0x1002e5dc8: add      x8, sp, #0x138
0x1002e5dcc: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e5dd0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e5dd4: mov      x17, x8
0x1002e5dd8: movk     x17, #0x6ae1, lsl #48
0x1002e5ddc: pacda    x16, x17
0x1002e5de0: str      x16, [sp, #0x138]
0x1002e5de4: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e5de8: ldr      d0, [x9, #0x8a0]
0x1002e5dec: str      d0, [sp, #0x140]
0x1002e5df0: add      x8, x8, #0x10
0x1002e5df4: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e5df8: add      x16, x16, #0x8d8  ; ___init_lockdown_server_block_invoke_4+0x0
0x1002e5dfc: pacia    x16, x8
0x1002e5e00: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e5e04: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e5e08: stp      x16, x8, [sp, #0x148]
0x1002e5e0c: sub      x8, x29, #0xe8
0x1002e5e10: sub      x9, x29, #0xb8
0x1002e5e14: stp      x8, x9, [sp, #0x160]
0x1002e5e18: ldr      x8, [sp, #0x30]
0x1002e5e1c: str      x8, [sp, #0x170]
0x1002e5e20: mov      x0, x19
0x1002e5e24: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0x864
0x1002e5e28: str      x0, [sp, #0x158]
0x1002e5e2c: add      x3, sp, #0x138
0x1002e5e30: mov      x0, x21
0x1002e5e34: mov      x2, x22
0x1002e5e38: bl       #0x1003508c0  ; objc_msgSend$handleActivationInfo:withCompletionBlock:  ; ___init_lockdown_server_block_invoke+0x878
0x1002e5e3c: mov      x0, x22
0x1002e5e40: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x880
0x1002e5e44: mov      x22, #0
0x1002e5e48: mov      x23, #0
0x1002e5e4c: mov      x28, #0
0x1002e5e50: mov      x21, #0
0x1002e5e54: ldr      x0, [sp, #0x158]
0x1002e5e58: mov      x25, x24
0x1002e5e5c: b        #0x1002e5c8c
0x1002e5e60: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5e64: add      x8, x8, #0x560  ; _kMAHandleActivationInfoRequest+0x0
0x1002e5e68: ldr      x2, [x8]  ; -> cf@"HandleActivationInfoRequest"
0x1002e5e6c: ldr      x0, [sp, #0x28]
0x1002e5e70: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0x8b0
0x1002e5e74: cbz      w0, #0x1002e5f8c
0x1002e5e78: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5e7c: add      x8, x8, #0x648  ; _kMAValueKey+0x0
0x1002e5e80: ldr      x21, [x8]  ; -> cf@"Value"
0x1002e5e84: ldr      x0, [sp, #0x20]
0x1002e5e88: mov      x2, x21
0x1002e5e8c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0x8cc
0x1002e5e90: mov      x29, x29
0x1002e5e94: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x8d4
0x1002e5e98: mov      x26, x0
0x1002e5e9c: bl       #0x10033a108  ; _isNSDictionary+0x0  ; ___init_lockdown_server_block_invoke+0x8dc
0x1002e5ea0: mov      x29, x29
0x1002e5ea4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x8e4
0x1002e5ea8: cmp      x0, #0
0x1002e5eac: cset     w22, eq
0x1002e5eb0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x8f0
0x1002e5eb4: cbnz     w22, #0x1002e62a8
0x1002e5eb8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5ebc: add      x8, x8, #0x618  ; c@"hC?"
0x1002e5ec0: ldr      x21, [x20, #0x20]
0x1002e5ec4: ldr      x8, [x8]  ; -> cf@"ActivationRecord"
0x1002e5ec8: stp      x8, x26, [x29, #-0x80]
0x1002e5ecc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e5ed0: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002e5ed4: sub      x2, x29, #0x78
0x1002e5ed8: sub      x3, x29, #0x80
0x1002e5edc: mov      w4, #1
0x1002e5ee0: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; ___init_lockdown_server_block_invoke+0x920
0x1002e5ee4: mov      x29, x29
0x1002e5ee8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0x928
0x1002e5eec: mov      x22, x0
0x1002e5ef0: add      x8, sp, #0xf8
0x1002e5ef4: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e5ef8: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e5efc: mov      x17, x8
0x1002e5f00: movk     x17, #0x6ae1, lsl #48
0x1002e5f04: pacda    x16, x17
0x1002e5f08: str      x16, [sp, #0xf8]
0x1002e5f0c: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e5f10: ldr      d0, [x9, #0x8a0]
0x1002e5f14: str      d0, [sp, #0x100]
0x1002e5f18: add      x8, x8, #0x10
0x1002e5f1c: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e5f20: add      x16, x16, #0x9ac  ; ___init_lockdown_server_block_invoke_5+0x0
0x1002e5f24: pacia    x16, x8
0x1002e5f28: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e5f2c: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e5f30: stp      x16, x8, [sp, #0x108]
0x1002e5f34: sub      x8, x29, #0xe8
0x1002e5f38: sub      x9, x29, #0xb8
0x1002e5f3c: stp      x8, x9, [sp, #0x120]
0x1002e5f40: ldr      x8, [sp, #0x30]
0x1002e5f44: str      x8, [sp, #0x130]
0x1002e5f48: mov      x0, x19
0x1002e5f4c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0x98c
0x1002e5f50: str      x0, [sp, #0x118]
0x1002e5f54: add      x3, sp, #0xf8
0x1002e5f58: mov      x0, x21
0x1002e5f5c: mov      x2, x22
0x1002e5f60: bl       #0x1003508c0  ; objc_msgSend$handleActivationInfo:withCompletionBlock:  ; ___init_lockdown_server_block_invoke+0x9a0
0x1002e5f64: mov      x0, x22
0x1002e5f68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0x9a8
0x1002e5f6c: mov      x25, #0
0x1002e5f70: mov      x22, #0
0x1002e5f74: mov      x23, #0
0x1002e5f78: mov      x28, #0
0x1002e5f7c: mov      x27, #0
0x1002e5f80: mov      x21, #0
0x1002e5f84: ldr      x0, [sp, #0x118]
0x1002e5f88: b        #0x1002e5c8c
0x1002e5f8c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e5f90: add      x8, x8, #0x580  ; _kMADeactivateRequest+0x0
0x1002e5f94: ldr      x2, [x8]  ; -> cf@"DeactivateRequest"
0x1002e5f98: ldr      x0, [sp, #0x28]
0x1002e5f9c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0x9dc
0x1002e5fa0: cbz      w0, #0x1002e6094
0x1002e5fa4: ldr      x21, [x20, #0x20]
0x1002e5fa8: add      x8, sp, #0xb8
0x1002e5fac: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e5fb0: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e5fb4: mov      x17, x8
0x1002e5fb8: movk     x17, #0x6ae1, lsl #48
0x1002e5fbc: pacda    x16, x17
0x1002e5fc0: str      x16, [sp, #0xb8]
0x1002e5fc4: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e5fc8: ldr      d0, [x9, #0x8a0]
0x1002e5fcc: str      d0, [sp, #0xc0]
0x1002e5fd0: add      x8, x8, #0x10
0x1002e5fd4: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e5fd8: add      x16, x16, #0xa80  ; ___init_lockdown_server_block_invoke_6+0x0
0x1002e5fdc: pacia    x16, x8
0x1002e5fe0: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e5fe4: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e5fe8: stp      x16, x8, [sp, #0xc8]
0x1002e5fec: sub      x8, x29, #0xe8
0x1002e5ff0: sub      x9, x29, #0xb8
0x1002e5ff4: stp      x8, x9, [sp, #0xe0]
0x1002e5ff8: ldr      x8, [sp, #0x30]
0x1002e5ffc: str      x8, [sp, #0xf0]
0x1002e6000: mov      x0, x19
0x1002e6004: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0xa44
0x1002e6008: str      x0, [sp, #0xd8]
0x1002e600c: add      x2, sp, #0xb8
0x1002e6010: mov      x0, x21
0x1002e6014: bl       #0x1003503c0  ; objc_msgSend$deactivateDeviceWithCompletionBlock:  ; ___init_lockdown_server_block_invoke+0xa54
0x1002e6018: mov      x25, #0
0x1002e601c: mov      x22, #0
0x1002e6020: mov      x23, #0
0x1002e6024: mov      x28, #0
0x1002e6028: mov      x27, #0
0x1002e602c: mov      x21, #0
0x1002e6030: mov      x26, #0
0x1002e6034: ldr      x0, [sp, #0xd8]
0x1002e6038: b        #0x1002e5c8c
0x1002e603c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6040: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e6044: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e6048: ldur     x8, [x29, #-0xe0]
0x1002e604c: add      x0, x8, #0x28
0x1002e6050: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0xa90
0x1002e6054: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6058: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e605c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e6060: str      x21, [sp]
0x1002e6064: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e6068: add      x0, x0, #0x354  ; c@"init_lockdown_server_block_invoke_2"
0x1002e606c: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e6070: add      x5, x5, #0x148  ; cf@"Request missing required key: %@"
0x1002e6074: mov      w1, #0xbb
0x1002e6078: mov      x3, #-2
0x1002e607c: mov      x4, #0
0x1002e6080: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0xac0
0x1002e6084: mov      x29, x29
0x1002e6088: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xac8
0x1002e608c: mov      x26, #0
0x1002e6090: b        #0x1002e5cfc
0x1002e6094: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6098: add      x8, x8, #0x578  ; _kMACreateTunnel1SessionInfoRequest+0x0
0x1002e609c: ldr      x2, [x8]  ; -> cf@"CreateTunnel1SessionInfoRequest"
0x1002e60a0: ldr      x0, [sp, #0x28]
0x1002e60a4: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0xae4
0x1002e60a8: cbz      w0, #0x1002e62fc
0x1002e60ac: ldr      x21, [x20, #0x20]
0x1002e60b0: add      x8, sp, #0x78
0x1002e60b4: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e60b8: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e60bc: mov      x17, x8
0x1002e60c0: movk     x17, #0x6ae1, lsl #48
0x1002e60c4: pacda    x16, x17
0x1002e60c8: str      x16, [sp, #0x78]
0x1002e60cc: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e60d0: ldr      d0, [x9, #0x8a0]
0x1002e60d4: str      d0, [sp, #0x80]
0x1002e60d8: add      x8, x8, #0x10
0x1002e60dc: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e60e0: add      x16, x16, #0xb54  ; ___init_lockdown_server_block_invoke_7+0x0
0x1002e60e4: pacia    x16, x8
0x1002e60e8: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e60ec: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e60f0: stp      x16, x8, [sp, #0x88]
0x1002e60f4: sub      x8, x29, #0xe8
0x1002e60f8: sub      x9, x29, #0xb8
0x1002e60fc: stp      x8, x9, [sp, #0xa0]
0x1002e6100: ldr      x8, [sp, #0x30]
0x1002e6104: str      x8, [sp, #0xb0]
0x1002e6108: mov      x0, x19
0x1002e610c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0xb4c
0x1002e6110: str      x0, [sp, #0x98]
0x1002e6114: add      x2, sp, #0x78
0x1002e6118: mov      x0, x21
0x1002e611c: bl       #0x1003500e0  ; objc_msgSend$createTunnel1SessionInfoWithCompletionBlock:  ; ___init_lockdown_server_block_invoke+0xb5c
0x1002e6120: mov      x25, #0
0x1002e6124: mov      x22, #0
0x1002e6128: mov      x23, #0
0x1002e612c: mov      x28, #0
0x1002e6130: mov      x27, #0
0x1002e6134: mov      x21, #0
0x1002e6138: mov      x26, #0
0x1002e613c: ldr      x0, [sp, #0x98]
0x1002e6140: b        #0x1002e5c8c
0x1002e6144: str      x24, [sp, #0x1b8]
0x1002e6148: add      x1, sp, #0x1b8
0x1002e614c: mov      x0, x27
0x1002e6150: bl       #0x1003213fc  ; _getSessionActivationRecordFromData+0x0  ; ___init_lockdown_server_block_invoke+0xb90
0x1002e6154: mov      x29, x29
0x1002e6158: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xb98
0x1002e615c: mov      x26, x0
0x1002e6160: ldr      x0, [sp, #0x1b8]
0x1002e6164: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0xba4
0x1002e6168: mov      x25, x0
0x1002e616c: mov      x0, x24
0x1002e6170: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0xbb0
0x1002e6174: cbz      x26, #0x1002e63ac
0x1002e6178: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e617c: add      x8, x8, #0x430  ; _kMAOptionsActivationResponseHeaders+0x0
0x1002e6180: ldr      x21, [x8]  ; -> cf@"ActivationResponseHeaders"
0x1002e6184: ldr      x0, [sp, #0x20]
0x1002e6188: mov      x2, x21
0x1002e618c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; ___init_lockdown_server_block_invoke+0xbcc
0x1002e6190: mov      x29, x29
0x1002e6194: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xbd4
0x1002e6198: mov      x28, x0
0x1002e619c: cbz      x0, #0x1002e61c0
0x1002e61a0: mov      x0, x28
0x1002e61a4: bl       #0x10033a108  ; _isNSDictionary+0x0  ; ___init_lockdown_server_block_invoke+0xbe4
0x1002e61a8: mov      x29, x29
0x1002e61ac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xbec
0x1002e61b0: cmp      x0, #0
0x1002e61b4: cset     w22, eq
0x1002e61b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0xbf8
0x1002e61bc: cbnz     w22, #0x1002e6474
0x1002e61c0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e61c4: add      x8, x8, #0xb58  ; _kMAActivationTicketSignature+0x0
0x1002e61c8: ldr      x21, [x8]  ; -> cf@"ARS"
0x1002e61cc: mov      x0, x28
0x1002e61d0: mov      x2, x21
0x1002e61d4: bl       #0x100351560  ; objc_msgSend$objectForCaseInsensitiveKey:  ; ___init_lockdown_server_block_invoke+0xc14
0x1002e61d8: mov      x29, x29
0x1002e61dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xc1c
0x1002e61e0: mov      x23, x0
0x1002e61e4: bl       #0x100002480  ; _isNSString+0x0  ; ___init_lockdown_server_block_invoke+0xc24
0x1002e61e8: mov      x29, x29
0x1002e61ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xc2c
0x1002e61f0: cmp      x0, #0
0x1002e61f4: cset     w22, eq
0x1002e61f8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___init_lockdown_server_block_invoke+0xc38
0x1002e61fc: cbnz     w22, #0x1002e6420
0x1002e6200: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e6204: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x1002e6208: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; ___init_lockdown_server_block_invoke+0xc48
0x1002e620c: mov      x2, x23
0x1002e6210: mov      w3, #1
0x1002e6214: bl       #0x100350a40  ; objc_msgSend$initWithBase64EncodedString:options:  ; ___init_lockdown_server_block_invoke+0xc54
0x1002e6218: mov      x22, x0
0x1002e621c: cbz      x0, #0x1002e64cc
0x1002e6220: ldr      x21, [x20, #0x20]
0x1002e6224: add      x8, sp, #0x178
0x1002e6228: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e622c: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e6230: mov      x17, x8
0x1002e6234: movk     x17, #0x6ae1, lsl #48
0x1002e6238: pacda    x16, x17
0x1002e623c: str      x16, [sp, #0x178]
0x1002e6240: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e6244: ldr      d0, [x9, #0x8a0]
0x1002e6248: str      d0, [sp, #0x180]
0x1002e624c: add      x8, x8, #0x10
0x1002e6250: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e6254: add      x16, x16, #0x804  ; ___init_lockdown_server_block_invoke_3+0x0
0x1002e6258: pacia    x16, x8
0x1002e625c: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e6260: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e6264: stp      x16, x8, [sp, #0x188]
0x1002e6268: sub      x8, x29, #0xe8
0x1002e626c: sub      x9, x29, #0xb8
0x1002e6270: stp      x8, x9, [sp, #0x1a0]
0x1002e6274: ldr      x8, [sp, #0x30]
0x1002e6278: str      x8, [sp, #0x1b0]
0x1002e627c: mov      x0, x19
0x1002e6280: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0xcc0
0x1002e6284: str      x0, [sp, #0x198]
0x1002e6288: add      x4, sp, #0x178
0x1002e628c: mov      x0, x21
0x1002e6290: mov      x2, x27
0x1002e6294: mov      x3, x22
0x1002e6298: bl       #0x1003508e0  ; objc_msgSend$handleActivationInfoWithSession:activationSignature:completionBlock:  ; ___init_lockdown_server_block_invoke+0xcd8
0x1002e629c: mov      x21, #0
0x1002e62a0: ldr      x0, [sp, #0x198]
0x1002e62a4: b        #0x1002e5c8c
0x1002e62a8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e62ac: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e62b0: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e62b4: ldur     x8, [x29, #-0xe0]
0x1002e62b8: add      x0, x8, #0x28
0x1002e62bc: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0xcfc
0x1002e62c0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e62c4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e62c8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e62cc: str      x21, [sp]
0x1002e62d0: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e62d4: add      x0, x0, #0x354  ; c@"init_lockdown_server_block_invoke_2"
0x1002e62d8: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e62dc: add      x5, x5, #0x148  ; cf@"Request missing required key: %@"
0x1002e62e0: mov      w1, #0xfd
0x1002e62e4: mov      x3, #-2
0x1002e62e8: mov      x4, #0
0x1002e62ec: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0xd2c
0x1002e62f0: mov      x29, x29
0x1002e62f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xd34
0x1002e62f8: b        #0x1002e5cf8
0x1002e62fc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6300: add      x8, x8, #0x588  ; c@"(A?"
0x1002e6304: ldr      x2, [x8]  ; -> cf@"GetActivationStateRequest"
0x1002e6308: ldr      x0, [sp, #0x28]
0x1002e630c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; ___init_lockdown_server_block_invoke+0xd4c
0x1002e6310: cbz      w0, #0x1002e6404
0x1002e6314: ldr      x21, [x20, #0x20]
0x1002e6318: add      x8, sp, #0x38
0x1002e631c: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e6320: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e6324: mov      x17, x8
0x1002e6328: movk     x17, #0x6ae1, lsl #48
0x1002e632c: pacda    x16, x17
0x1002e6330: str      x16, [sp, #0x38]
0x1002e6334: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e6338: ldr      d0, [x9, #0x8a0]
0x1002e633c: str      d0, [sp, #0x40]
0x1002e6340: add      x8, x8, #0x10
0x1002e6344: adrp     x16, #0x1002e6000  ; page 0x1002e6000
0x1002e6348: add      x16, x16, #0xc60  ; ___init_lockdown_server_block_invoke_8+0x0
0x1002e634c: pacia    x16, x8
0x1002e6350: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e6354: add      x8, x8, #0x358  ; ___block_descriptor_64_e8_32s40r48r_e34_v24?0"NSDictionary"8"NSError"16l+0x0
0x1002e6358: stp      x16, x8, [sp, #0x48]
0x1002e635c: sub      x8, x29, #0xe8
0x1002e6360: sub      x9, x29, #0xb8
0x1002e6364: stp      x8, x9, [sp, #0x60]
0x1002e6368: ldr      x8, [sp, #0x30]
0x1002e636c: str      x8, [sp, #0x70]
0x1002e6370: mov      x0, x19
0x1002e6374: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___init_lockdown_server_block_invoke+0xdb4
0x1002e6378: str      x0, [sp, #0x58]
0x1002e637c: add      x2, sp, #0x38
0x1002e6380: mov      x0, x21
0x1002e6384: bl       #0x100350780  ; objc_msgSend$getActivationStateWithCompletionBlock:  ; ___init_lockdown_server_block_invoke+0xdc4
0x1002e6388: mov      x25, #0
0x1002e638c: mov      x22, #0
0x1002e6390: mov      x23, #0
0x1002e6394: mov      x28, #0
0x1002e6398: mov      x27, #0
0x1002e639c: mov      x21, #0
0x1002e63a0: mov      x26, #0
0x1002e63a4: ldr      x0, [sp, #0x58]
0x1002e63a8: b        #0x1002e5c8c
0x1002e63ac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e63b0: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e63b4: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e63b8: ldur     x8, [x29, #-0xe0]
0x1002e63bc: add      x0, x8, #0x28
0x1002e63c0: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0xe00
0x1002e63c4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e63c8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e63cc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e63d0: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e63d4: add      x0, x0, #0x354  ; c@"init_lockdown_server_block_invoke_2"
0x1002e63d8: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e63dc: add      x5, x5, #0x1c8  ; cf@"Failed to extract activation record."
0x1002e63e0: mov      w1, #0xc4
0x1002e63e4: mov      x3, #-2
0x1002e63e8: mov      x4, x25
0x1002e63ec: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0xe2c
0x1002e63f0: mov      x29, x29
0x1002e63f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xe34
0x1002e63f8: mov      x26, #0
0x1002e63fc: mov      x28, #0
0x1002e6400: b        #0x1002e64c4
0x1002e6404: adrp     x22, #0x1003ee000  ; page 0x1003ee000
0x1002e6408: add      x22, x22, #0x2a8  ; cf@"Received unknown command: %@"
0x1002e640c: mov      w23, #0x138
0x1002e6410: ldr      x21, [sp, #0x28]
0x1002e6414: adrp     x24, #0x1003b6000  ; page 0x1003b6000
0x1002e6418: add      x24, x24, #0x354  ; c@"init_lockdown_server_block_invoke_2"
0x1002e641c: b        #0x1002e5cac
0x1002e6420: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6424: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e6428: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e642c: ldur     x8, [x29, #-0xe0]
0x1002e6430: add      x0, x8, #0x28
0x1002e6434: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0xe74
0x1002e6438: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e643c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e6440: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e6444: str      x21, [sp]
0x1002e6448: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e644c: add      x0, x0, #0x354  ; c@"init_lockdown_server_block_invoke_2"
0x1002e6450: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e6454: add      x5, x5, #0x1e8  ; cf@"Request contains invalid key: %@"
0x1002e6458: mov      w1, #0xd9
0x1002e645c: mov      x3, #-2
0x1002e6460: mov      x4, #0
0x1002e6464: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0xea4
0x1002e6468: mov      x29, x29
0x1002e646c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xeac
0x1002e6470: b        #0x1002e57bc
0x1002e6474: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6478: add      x8, x8, #0x640  ; _kErrorKey+0x0
0x1002e647c: ldr      x1, [x8]  ; -> cf@"Error"
0x1002e6480: ldur     x8, [x29, #-0xe0]
0x1002e6484: add      x0, x8, #0x28
0x1002e6488: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; ___init_lockdown_server_block_invoke+0xec8
0x1002e648c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e6490: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e6494: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e6498: str      x21, [sp]
0x1002e649c: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e64a0: add      x0, x0, #0x354  ; c@"init_lockdown_server_block_invoke_2"
0x1002e64a4: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e64a8: add      x5, x5, #0x1e8  ; cf@"Request contains invalid key: %@"
0x1002e64ac: mov      w1, #0xcf
0x1002e64b0: mov      x3, #-2
0x1002e64b4: mov      x4, #0
0x1002e64b8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0xef8
0x1002e64bc: mov      x29, x29
0x1002e64c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xf00
0x1002e64c4: mov      x23, #0
0x1002e64c8: b        #0x1002e57bc
0x1002e64cc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e64d0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e64d4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e64d8: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e64dc: add      x0, x0, #0x354  ; c@"init_lockdown_server_block_invoke_2"
0x1002e64e0: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e64e4: add      x5, x5, #0x208  ; cf@"Invalid activation signature"
0x1002e64e8: mov      w1, #0xdf
0x1002e64ec: mov      x3, #-2
0x1002e64f0: mov      x4, #0
0x1002e64f4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___init_lockdown_server_block_invoke+0xf34
0x1002e64f8: mov      x29, x29
0x1002e64fc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___init_lockdown_server_block_invoke+0xf3c
0x1002e6500: mov      x24, x0
0x1002e6504: b        #0x1002e57cc
0x1002e6508: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; ___init_lockdown_server_block_invoke+0xf48
0x1002e650c: mov      x19, x0
0x1002e6510: sub      x0, x29, #0xe8
0x1002e6514: mov      w1, #8
0x1002e6518: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___init_lockdown_server_block_invoke+0xf58
0x1002e651c: sub      x0, x29, #0xb8
0x1002e6520: mov      w1, #8
0x1002e6524: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___init_lockdown_server_block_invoke+0xf64
0x1002e6528: b        #0x1002e6530
0x1002e652c: mov      x19, x0
0x1002e6530: mov      x0, x19
0x1002e6534: bl       #0x10034e7cc  ; __merge_dict_cb.cold.1+0x60c  ; ___init_lockdown_server_block_invoke+0xf74
0x1002e6538: ldr      x8, [x1, #0x28]  ; -> __mh_execute_header+0x7c8
0x1002e653c: str      x8, [x0, #0x28]
0x1002e6540: str      xzr, [x1, #0x28]
0x1002e6544: ret      