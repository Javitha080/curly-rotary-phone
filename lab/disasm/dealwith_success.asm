0x1002f43c0: ldr      x0, [sp, #0xb8]
0x1002f43c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x3a8
0x1002f43c8: mov      x0, x19
0x1002f43cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x3b0
0x1002f43d0: mov      x0, x28
0x1002f43d4: ldp      x29, x30, [sp, #0x1a0]
0x1002f43d8: ldp      x20, x19, [sp, #0x190]
0x1002f43dc: ldp      x22, x21, [sp, #0x180]
0x1002f43e0: ldp      x24, x23, [sp, #0x170]
0x1002f43e4: ldp      x26, x25, [sp, #0x160]
0x1002f43e8: ldp      x28, x27, [sp, #0x150]
0x1002f43ec: ldp      d9, d8, [sp, #0x140]
0x1002f43f0: add      sp, sp, #0x1b0
0x1002f43f4: retab    
0x1002f43f8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f43fc: add      x8, x8, #0x7c8  ; _kMACollectionLastPerformed+0x0
0x1002f4400: ldr      x25, [x8]  ; -> cf@"CollectionLastPerformed"
0x1002f4404: mov      x0, x19
0x1002f4408: mov      x1, #0
0x1002f440c: mov      x2, x25
0x1002f4410: bl       #0x1002e20b8  ; _data_ark_exists+0x0  ; _dealwith_activation+0x3f4
0x1002f4414: cbz      w0, #0x1002f44ec
0x1002f4418: bl       #0x100006480  ; _copy_suinfo_directory_path+0x0  ; _dealwith_activation+0x3fc
0x1002f441c: mov      x29, x29
0x1002f4420: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x404
0x1002f4424: mov      x26, x0
0x1002f4428: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f442c: add      x2, x2, #0xc8  ; cf@"psc.sui"
0x1002f4430: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _dealwith_activation+0x414
0x1002f4434: mov      x29, x29
0x1002f4438: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x41c
0x1002f443c: mov      x24, x0
0x1002f4440: mov      x0, x26
0x1002f4444: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x428
0x1002f4448: cbz      x24, #0x1002f44f0
0x1002f444c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002f4450: ldr      x0, [x8, #0x220]  ; -> c@"list"
0x1002f4454: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _dealwith_activation+0x438
0x1002f4458: mov      x29, x29
0x1002f445c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x440
0x1002f4460: mov      x26, x0
0x1002f4464: mov      x2, x24
0x1002f4468: mov      x3, #0
0x1002f446c: bl       #0x1003506a0  ; objc_msgSend$fileExistsAtPath:isDirectory:  ; _dealwith_activation+0x450
0x1002f4470: mov      x27, x0
0x1002f4474: mov      x0, x26
0x1002f4478: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x45c
0x1002f447c: tbnz     w27, #0, #0x1002f44f0
0x1002f4480: mov      x0, x19
0x1002f4484: mov      x1, #0
0x1002f4488: mov      x2, x25
0x1002f448c: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _dealwith_activation+0x470
0x1002f4490: mov      x29, x29
0x1002f4494: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x478
0x1002f4498: mov      x26, x0
0x1002f449c: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f44a0: add      x0, x0, #0xb7b  ; c@"dealwith_activation"
0x1002f44a4: str      x26, [sp]
0x1002f44a8: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f44ac: add      x2, x2, #0x148  ; cf@"suinfo from %@ is now missing."
0x1002f44b0: mov      w1, #0
0x1002f44b4: bl       #0x1002d7aec  ; _maLog+0x0  ; _dealwith_activation+0x498
0x1002f44b8: mov      x0, x26
0x1002f44bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x4a0
0x1002f44c0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f44c4: add      x8, x8, #0x7b0  ; c@"HI?"
0x1002f44c8: ldr      x2, [x8]  ; -> cf@"PCRTToken"
0x1002f44cc: mov      x0, x19
0x1002f44d0: mov      x1, #0
0x1002f44d4: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _dealwith_activation+0x4b8
0x1002f44d8: mov      x0, x19
0x1002f44dc: mov      x1, #0
0x1002f44e0: mov      x2, x25
0x1002f44e4: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _dealwith_activation+0x4c8
0x1002f44e8: b        #0x1002f44f0
0x1002f44ec: mov      x24, #0
0x1002f44f0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002f44f4: add      x8, x8, #0x6c8  ; _kMAActivationExpired+0x0
0x1002f44f8: ldr      x2, [x8]  ; -> cf@"ActivationExpired"
0x1002f44fc: mov      x0, x19
0x1002f4500: mov      x1, #0
0x1002f4504: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _dealwith_activation+0x4e8
0x1002f4508: mov      x29, x29
0x1002f450c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x4f0
0x1002f4510: mov      x26, x0
0x1002f4514: bl       #0x10000240c  ; _isNSNumber+0x0  ; _dealwith_activation+0x4f8
0x1002f4518: mov      x29, x29
0x1002f451c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dealwith_activation+0x500
0x1002f4520: mov      x25, x0
0x1002f4524: mov      x0, x26
0x1002f4528: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dealwith_activation+0x50c
0x1002f452c: mov      x0, x25
0x1002f4530: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _dealwith_activation+0x514
0x1002f4534: cbz      w0, #0x1002f4568
0x1002f4538: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002f453c: add      x0, x0, #0xb7b  ; c@"dealwith_activation"
0x1002f4540: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002f4544: add      x2, x2, #0x168  ; cf@"Activation has expired, deactivating device."
0x1002f4548: mov      w1, #0
0x1002f454c: bl       #0x1002d7aec  ; _maLog+0x0  ; _dealwith_activation+0x530
0x1002f4550: mov      x0, x19
0x1002f4554: mov      w1, #1
0x1002f4558: bl       #0x1002fc178  ; _handle_deactivate+0x0  ; _dealwith_activation+0x53c
0x1002f455c: mov      x26, #0