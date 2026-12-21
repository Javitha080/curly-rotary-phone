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