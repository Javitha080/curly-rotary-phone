0x1002fd9c0: b        #0x1002fda64
0x1002fd9c4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fd9c8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fd9cc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fd9d0: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x1002fd9d4: add      x0, x0, #0x148  ; c@"store_regulatory_images"
0x1002fd9d8: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x1002fd9dc: add      x5, x5, #0x128  ; cf@"Failed to retrieve regulatory images path."
0x1002fd9e0: mov      w1, #0x106
0x1002fd9e4: mov      x3, #-1
0x1002fd9e8: mov      x4, #0
0x1002fd9ec: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0xbbc
0x1002fd9f0: mov      x29, x29
0x1002fd9f4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0xbc4
0x1002fd9f8: mov      x26, x0
0x1002fd9fc: b        #0x1002fda44
0x1002fda00: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fda04: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fda08: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fda0c: str      x27, [sp]
0x1002fda10: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x1002fda14: add      x0, x0, #0x148  ; c@"store_regulatory_images"
0x1002fda18: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002fda1c: add      x5, x5, #0xa48  ; cf@"Failed to create %@."
0x1002fda20: mov      w1, #0x10b
0x1002fda24: mov      x3, #-1
0x1002fda28: mov      x4, x19
0x1002fda2c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _handle_activate+0xbfc
0x1002fda30: mov      x29, x29
0x1002fda34: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_activate+0xc04
0x1002fda38: mov      x26, x0
0x1002fda3c: mov      x0, x19
0x1002fda40: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc10
0x1002fda44: mov      x23, #0
0x1002fda48: mov      x25, #0
0x1002fda4c: mov      x0, x26
0x1002fda50: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _handle_activate+0xc20
0x1002fda54: mov      w19, #0
0x1002fda58: mov      x28, x26
0x1002fda5c: mov      x24, x27
0x1002fda60: ldr      w27, [sp, #0x4c]
0x1002fda64: mov      x0, x28
0x1002fda68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc38
0x1002fda6c: mov      x0, x25
0x1002fda70: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc40
0x1002fda74: mov      x0, x22
0x1002fda78: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc48
0x1002fda7c: mov      x0, x21
0x1002fda80: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc50
0x1002fda84: mov      x0, x23
0x1002fda88: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc58
0x1002fda8c: mov      x0, x24
0x1002fda90: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc60
0x1002fda94: ldr      x24, [sp, #0xb8]
0x1002fda98: mov      x0, x24
0x1002fda9c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc6c
0x1002fdaa0: ldr      x23, [sp, #0x30]
0x1002fdaa4: mov      x0, x23
0x1002fdaa8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc78
0x1002fdaac: mov      x0, x26
0x1002fdab0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0xc80
0x1002fdab4: mov      x22, x0
0x1002fdab8: mov      x0, x20
0x1002fdabc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xc8c
0x1002fdac0: tbz      w19, #0, #0x1002fdb6c
0x1002fdac4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fdac8: add      x8, x8, #0x350  ; _kMAActivationStateFactoryActivated+0x0
0x1002fdacc: ldr      x20, [x8]  ; -> cf@"FactoryActivated"
0x1002fdad0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fdad4: add      x8, x8, #0x348  ; c@"h8?"
0x1002fdad8: ldr      x8, [x8]  ; -> cf@"Activated"
0x1002fdadc: cmp      w27, #0
0x1002fdae0: csel     x0, x20, x8, ne
0x1002fdae4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0xcb4
0x1002fdae8: mov      x26, x0
0x1002fdaec: mov      x2, x20
0x1002fdaf0: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _handle_activate+0xcc0
0x1002fdaf4: str      x26, [sp, #0xa0]
0x1002fdaf8: cbz      w0, #0x1002fdbdc
0x1002fdafc: bl       #0x1002ec93c  ; _is_product_cellular+0x0  ; _handle_activate+0xccc
0x1002fdb00: cbz      w0, #0x1002fdfbc
0x1002fdb04: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fdb08: add      x8, x8, #0xa68  ; _kMATemporalActivationRecord+0x0
0x1002fdb0c: ldr      x2, [x8]  ; -> cf@"TemporalActivationRecord"
0x1002fdb10: mov      x0, x23
0x1002fdb14: mov      x1, #0
0x1002fdb18: mov      x3, x24
0x1002fdb1c: mov      w4, #0
0x1002fdb20: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _handle_activate+0xcf0
0x1002fdb24: stur     x22, [x29, #-0xb8]
0x1002fdb28: sub      x3, x29, #0xb8
0x1002fdb2c: mov      x0, x23
0x1002fdb30: ldr      x1, [sp, #0xa8]
0x1002fdb34: mov      x2, x26
0x1002fdb38: bl       #0x1002dd9e0  ; _deliver_baseband_ticket+0x0  ; _handle_activate+0xd08
0x1002fdb3c: mov      x21, x0
0x1002fdb40: ldur     x0, [x29, #-0xb8]
0x1002fdb44: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_activate+0xd14
0x1002fdb48: mov      x20, x0
0x1002fdb4c: mov      x0, x22
0x1002fdb50: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_activate+0xd20
0x1002fdb54: ldr      x19, [sp, #0x60]
0x1002fdb58: adrp     x25, #0x1003d1000  ; page 0x1003d1000
0x1002fdb5c: add      x25, x25, #0x668  ; c@"hD?"
0x1002fdb60: tbz      w21, #0, #0x1002fe33c
0x1002fdb64: mov      x22, x20
0x1002fdb68: b        #0x1002fdfc8
0x1002fdb6c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fdb70: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fdb74: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fdb78: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fdb7c: add      x0, x0, #0xdb2  ; c@"handle_activate"