# range_1002fd800_1002fdc00  0x1002fd800..0x1002fdc00  (0x400 bytes, 256 insns)
0x1002fd800: mov      x27, x28
0x1002fd804: mov      x28, x26
0x1002fd808: mov      x26, x23
0x1002fd80c: mov      x23, x20
0x1002fd810: mov      x20, x24
0x1002fd814: ldr      x24, [sp, #0x38]
0x1002fd818: b        #0x1002fd820  ; -> _handle_activate+0x9f0
0x1002fd81c: str      wzr, [sp, #0x4c]
0x1002fd820: ldr      x22, [sp, #0x50]
0x1002fd824: ldr      x2, [x25]
0x1002fd828: mov      x25, x19
0x1002fd82c: mov      x0, x19
0x1002fd830: mov      x1, #0
0x1002fd834: bl       #0x1000020e0  ; -> _data_ark_copy
0x1002fd838: mov      x29, x29
0x1002fd83c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd840: mov      x19, x0
0x1002fd844: adrp     x0, #0x1003b8000
0x1002fd848: add      x0, x0, #0xdb2
0x1002fd84c: str      x19, [sp]
0x1002fd850: adrp     x2, #0x1003f0000
0x1002fd854: add      x2, x2, #0x1e8  ; STR 'Activation State: %@'
0x1002fd858: mov      w1, #0
0x1002fd85c: bl       #0x1002d7aec  ; -> _maLog
0x1002fd860: mov      x0, x19
0x1002fd864: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd868: cbz      x21, #0x1002fd874
0x1002fd86c: mov      x0, x21
0x1002fd870: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002fd874: ldr      x0, [sp, #0x88]
0x1002fd878: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd87c: ldr      x0, [sp, #0x90]
0x1002fd880: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd884: ldr      x0, [sp, #0x80]
0x1002fd888: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd88c: ldr      x0, [sp, #0x98]
0x1002fd890: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd894: mov      x0, x24
0x1002fd898: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd89c: mov      x0, x20
0x1002fd8a0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8a4: ldr      x0, [sp, #0xb0]
0x1002fd8a8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8ac: mov      x0, x26
0x1002fd8b0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8b4: ldr      x0, [sp, #0x68]
0x1002fd8b8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8bc: ldr      x0, [sp, #0x60]
0x1002fd8c0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8c4: mov      x0, x28
0x1002fd8c8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8cc: mov      x0, x23
0x1002fd8d0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8d4: mov      x0, x27
0x1002fd8d8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8dc: mov      x0, x22
0x1002fd8e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8e4: ldr      x0, [sp, #0xa0]
0x1002fd8e8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8ec: ldr      x0, [sp, #0x58]
0x1002fd8f0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8f4: ldr      x0, [sp, #0xa8]
0x1002fd8f8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd8fc: ldr      x0, [sp, #0xb8]
0x1002fd900: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd904: ldr      x0, [sp, #0x70]
0x1002fd908: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd90c: ldr      x0, [sp, #0x78]
0x1002fd910: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd914: mov      x0, x25
0x1002fd918: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fd91c: ldur     x8, [x29, #-0x60]
0x1002fd920: adrp     x9, #0x1003fb000
0x1002fd924: ldr      x9, [x9, #0x4a8]
0x1002fd928: ldr      x9, [x9]
0x1002fd92c: cmp      x9, x8
0x1002fd930: b.ne     #0x1002feaa4
0x1002fd934: ldr      w0, [sp, #0x4c]
0x1002fd938: add      sp, sp, #0x1b0
0x1002fd93c: ldp      x29, x30, [sp, #0x50]
0x1002fd940: ldp      x20, x19, [sp, #0x40]
0x1002fd944: ldp      x22, x21, [sp, #0x30]
0x1002fd948: ldp      x24, x23, [sp, #0x20]
0x1002fd94c: ldp      x26, x25, [sp, #0x10]
0x1002fd950: ldp      x28, x27, [sp], #0x60
0x1002fd954: retab    
0x1002fd958: adrp     x8, #0x1003d1000
0x1002fd95c: add      x8, x8, #0x120
0x1002fd960: ldr      x2, [x8]
0x1002fd964: adrp     x0, #0x1003ba000
0x1002fd968: add      x0, x0, #0x148
0x1002fd96c: adrp     x5, #0x1003ec000
0x1002fd970: add      x5, x5, #0x608  ; STR 'Invalid input.'
0x1002fd974: mov      w1, #0xfc
0x1002fd978: mov      x3, #-1
0x1002fd97c: mov      x4, #0
0x1002fd980: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd984: mov      x29, x29
0x1002fd988: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd98c: mov      x26, x0
0x1002fd990: mov      x27, #0
0x1002fd994: mov      x21, #0
0x1002fd998: mov      x22, #0
0x1002fd99c: b        #0x1002fda48  ; -> _handle_activate+0xc18
0x1002fd9a0: mov      x28, #0
0x1002fd9a4: mov      x25, #0
0x1002fd9a8: mov      x22, #0
0x1002fd9ac: mov      x21, #0
0x1002fd9b0: mov      x23, #0
0x1002fd9b4: mov      x24, #0
0x1002fd9b8: mov      w19, #1
0x1002fd9bc: mov      x26, x20
0x1002fd9c0: b        #0x1002fda64  ; -> _handle_activate+0xc34
0x1002fd9c4: adrp     x8, #0x1003d1000
0x1002fd9c8: add      x8, x8, #0x120
0x1002fd9cc: ldr      x2, [x8]
0x1002fd9d0: adrp     x0, #0x1003ba000
0x1002fd9d4: add      x0, x0, #0x148
0x1002fd9d8: adrp     x5, #0x1003f1000
0x1002fd9dc: add      x5, x5, #0x128  ; STR 'Failed to retrieve regulatory images path.'
0x1002fd9e0: mov      w1, #0x106
0x1002fd9e4: mov      x3, #-1
0x1002fd9e8: mov      x4, #0
0x1002fd9ec: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fd9f0: mov      x29, x29
0x1002fd9f4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fd9f8: mov      x26, x0
0x1002fd9fc: b        #0x1002fda44  ; -> _handle_activate+0xc14
0x1002fda00: adrp     x8, #0x1003d1000
0x1002fda04: add      x8, x8, #0x120
0x1002fda08: ldr      x2, [x8]
0x1002fda0c: str      x27, [sp]
0x1002fda10: adrp     x0, #0x1003ba000
0x1002fda14: add      x0, x0, #0x148
0x1002fda18: adrp     x5, #0x1003ec000
0x1002fda1c: add      x5, x5, #0xa48  ; STR 'Failed to create %@.'
0x1002fda20: mov      w1, #0x10b
0x1002fda24: mov      x3, #-1
0x1002fda28: mov      x4, x19
0x1002fda2c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fda30: mov      x29, x29
0x1002fda34: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fda38: mov      x26, x0
0x1002fda3c: mov      x0, x19
0x1002fda40: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda44: mov      x23, #0
0x1002fda48: mov      x25, #0
0x1002fda4c: mov      x0, x26
0x1002fda50: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002fda54: mov      w19, #0
0x1002fda58: mov      x28, x26
0x1002fda5c: mov      x24, x27
0x1002fda60: ldr      w27, [sp, #0x4c]
0x1002fda64: mov      x0, x28
0x1002fda68: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda6c: mov      x0, x25
0x1002fda70: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda74: mov      x0, x22
0x1002fda78: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda7c: mov      x0, x21
0x1002fda80: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda84: mov      x0, x23
0x1002fda88: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda8c: mov      x0, x24
0x1002fda90: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fda94: ldr      x24, [sp, #0xb8]
0x1002fda98: mov      x0, x24
0x1002fda9c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdaa0: ldr      x23, [sp, #0x30]
0x1002fdaa4: mov      x0, x23
0x1002fdaa8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdaac: mov      x0, x26
0x1002fdab0: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdab4: mov      x22, x0
0x1002fdab8: mov      x0, x20
0x1002fdabc: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdac0: tbz      w19, #0, #0x1002fdb6c
0x1002fdac4: adrp     x8, #0x1003d1000
0x1002fdac8: add      x8, x8, #0x350
0x1002fdacc: ldr      x20, [x8]
0x1002fdad0: adrp     x8, #0x1003d1000
0x1002fdad4: add      x8, x8, #0x348
0x1002fdad8: ldr      x8, [x8]
0x1002fdadc: cmp      w27, #0
0x1002fdae0: csel     x0, x20, x8, ne
0x1002fdae4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdae8: mov      x26, x0
0x1002fdaec: mov      x2, x20
0x1002fdaf0: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1002fdaf4: str      x26, [sp, #0xa0]
0x1002fdaf8: cbz      w0, #0x1002fdbdc
0x1002fdafc: bl       #0x1002ec93c  ; -> _is_product_cellular
0x1002fdb00: cbz      w0, #0x1002fdfbc
0x1002fdb04: adrp     x8, #0x1003d1000
0x1002fdb08: add      x8, x8, #0xa68
0x1002fdb0c: ldr      x2, [x8]
0x1002fdb10: mov      x0, x23
0x1002fdb14: mov      x1, #0
0x1002fdb18: mov      x3, x24
0x1002fdb1c: mov      w4, #0
0x1002fdb20: bl       #0x1002e1788  ; -> _data_ark_set
0x1002fdb24: stur     x22, [x29, #-0xb8]
0x1002fdb28: sub      x3, x29, #0xb8
0x1002fdb2c: mov      x0, x23
0x1002fdb30: ldr      x1, [sp, #0xa8]
0x1002fdb34: mov      x2, x26
0x1002fdb38: bl       #0x1002dd9e0  ; -> _deliver_baseband_ticket
0x1002fdb3c: mov      x21, x0
0x1002fdb40: ldur     x0, [x29, #-0xb8]
0x1002fdb44: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdb48: mov      x20, x0
0x1002fdb4c: mov      x0, x22
0x1002fdb50: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdb54: ldr      x19, [sp, #0x60]
0x1002fdb58: adrp     x25, #0x1003d1000
0x1002fdb5c: add      x25, x25, #0x668
0x1002fdb60: tbz      w21, #0, #0x1002fe33c
0x1002fdb64: mov      x22, x20
0x1002fdb68: b        #0x1002fdfc8  ; -> _handle_activate+0x1198
0x1002fdb6c: adrp     x8, #0x1003d1000
0x1002fdb70: add      x8, x8, #0x120
0x1002fdb74: ldr      x2, [x8]
0x1002fdb78: adrp     x0, #0x1003b8000
0x1002fdb7c: add      x0, x0, #0xdb2
0x1002fdb80: adrp     x5, #0x1003f0000
0x1002fdb84: add      x5, x5, #0x2c8  ; STR 'Failed to store regulatory images.'
0x1002fdb88: mov      w1, #0x1013
0x1002fdb8c: mov      x3, #-1
0x1002fdb90: mov      x4, x22
0x1002fdb94: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002fdb98: mov      x29, x29
0x1002fdb9c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002fdba0: mov      x21, x0
0x1002fdba4: mov      x0, x22
0x1002fdba8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002fdbac: stp      xzr, xzr, [sp, #0x50]
0x1002fdbb0: str      xzr, [sp, #0xa0]
0x1002fdbb4: mov      x27, #0
0x1002fdbb8: mov      x23, #0
0x1002fdbbc: mov      x28, #0
0x1002fdbc0: mov      x26, #0
0x1002fdbc4: mov      x20, #0
0x1002fdbc8: mov      x24, #0
0x1002fdbcc: stp      xzr, xzr, [sp, #0x80]
0x1002fdbd0: str      xzr, [sp, #0x90]
0x1002fdbd4: mov      x22, x21
0x1002fdbd8: b        #0x1002fe328  ; -> _handle_activate+0x14f8
0x1002fdbdc: stur     x22, [x29, #-0xe8]
0x1002fdbe0: sub      x1, x29, #0xe8
0x1002fdbe4: mov      x0, x24
0x1002fdbe8: bl       #0x1002f0120  ; -> _send_activation_record_to_mc
0x1002fdbec: mov      x20, x0
0x1002fdbf0: ldur     x0, [x29, #-0xe8]
0x1002fdbf4: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002fdbf8: mov      x21, x0
0x1002fdbfc: mov      x0, x22
