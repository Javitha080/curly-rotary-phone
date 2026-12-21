0x1000024f4: pacibsp  
0x1000024f8: sub      sp, sp, #0x1a0
0x1000024fc: stp      x28, x27, [sp, #0x140]
0x100002500: stp      x26, x25, [sp, #0x150]
0x100002504: stp      x24, x23, [sp, #0x160]
0x100002508: stp      x22, x21, [sp, #0x170]
0x10000250c: stp      x20, x19, [sp, #0x180]
0x100002510: stp      x29, x30, [sp, #0x190]
0x100002514: add      x29, sp, #0x190
0x100002518: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10000251c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100002520: ldr      x8, [x8]
0x100002524: stur     x8, [x29, #-0x60]
0x100002528: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _load_activation_records+0x34
0x10000252c: mov      x22, x0
0x100002530: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100002534: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x100002538: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _load_activation_records+0x44
0x10000253c: mov      x26, x0
0x100002540: mov      x0, x22
0x100002544: bl       #0x1002fccd0  ; _is_temporal_activation+0x0  ; _load_activation_records+0x50
0x100002548: cbz      w0, #0x1000025a0
0x10000254c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100002550: add      x8, x8, #0xa68  ; _kMATemporalActivationRecord+0x0
0x100002554: ldr      x2, [x8]  ; -> cf@"TemporalActivationRecord"
0x100002558: mov      x0, x22
0x10000255c: mov      x1, #0
0x100002560: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _load_activation_records+0x6c
0x100002564: mov      x29, x29
0x100002568: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x74
0x10000256c: mov      x20, x0
0x100002570: cbz      x0, #0x10000258c
0x100002574: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100002578: add      x8, x8, #0x320  ; _DEFAULT_RECORD_KEY+0x0
0x10000257c: ldr      x3, [x8]  ; -> cf@"DEFAULT_RECORD"
0x100002580: mov      x0, x26
0x100002584: mov      x2, x20
0x100002588: bl       #0x100351e80  ; objc_msgSend$setObject:forKey:  ; _load_activation_records+0x94
0x10000258c: mov      x19, #0
0x100002590: mov      x23, #0
0x100002594: mov      x25, #0
0x100002598: cbnz     x26, #0x100002a74
0x10000259c: b        #0x100002a8c
0x1000025a0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1000025a4: ldr      x0, [x8, #0x220]  ; -> c@"list"
0x1000025a8: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _load_activation_records+0xb4
0x1000025ac: mov      x29, x29
0x1000025b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0xbc
0x1000025b4: mov      x19, x0
0x1000025b8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1000025bc: ldr      x20, [x8, #0x178]  ; -> __mh_execute_header+0x196
0x1000025c0: bl       #0x100002bb8  ; _copy_activation_records_directory_path+0x0  ; _load_activation_records+0xcc
0x1000025c4: mov      x29, x29
0x1000025c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0xd4
0x1000025cc: mov      x21, x0
0x1000025d0: mov      x0, x20
0x1000025d4: mov      x2, x21
0x1000025d8: bl       #0x10034f5a0  ; objc_msgSend$URLWithString:  ; _load_activation_records+0xe4
0x1000025dc: mov      x29, x29
0x1000025e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0xec
0x1000025e4: mov      x20, x0
0x1000025e8: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1000025ec: ldr      x8, [x8, #0x110]  ; -> __mh_execute_header+0x189
0x1000025f0: ldr      x8, [x8]  ; -> __mh_execute_header+0x0
0x1000025f4: str      x8, [sp, #0x40]
0x1000025f8: stur     x8, [x29, #-0x68]
0x1000025fc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100002600: ldr      x0, [x8, #0x118]  ; -> __mh_execute_header+0x18a
0x100002604: sub      x2, x29, #0x68
0x100002608: mov      w3, #1
0x10000260c: bl       #0x10034f9c0  ; objc_msgSend$arrayWithObjects:count:  ; _load_activation_records+0x118
0x100002610: mov      x29, x29
0x100002614: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x120
0x100002618: mov      x23, x0
0x10000261c: adrp     x5, #0x1003d0000  ; page 0x1003d0000
0x100002620: add      x5, x5, #0x7e0  ; ___block_literal_global.354+0x0
0x100002624: mov      x0, x19
0x100002628: mov      x2, x20
0x10000262c: mov      x3, x23
0x100002630: mov      x4, #0
0x100002634: bl       #0x100350620  ; objc_msgSend$enumeratorAtURL:includingPropertiesForKeys:options:errorHandler:  ; _load_activation_records+0x140
0x100002638: mov      x29, x29
0x10000263c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x148
0x100002640: mov      x24, x0
0x100002644: mov      x0, x23
0x100002648: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x154
0x10000264c: mov      x0, x20
0x100002650: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x15c
0x100002654: mov      x0, x21
0x100002658: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x164
0x10000265c: mov      x0, x19
0x100002660: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x16c
0x100002664: movi     v0.2d, #0000000000000000
0x100002668: stp      q0, q0, [sp, #0x80]
0x10000266c: stp      q0, q0, [sp, #0x60]
0x100002670: mov      x0, x24
0x100002674: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _load_activation_records+0x180
0x100002678: add      x2, sp, #0x60
0x10000267c: add      x3, sp, #0xa8
0x100002680: str      x0, [sp, #0x50]
0x100002684: mov      w4, #0x10
0x100002688: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _load_activation_records+0x194
0x10000268c: cbz      x0, #0x100002a4c
0x100002690: mov      x24, x0
0x100002694: str      x26, [sp, #0x30]
0x100002698: str      x22, [sp, #8]
0x10000269c: mov      x19, #0
0x1000026a0: mov      x23, #0
0x1000026a4: mov      x25, #0
0x1000026a8: mov      x27, #0
0x1000026ac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1000026b0: add      x8, x8, #0x330  ; _CARE_FLAG_RECORD_KEY+0x0
0x1000026b4: adrp     x9, #0x1003d1000  ; page 0x1003d1000
0x1000026b8: add      x9, x9, #0x328  ; _WILDCARD_RECORD_KEY+0x0
0x1000026bc: adrp     x10, #0x1003d1000  ; page 0x1003d1000
0x1000026c0: add      x10, x10, #0x338  ; c@"(8?"
0x1000026c4: adrp     x11, #0x1003d1000  ; page 0x1003d1000
0x1000026c8: add      x11, x11, #0x318  ; _POD_RECORD_KEY+0x0
0x1000026cc: adrp     x12, #0x1003d1000  ; page 0x1003d1000
0x1000026d0: add      x12, x12, #0x320  ; _DEFAULT_RECORD_KEY+0x0
0x1000026d4: ldr      x13, [sp, #0x70]
0x1000026d8: ldr      x26, [x13]
0x1000026dc: ldr      x8, [x8]  ; -> cf@"CARE_FLAG_RECORD"
0x1000026e0: str      x8, [sp, #0x10]
0x1000026e4: ldr      x8, [x9]  ; -> cf@"WILDCARD_RECORD"
0x1000026e8: str      x8, [sp, #0x18]
0x1000026ec: ldr      x9, [x10]  ; -> cf@"UNLOCK_RECORD"
0x1000026f0: ldr      x8, [x11]  ; -> cf@"POD_RECORD"
0x1000026f4: stp      x9, x8, [sp, #0x20]
0x1000026f8: ldr      x8, [x12]  ; -> cf@"DEFAULT_RECORD"
0x1000026fc: str      x8, [sp, #0x38]
0x100002700: ldr      x21, [sp, #0x40]
0x100002704: str      x26, [sp, #0x48]
0x100002708: mov      x22, #0
0x10000270c: mov      x20, x27
0x100002710: ldr      x8, [sp, #0x70]
0x100002714: ldr      x8, [x8]
0x100002718: cmp      x8, x26
0x10000271c: b.eq     #0x100002728
0x100002720: ldr      x0, [sp, #0x50]
0x100002724: bl       #0x10034ef8c  ; __merge_dict_cb.cold.1+0xdcc  ; _load_activation_records+0x230
0x100002728: ldr      x8, [sp, #0x68]
0x10000272c: ldr      x28, [x8, x22, lsl #3]
0x100002730: str      xzr, [sp, #0x58]
0x100002734: add      x2, sp, #0x58
0x100002738: mov      x0, x28
0x10000273c: mov      x3, x21
0x100002740: mov      x4, #0
0x100002744: bl       #0x100350860  ; objc_msgSend$getResourceValue:forKey:error:  ; _load_activation_records+0x250
0x100002748: ldr      x0, [sp, #0x58]
0x10000274c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _load_activation_records+0x258
0x100002750: mov      x27, x0
0x100002754: mov      x0, x20
0x100002758: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x264
0x10000275c: mov      x0, x27
0x100002760: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _load_activation_records+0x26c
0x100002764: cbz      w0, #0x100002a04
0x100002768: mov      x0, x28
0x10000276c: bl       #0x1003515e0  ; objc_msgSend$path  ; _load_activation_records+0x278
0x100002770: mov      x29, x29
0x100002774: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x280
0x100002778: mov      x26, x0
0x10000277c: bl       #0x100002bfc  ; _load_dict+0x0  ; _load_activation_records+0x288
0x100002780: mov      x29, x29
0x100002784: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x290
0x100002788: mov      x20, x0
0x10000278c: mov      x0, x19
0x100002790: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x29c
0x100002794: mov      x0, x26
0x100002798: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x2a4
0x10000279c: cbz      x20, #0x1000029e0
0x1000027a0: mov      x0, x20
0x1000027a4: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x1000027a8: add      x2, x2, #0x8c8  ; cf@"LDActivationVersion"
0x1000027ac: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _load_activation_records+0x2b8
0x1000027b0: mov      x29, x29
0x1000027b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x2c0
0x1000027b8: mov      x19, x0
0x1000027bc: bl       #0x10000240c  ; _isNSNumber+0x0  ; _load_activation_records+0x2c8
0x1000027c0: mov      x29, x29
0x1000027c4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x2d0
0x1000027c8: mov      x26, x0
0x1000027cc: mov      x0, x25
0x1000027d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x2dc
0x1000027d4: mov      x0, x19
0x1000027d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x2e4
0x1000027dc: cbz      x26, #0x10000282c
0x1000027e0: mov      x0, x26
0x1000027e4: bl       #0x100350d80  ; objc_msgSend$integerValue  ; _load_activation_records+0x2f0
0x1000027e8: cmp      x0, #1
0x1000027ec: b.gt     #0x10000282c
0x1000027f0: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1000027f4: add      x0, x0, #0xd61  ; c@"load_activation_records"
0x1000027f8: mov      w1, #0
0x1000027fc: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x100002800: add      x2, x2, #0x228  ; cf@"Deleting out-of-date activation record"
0x100002804: bl       #0x1002d7aec  ; _maLog+0x0  ; _load_activation_records+0x310
0x100002808: mov      x0, x28
0x10000280c: bl       #0x1003515e0  ; objc_msgSend$path  ; _load_activation_records+0x318
0x100002810: mov      x29, x29
0x100002814: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x320
0x100002818: mov      x19, x0
0x10000281c: bl       #0x1002fcd50  ; _delete_an_item+0x0  ; _load_activation_records+0x328
0x100002820: mov      x0, x19
0x100002824: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x330
0x100002828: b        #0x1000029d4
0x10000282c: mov      x21, x23
0x100002830: mov      x0, x28
0x100002834: bl       #0x1003515e0  ; objc_msgSend$path  ; _load_activation_records+0x340
0x100002838: mov      x29, x29
0x10000283c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x348
0x100002840: mov      x19, x0
0x100002844: bl       #0x100351100  ; objc_msgSend$lastPathComponent  ; _load_activation_records+0x350
0x100002848: mov      x29, x29
0x10000284c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x358
0x100002850: mov      x25, x0
0x100002854: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x100002858: add      x2, x2, #0x808  ; cf@"activation_record.plist"
0x10000285c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _load_activation_records+0x368
0x100002860: mov      x23, x0
0x100002864: mov      x0, x25
0x100002868: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x374
0x10000286c: mov      x0, x19
0x100002870: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x37c
0x100002874: ldr      x0, [sp, #0x38]
0x100002878: tbnz     w23, #0, #0x1000029ac
0x10000287c: mov      x0, x28
0x100002880: bl       #0x1003515e0  ; objc_msgSend$path  ; _load_activation_records+0x38c
0x100002884: mov      x29, x29
0x100002888: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x394
0x10000288c: mov      x19, x0
0x100002890: bl       #0x100351100  ; objc_msgSend$lastPathComponent  ; _load_activation_records+0x39c
0x100002894: mov      x29, x29
0x100002898: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x3a4
0x10000289c: mov      x23, x0
0x1000028a0: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x1000028a4: add      x2, x2, #0x7e8  ; cf@"pod_record.plist"
0x1000028a8: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _load_activation_records+0x3b4
0x1000028ac: mov      x25, x0
0x1000028b0: mov      x0, x23
0x1000028b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x3c0
0x1000028b8: mov      x0, x19
0x1000028bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x3c8
0x1000028c0: ldr      x0, [sp, #0x28]
0x1000028c4: tbnz     w25, #0, #0x1000029ac
0x1000028c8: mov      x0, x28
0x1000028cc: bl       #0x1003515e0  ; objc_msgSend$path  ; _load_activation_records+0x3d8
0x1000028d0: mov      x29, x29
0x1000028d4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x3e0
0x1000028d8: mov      x19, x0
0x1000028dc: bl       #0x100351100  ; objc_msgSend$lastPathComponent  ; _load_activation_records+0x3e8
0x1000028e0: mov      x29, x29
0x1000028e4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x3f0
0x1000028e8: mov      x23, x0
0x1000028ec: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x1000028f0: add      x2, x2, #0x828  ; cf@"unlock_record.plist"
0x1000028f4: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _load_activation_records+0x400
0x1000028f8: mov      x25, x0
0x1000028fc: mov      x0, x23
0x100002900: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x40c
0x100002904: mov      x0, x19
0x100002908: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x414
0x10000290c: ldr      x0, [sp, #0x20]
0x100002910: tbnz     w25, #0, #0x1000029ac
0x100002914: mov      x0, x28
0x100002918: bl       #0x1003515e0  ; objc_msgSend$path  ; _load_activation_records+0x424
0x10000291c: mov      x29, x29
0x100002920: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x42c
0x100002924: mov      x19, x0
0x100002928: bl       #0x100351100  ; objc_msgSend$lastPathComponent  ; _load_activation_records+0x434
0x10000292c: mov      x29, x29
0x100002930: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x43c
0x100002934: mov      x23, x0
0x100002938: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x10000293c: add      x2, x2, #0x848  ; cf@"wildcard_record.plist"
0x100002940: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _load_activation_records+0x44c
0x100002944: mov      x25, x0
0x100002948: mov      x0, x23
0x10000294c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x458
0x100002950: mov      x0, x19
0x100002954: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x460
0x100002958: ldr      x0, [sp, #0x18]
0x10000295c: tbnz     w25, #0, #0x1000029ac
0x100002960: mov      x0, x28
0x100002964: bl       #0x1003515e0  ; objc_msgSend$path  ; _load_activation_records+0x470
0x100002968: mov      x29, x29
0x10000296c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x478
0x100002970: mov      x19, x0
0x100002974: bl       #0x100351100  ; objc_msgSend$lastPathComponent  ; _load_activation_records+0x480
0x100002978: mov      x29, x29
0x10000297c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _load_activation_records+0x488
0x100002980: mov      x23, x0
0x100002984: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x100002988: add      x2, x2, #0x868  ; cf@"care_flag.plist"
0x10000298c: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _load_activation_records+0x498
0x100002990: mov      x25, x0
0x100002994: mov      x0, x23
0x100002998: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x4a4
0x10000299c: mov      x0, x19
0x1000029a0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x4ac
0x1000029a4: ldr      x0, [sp, #0x10]
0x1000029a8: cbz      w25, #0x100002a14
0x1000029ac: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _load_activation_records+0x4b8
0x1000029b0: mov      x23, x0
0x1000029b4: mov      x0, x21
0x1000029b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x4c4
0x1000029bc: ldr      x21, [sp, #0x40]
0x1000029c0: cbz      x23, #0x1000029d4
0x1000029c4: ldr      x0, [sp, #0x30]
0x1000029c8: mov      x2, x20
0x1000029cc: mov      x3, x23
0x1000029d0: bl       #0x100351e80  ; objc_msgSend$setObject:forKey:  ; _load_activation_records+0x4dc
0x1000029d4: mov      x19, x20
0x1000029d8: mov      x25, x26
0x1000029dc: b        #0x100002a00
0x1000029e0: str      x28, [sp]
0x1000029e4: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1000029e8: add      x0, x0, #0xd61  ; c@"load_activation_records"
0x1000029ec: mov      w1, #0
0x1000029f0: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1000029f4: add      x2, x2, #0x208  ; cf@"Could not load %@"
0x1000029f8: bl       #0x1002d7aec  ; _maLog+0x0  ; _load_activation_records+0x504
0x1000029fc: mov      x19, #0
0x100002a00: ldr      x26, [sp, #0x48]
0x100002a04: add      x22, x22, #1  ; 0x1
0x100002a08: subs     x24, x24, #1
0x100002a0c: b.ne     #0x10000270c
0x100002a10: b        #0x100002a1c
0x100002a14: mov      x23, x21
0x100002a18: b        #0x1000029bc
0x100002a1c: add      x2, sp, #0x60
0x100002a20: add      x3, sp, #0xa8
0x100002a24: ldr      x0, [sp, #0x50]
0x100002a28: mov      w4, #0x10
0x100002a2c: bl       #0x100350040  ; objc_msgSend$countByEnumeratingWithState:objects:count:  ; _load_activation_records+0x538
0x100002a30: mov      x24, x0
0x100002a34: cbnz     x0, #0x100002708
0x100002a38: mov      x0, x27
0x100002a3c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x548
0x100002a40: ldr      x22, [sp, #8]
0x100002a44: ldr      x26, [sp, #0x30]
0x100002a48: b        #0x100002a58
0x100002a4c: mov      x19, #0
0x100002a50: mov      x23, #0
0x100002a54: mov      x25, #0
0x100002a58: ldr      x20, [sp, #0x50]
0x100002a5c: mov      x0, x20
0x100002a60: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x56c
0x100002a64: mov      x0, x20
0x100002a68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x574
0x100002a6c: mov      x20, #0
0x100002a70: cbz      x26, #0x100002a8c
0x100002a74: mov      x0, x26
0x100002a78: bl       #0x100350020  ; objc_msgSend$count  ; _load_activation_records+0x584
0x100002a7c: cbnz     x0, #0x100002a8c
0x100002a80: mov      x0, x26
0x100002a84: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x590
0x100002a88: mov      x26, #0
0x100002a8c: mov      x0, x26
0x100002a90: bl       #0x10034f03c  ; __merge_dict_cb.cold.1+0xe7c  ; _load_activation_records+0x59c
0x100002a94: mov      x0, x25
0x100002a98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x5a4
0x100002a9c: mov      x0, x20
0x100002aa0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x5ac
0x100002aa4: mov      x0, x23
0x100002aa8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x5b4
0x100002aac: mov      x0, x19
0x100002ab0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x5bc
0x100002ab4: mov      x0, x26
0x100002ab8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x5c4
0x100002abc: mov      x0, x22
0x100002ac0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _load_activation_records+0x5cc
0x100002ac4: ldur     x8, [x29, #-0x60]
0x100002ac8: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x100002acc: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x100002ad0: ldr      x9, [x9]
0x100002ad4: cmp      x9, x8
0x100002ad8: b.ne     #0x100002b00
0x100002adc: mov      x0, x26
0x100002ae0: ldp      x29, x30, [sp, #0x190]
0x100002ae4: ldp      x20, x19, [sp, #0x180]
0x100002ae8: ldp      x22, x21, [sp, #0x170]
0x100002aec: ldp      x24, x23, [sp, #0x160]
0x100002af0: ldp      x26, x25, [sp, #0x150]
0x100002af4: ldp      x28, x27, [sp, #0x140]
0x100002af8: add      sp, sp, #0x1a0
0x100002afc: retab    
0x100002b00: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _load_activation_records+0x60c