0x1002e1788: pacibsp  
0x1002e178c: sub      sp, sp, #0xb0
0x1002e1790: stp      x24, x23, [sp, #0x70]
0x1002e1794: stp      x22, x21, [sp, #0x80]
0x1002e1798: stp      x20, x19, [sp, #0x90]
0x1002e179c: stp      x29, x30, [sp, #0xa0]
0x1002e17a0: add      x29, sp, #0xa0
0x1002e17a4: mov      x23, x4
0x1002e17a8: mov      x22, x3
0x1002e17ac: mov      x21, x2
0x1002e17b0: mov      x20, x1
0x1002e17b4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_set+0x2c
0x1002e17b8: mov      x19, x0
0x1002e17bc: mov      x0, x20
0x1002e17c0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_set+0x38
0x1002e17c4: mov      x20, x0
0x1002e17c8: mov      x0, x21
0x1002e17cc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_set+0x44
0x1002e17d0: mov      x21, x0
0x1002e17d4: mov      x0, x22
0x1002e17d8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_set+0x50
0x1002e17dc: mov      x22, x0
0x1002e17e0: add      x8, sp, #0x50
0x1002e17e4: stp      xzr, x8, [sp, #0x50]
0x1002e17e8: adrp     x8, #0x100353000  ; page 0x100353000
0x1002e17ec: ldr      d0, [x8, #0xf40]
0x1002e17f0: str      d0, [sp, #0x60]
0x1002e17f4: strb     wzr, [sp, #0x68]
0x1002e17f8: cbz      x19, #0x1002e18cc
0x1002e17fc: mov      x0, x19
0x1002e1800: bl       #0x100351780  ; objc_msgSend$queue  ; _data_ark_set+0x78
0x1002e1804: mov      x29, x29
0x1002e1808: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _data_ark_set+0x80
0x1002e180c: mov      x24, x0
0x1002e1810: mov      x8, sp
0x1002e1814: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002e1818: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002e181c: mov      x17, x8
0x1002e1820: movk     x17, #0x6ae1, lsl #48
0x1002e1824: pacda    x16, x17
0x1002e1828: str      x16, [sp]
0x1002e182c: adrp     x9, #0x100353000  ; page 0x100353000
0x1002e1830: ldr      d0, [x9, #0x8a0]
0x1002e1834: str      d0, [sp, #8]
0x1002e1838: add      x8, x8, #0x10
0x1002e183c: adrp     x16, #0x1002e1000  ; page 0x1002e1000
0x1002e1840: add      x16, x16, #0x930  ; ___data_ark_set_block_invoke+0x0
0x1002e1844: pacia    x16, x8
0x1002e1848: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002e184c: add      x8, x8, #0x1e0  ; ___block_descriptor_73_e8_32s40s48s56s64r_e5_v8?0l+0x0
0x1002e1850: stp      x16, x8, [sp, #0x10]
0x1002e1854: mov      x0, x19
0x1002e1858: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_set+0xd0
0x1002e185c: str      x0, [sp, #0x20]
0x1002e1860: mov      x0, x22
0x1002e1864: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_set+0xdc
0x1002e1868: str      x0, [sp, #0x28]
0x1002e186c: mov      x0, x20
0x1002e1870: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_set+0xe8
0x1002e1874: str      x0, [sp, #0x30]
0x1002e1878: mov      x0, x21
0x1002e187c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_set+0xf4
0x1002e1880: strb     w23, [sp, #0x48]
0x1002e1884: add      x8, sp, #0x50
0x1002e1888: stp      x0, x8, [sp, #0x38]
0x1002e188c: mov      x1, sp
0x1002e1890: mov      x0, x24
0x1002e1894: bl       #0x10034ecac  ; __merge_dict_cb.cold.1+0xaec  ; _data_ark_set+0x10c
0x1002e1898: mov      x0, x24
0x1002e189c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_set+0x114
0x1002e18a0: ldr      x8, [sp, #0x58]
0x1002e18a4: ldrb     w23, [x8, #0x18]
0x1002e18a8: ldr      x0, [sp, #0x38]
0x1002e18ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_set+0x124
0x1002e18b0: ldr      x0, [sp, #0x30]
0x1002e18b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_set+0x12c
0x1002e18b8: ldr      x0, [sp, #0x28]
0x1002e18bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_set+0x134
0x1002e18c0: ldr      x0, [sp, #0x20]
0x1002e18c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_set+0x13c
0x1002e18c8: b        #0x1002e18d0
0x1002e18cc: mov      w23, #0
0x1002e18d0: add      x0, sp, #0x50
0x1002e18d4: mov      w1, #8
0x1002e18d8: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _data_ark_set+0x150
0x1002e18dc: mov      x0, x22
0x1002e18e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_set+0x158
0x1002e18e4: mov      x0, x21
0x1002e18e8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_set+0x160
0x1002e18ec: mov      x0, x20
0x1002e18f0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_set+0x168
0x1002e18f4: mov      x0, x19
0x1002e18f8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_set+0x170
0x1002e18fc: and      w0, w23, #1
0x1002e1900: ldp      x29, x30, [sp, #0xa0]
0x1002e1904: ldp      x20, x19, [sp, #0x90]
0x1002e1908: ldp      x22, x21, [sp, #0x80]
0x1002e190c: ldp      x24, x23, [sp, #0x70]
0x1002e1910: add      sp, sp, #0xb0
0x1002e1914: retab    
0x1002e1918: mov      x19, x0
0x1002e191c: add      x0, sp, #0x50
0x1002e1920: mov      w1, #8
0x1002e1924: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _data_ark_set+0x19c
0x1002e1928: mov      x0, x19
0x1002e192c: bl       #0x10034e7cc  ; __merge_dict_cb.cold.1+0x60c  ; _data_ark_set+0x1a4
0x1002e1930: pacibsp  
0x1002e1934: stp      x26, x25, [sp, #-0x50]!
0x1002e1938: stp      x24, x23, [sp, #0x10]
0x1002e193c: stp      x22, x21, [sp, #0x20]
0x1002e1940: stp      x20, x19, [sp, #0x30]
0x1002e1944: stp      x29, x30, [sp, #0x40]
0x1002e1948: add      x29, sp, #0x40
0x1002e194c: mov      x20, x0