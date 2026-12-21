0x10033b760: str      x8, [sp]
0x10033b764: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b768: add      x2, x2, #0x728  ; cf@"is_fpga: %s"
0x10033b76c: mov      x0, x20
0x10033b770: mov      w1, #0
0x10033b774: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x558
0x10033b778: bl       #0x1002ec72c  ; _is_devfused_undemoted+0x0  ; _main+0x55c
0x10033b77c: cmp      w0, #0
0x10033b780: csel     x8, x24, x23, ne
0x10033b784: str      x8, [sp]
0x10033b788: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b78c: add      x2, x2, #0x748  ; cf@"is_devfused_undemoted: %s"
0x10033b790: mov      x0, x20
0x10033b794: mov      w1, #0
0x10033b798: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x57c
0x10033b79c: bl       #0x1002ec6e4  ; _is_prodfused_demoted+0x0  ; _main+0x580
0x10033b7a0: cmp      w0, #0
0x10033b7a4: csel     x8, x24, x23, ne
0x10033b7a8: str      x8, [sp]
0x10033b7ac: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b7b0: add      x2, x2, #0x768  ; cf@"is_prodfused_demoted: %s"
0x10033b7b4: mov      x0, x20
0x10033b7b8: mov      w1, #0
0x10033b7bc: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x5a0
0x10033b7c0: bl       #0x1002ecba4  ; _copy_soc_generation+0x0  ; _main+0x5a4
0x10033b7c4: mov      x29, x29
0x10033b7c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x5ac
0x10033b7cc: mov      x21, x0
0x10033b7d0: str      x0, [sp]
0x10033b7d4: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b7d8: add      x2, x2, #0x788  ; cf@"soc_generation: %@"
0x10033b7dc: mov      x0, x20
0x10033b7e0: mov      w1, #0
0x10033b7e4: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x5c8
0x10033b7e8: mov      x0, x21
0x10033b7ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x5d0
0x10033b7f0: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b7f4: add      x2, x2, #0x7a8  ; cf@"____________________________________________________________________"
0x10033b7f8: mov      x0, x20
0x10033b7fc: mov      w1, #0
0x10033b800: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x5e4
0x10033b804: bl       #0x100005e00  ; _copyMobileActivationSerialQueue+0x0  ; _main+0x5e8
0x10033b808: mov      x29, x29
0x10033b80c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x5f0
0x10033b810: cbz      x0, #0x10033c724
0x10033b814: mov      x26, x0
0x10033b818: adrp     x8, #0x1003fe000  ; page 0x1003fe000
0x10033b81c: add      x0, x8, #0xb48  ; _OBJC_CLASS_$_DataArk+0x0
0x10033b820: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _main+0x604
0x10033b824: mov      x20, x0
0x10033b828: bl       #0x10031259c  ; _copy_data_ark_directory_path+0x0  ; _main+0x60c
0x10033b82c: mov      x29, x29
0x10033b830: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x614
0x10033b834: mov      x21, x0
0x10033b838: mov      x0, x20
0x10033b83c: mov      x2, x21
0x10033b840: bl       #0x100350c60  ; objc_msgSend$initWithPath:  ; _main+0x624
0x10033b844: mov      x20, x0
0x10033b848: mov      x0, x21
0x10033b84c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x630
0x10033b850: cbz      x20, #0x10033c72c
0x10033b854: mov      x0, x20
0x10033b858: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _main+0x63c
0x10033b85c: mov      x24, x0
0x10033b860: bl       #0x1002eca14  ; _is_internal_build+0x0  ; _main+0x644
0x10033b864: str      x26, [sp, #0x28]
0x10033b868: cbz      w0, #0x10033bb78
0x10033b86c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x10033b870: ldr      x0, [x8, #0x180]  ; -> __mh_execute_header+0x197
0x10033b874: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _main+0x658
0x10033b878: mov      x20, x0
0x10033b87c: ldr      x2, [sp, #0x88]
0x10033b880: bl       #0x100351620  ; objc_msgSend$persistentDomainForName:  ; _main+0x664
0x10033b884: mov      x29, x29
0x10033b888: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x66c
0x10033b88c: mov      x27, x0
0x10033b890: mov      x0, x20
0x10033b894: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x678
0x10033b898: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10033b89c: add      x8, x8, #0x778  ; c@"hH?"
0x10033b8a0: ldr      x23, [x8]  ; -> cf@"DeleteExistingUCRT"
0x10033b8a4: mov      x0, x27
0x10033b8a8: mov      x2, x23
0x10033b8ac: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x690
0x10033b8b0: mov      x29, x29
0x10033b8b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x698
0x10033b8b8: mov      x20, x0
0x10033b8bc: bl       #0x10000240c  ; _isNSNumber+0x0  ; _main+0x6a0
0x10033b8c0: mov      x29, x29
0x10033b8c4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x6a8
0x10033b8c8: mov      x21, x0
0x10033b8cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x6b0
0x10033b8d0: mov      x0, x20
0x10033b8d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x6b8
0x10033b8d8: cbz      x21, #0x10033b944
0x10033b8dc: mov      x0, x27
0x10033b8e0: mov      x2, x23
0x10033b8e4: bl       #0x100351580  ; objc_msgSend$objectForKey:  ; _main+0x6c8
0x10033b8e8: mov      x29, x29
0x10033b8ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _main+0x6d0
0x10033b8f0: mov      x20, x0
0x10033b8f4: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _main+0x6d8
0x10033b8f8: mov      x21, x0
0x10033b8fc: mov      x0, x20
0x10033b900: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _main+0x6e4
0x10033b904: cbz      w21, #0x10033b944
0x10033b908: adrp     x0, #0x1003c2000  ; page 0x1003c2000
0x10033b90c: add      x0, x0, #0xf84  ; c@"perform_boot_initialization_tasks"
0x10033b910: adrp     x2, #0x1003f9000  ; page 0x1003f9000
0x10033b914: add      x2, x2, #0x8c8  ; cf@"OVERRIDE: Deleting existing UCRT (OOB)"
0x10033b918: mov      w1, #0
0x10033b91c: bl       #0x1002d7aec  ; _maLog+0x0  ; _main+0x700