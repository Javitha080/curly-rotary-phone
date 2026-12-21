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