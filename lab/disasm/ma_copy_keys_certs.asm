# range_1002ef7a4_1002efd74  0x1002ef7a4..0x1002efd74  (0x5d0 bytes, 372 insns)
0x1002ef7a4: pacibsp  
0x1002ef7a8: sub      sp, sp, #0xe0
0x1002ef7ac: stp      x28, x27, [sp, #0x80]
0x1002ef7b0: stp      x26, x25, [sp, #0x90]
0x1002ef7b4: stp      x24, x23, [sp, #0xa0]
0x1002ef7b8: stp      x22, x21, [sp, #0xb0]
0x1002ef7bc: stp      x20, x19, [sp, #0xc0]
0x1002ef7c0: stp      x29, x30, [sp, #0xd0]
0x1002ef7c4: add      x29, sp, #0xd0
0x1002ef7c8: str      x6, [sp, #0x10]
0x1002ef7cc: mov      x25, x5
0x1002ef7d0: mov      x27, x4
0x1002ef7d4: mov      x28, x3
0x1002ef7d8: mov      x26, x2
0x1002ef7dc: mov      x19, x0
0x1002ef7e0: adrp     x8, #0x1003fb000
0x1002ef7e4: ldr      x8, [x8, #0x4a8]
0x1002ef7e8: ldr      x8, [x8]
0x1002ef7ec: stur     x8, [x29, #-0x58]
0x1002ef7f0: stp      xzr, xzr, [sp, #0x50]
0x1002ef7f4: str      xzr, [sp, #0x48]
0x1002ef7f8: adrp     x8, #0x1003d1000
0x1002ef7fc: add      x8, x8, #0x540
0x1002ef800: ldr      x8, [x8]
0x1002ef804: str      x8, [sp, #0x68]
0x1002ef808: adrp     x8, #0x1003fb000
0x1002ef80c: ldr      x8, [x8, #0x198]
0x1002ef810: stur     x8, [x29, #-0x60]
0x1002ef814: adrp     x8, #0x1003fb000
0x1002ef818: ldr      x20, [x8, #0x138]
0x1002ef81c: mov      x0, x1
0x1002ef820: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ef824: mov      x21, x0
0x1002ef828: mov      x0, x19
0x1002ef82c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ef830: mov      x19, x0
0x1002ef834: sub      x2, x29, #0x60
0x1002ef838: add      x3, sp, #0x68
0x1002ef83c: mov      x0, x20
0x1002ef840: mov      w4, #1
0x1002ef844: bl       #0x100350540  ; -> _objc_msgSend$dictionaryWithObjects:forKeys:count:
0x1002ef848: mov      x29, x29
0x1002ef84c: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ef850: mov      x3, x0
0x1002ef854: str      xzr, [sp, #0x40]
0x1002ef858: add      x0, sp, #0x58
0x1002ef85c: add      x5, sp, #0x40
0x1002ef860: mov      x1, x19
0x1002ef864: mov      x2, x21
0x1002ef868: str      x3, [sp, #0x18]
0x1002ef86c: mov      x4, #0
0x1002ef870: bl       #0x1003128a8  ; -> _load_identity
0x1002ef874: mov      x20, x0
0x1002ef878: mov      x0, x21
0x1002ef87c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef880: mov      x0, x19
0x1002ef884: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef888: ldr      x0, [sp, #0x40]
0x1002ef88c: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ef890: mov      x22, x0
0x1002ef894: ldr      x0, [sp, #0x58]
0x1002ef898: cmp      w20, #0
0x1002ef89c: ccmp     x0, #0, #4, ne
0x1002ef8a0: b.ne     #0x1002ef918
0x1002ef8a4: adrp     x8, #0x1003d1000
0x1002ef8a8: add      x8, x8, #0x120
0x1002ef8ac: ldr      x2, [x8]
0x1002ef8b0: adrp     x0, #0x1003b7000
0x1002ef8b4: add      x0, x0, #0x9f2
0x1002ef8b8: adrp     x5, #0x1003ef000
0x1002ef8bc: add      x5, x5, #0x308  ; STR 'Failed to load device identity.'
0x1002ef8c0: mov      w1, #0xb0
0x1002ef8c4: mov      x3, #-1
0x1002ef8c8: mov      x4, x22
0x1002ef8cc: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002ef8d0: mov      x29, x29
0x1002ef8d4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ef8d8: mov      x27, x0
0x1002ef8dc: mov      x24, #0
0x1002ef8e0: mov      x20, #0
0x1002ef8e4: mov      x23, #0
0x1002ef8e8: mov      x25, #0
0x1002ef8ec: mov      x21, #0
0x1002ef8f0: mov      x0, x22
0x1002ef8f4: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef8f8: ldr      x22, [sp, #0x10]
0x1002ef8fc: cbz      x22, #0x1002ef96c
0x1002ef900: mov      x0, x27
0x1002ef904: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002ef908: mov      w26, #0
0x1002ef90c: mov      x19, #0
0x1002ef910: str      x27, [x22]
0x1002ef914: b        #0x1002ef974  ; -> _copy_keys_and_certs+0x1d0
0x1002ef918: cbz      x26, #0x1002efa28
0x1002ef91c: add      x1, sp, #0x50
0x1002ef920: bl       #0x10034e51c  ; -> IMPORT _SecIdentityCopyPrivateKey
0x1002ef924: ldr      x0, [sp, #0x50]
0x1002ef928: cbz      x0, #0x1002efb18
0x1002ef92c: str      x22, [sp, #0x38]
0x1002ef930: adrp     x1, #0x1003b6000
0x1002ef934: add      x1, x1, #0x8cd
0x1002ef938: add      x2, sp, #0x38
0x1002ef93c: bl       #0x1002e8380  ; -> _lockcrypto_create_pem_from_key
0x1002ef940: mov      x29, x29
0x1002ef944: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002ef948: mov      x20, x0
0x1002ef94c: ldr      x0, [sp, #0x38]
0x1002ef950: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002ef954: mov      x19, x0
0x1002ef958: mov      x0, x22
0x1002ef95c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef960: cbz      x20, #0x1002efb44
0x1002ef964: mov      x22, x19
0x1002ef968: b        #0x1002efa2c  ; -> _copy_keys_and_certs+0x288
0x1002ef96c: mov      w26, #0
0x1002ef970: mov      x19, #0
0x1002ef974: mov      x22, x27
0x1002ef978: ldr      x0, [sp, #0x48]
0x1002ef97c: cbz      x0, #0x1002ef984
0x1002ef980: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002ef984: str      xzr, [sp, #0x48]
0x1002ef988: ldr      x0, [sp, #0x50]
0x1002ef98c: cbz      x0, #0x1002ef994
0x1002ef990: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002ef994: str      xzr, [sp, #0x50]
0x1002ef998: cbz      x21, #0x1002ef9a4
0x1002ef99c: mov      x0, x21
0x1002ef9a0: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002ef9a4: ldr      x0, [sp, #0x58]
0x1002ef9a8: cbz      x0, #0x1002ef9b0
0x1002ef9ac: bl       #0x10034e29c  ; -> IMPORT _CFRelease
0x1002ef9b0: str      xzr, [sp, #0x58]
0x1002ef9b4: ldr      x0, [sp, #0x18]
0x1002ef9b8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef9bc: mov      x0, x22
0x1002ef9c0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef9c4: mov      x0, x25
0x1002ef9c8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef9cc: mov      x0, x23
0x1002ef9d0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef9d4: mov      x0, x19
0x1002ef9d8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef9dc: mov      x0, x20
0x1002ef9e0: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef9e4: mov      x0, x24
0x1002ef9e8: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002ef9ec: ldur     x8, [x29, #-0x58]
0x1002ef9f0: adrp     x9, #0x1003fb000
0x1002ef9f4: ldr      x9, [x9, #0x4a8]
0x1002ef9f8: ldr      x9, [x9]
0x1002ef9fc: cmp      x9, x8
0x1002efa00: b.ne     #0x1002efd70
0x1002efa04: mov      x0, x26
0x1002efa08: ldp      x29, x30, [sp, #0xd0]
0x1002efa0c: ldp      x20, x19, [sp, #0xc0]
0x1002efa10: ldp      x22, x21, [sp, #0xb0]
0x1002efa14: ldp      x24, x23, [sp, #0xa0]
0x1002efa18: ldp      x26, x25, [sp, #0x90]
0x1002efa1c: ldp      x28, x27, [sp, #0x80]
0x1002efa20: add      sp, sp, #0xe0
0x1002efa24: retab    
0x1002efa28: mov      x20, #0
0x1002efa2c: orr      x8, x28, x27
0x1002efa30: cbz      x8, #0x1002efa9c
0x1002efa34: ldr      x0, [sp, #0x58]
0x1002efa38: add      x1, sp, #0x48
0x1002efa3c: bl       #0x10034e50c  ; -> IMPORT _SecIdentityCopyCertificate
0x1002efa40: ldr      x0, [sp, #0x48]
0x1002efa44: cbz      x0, #0x1002efb94
0x1002efa48: cbz      x27, #0x1002efbd4
0x1002efa4c: bl       #0x10034e45c  ; -> IMPORT _SecCertificateCopyData
0x1002efa50: mov      x23, x0
0x1002efa54: cbz      x0, #0x1002efcb0
0x1002efa58: str      x22, [sp, #0x30]
0x1002efa5c: adrp     x1, #0x1003b4000
0x1002efa60: add      x1, x1, #0x9d5
0x1002efa64: add      x2, sp, #0x30
0x1002efa68: mov      x0, x23
0x1002efa6c: bl       #0x1002e8510  ; -> _lockcrypto_create_pem
0x1002efa70: mov      x29, x29
0x1002efa74: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002efa78: mov      x24, x0
0x1002efa7c: ldr      x0, [sp, #0x30]
0x1002efa80: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002efa84: mov      x19, x0
0x1002efa88: mov      x0, x22
0x1002efa8c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002efa90: cbz      x24, #0x1002efcf8
0x1002efa94: mov      x22, x19
0x1002efa98: b        #0x1002efbdc  ; -> _copy_keys_and_certs+0x438
0x1002efa9c: str      x25, [sp, #8]
0x1002efaa0: mov      x24, #0
0x1002efaa4: mov      x19, #0
0x1002efaa8: mov      x23, #0
0x1002efaac: mov      x25, #0
0x1002efab0: mov      x21, #0
0x1002efab4: cbz      x26, #0x1002efac8
0x1002efab8: cbz      x20, #0x1002efac8
0x1002efabc: mov      x0, x20
0x1002efac0: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002efac4: str      x20, [x26]
0x1002efac8: cbz      x28, #0x1002efadc
0x1002efacc: cbz      x19, #0x1002efadc
0x1002efad0: mov      x0, x19
0x1002efad4: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002efad8: str      x19, [x28]
0x1002efadc: cbz      x27, #0x1002efaf0
0x1002efae0: cbz      x24, #0x1002efaf0
0x1002efae4: mov      x0, x24
0x1002efae8: bl       #0x10034f02c  ; -> IMPORT _objc_retainAutorelease
0x1002efaec: str      x24, [x27]
0x1002efaf0: mov      w26, #1
0x1002efaf4: ldr      x8, [sp, #8]
0x1002efaf8: cbz      x8, #0x1002ef978
0x1002efafc: ldr      x0, [sp, #0x58]
0x1002efb00: cbz      x0, #0x1002ef978
0x1002efb04: bl       #0x10034e2ac  ; -> IMPORT _CFRetain
0x1002efb08: ldr      x8, [sp, #0x58]
0x1002efb0c: ldr      x9, [sp, #8]
0x1002efb10: str      x8, [x9]
0x1002efb14: b        #0x1002ef978  ; -> _copy_keys_and_certs+0x1d4
0x1002efb18: adrp     x8, #0x1003d1000
0x1002efb1c: add      x8, x8, #0x120
0x1002efb20: ldr      x2, [x8]
0x1002efb24: adrp     x0, #0x1003b7000
0x1002efb28: add      x0, x0, #0x9f2
0x1002efb2c: adrp     x5, #0x1003ef000
0x1002efb30: add      x5, x5, #0x328  ; STR 'Failed to copy private key.'
0x1002efb34: mov      w1, #0xb7
0x1002efb38: mov      x3, #-1
0x1002efb3c: mov      x4, #0
0x1002efb40: b        #0x1002ef8cc  ; -> _copy_keys_and_certs+0x128
0x1002efb44: adrp     x8, #0x1003d1000
0x1002efb48: add      x8, x8, #0x120
0x1002efb4c: ldr      x2, [x8]
0x1002efb50: adrp     x0, #0x1003b7000
0x1002efb54: add      x0, x0, #0x9f2
0x1002efb58: adrp     x5, #0x1003ef000
0x1002efb5c: add      x5, x5, #0x348  ; STR 'Failed to create pem data for private key.'
0x1002efb60: mov      w1, #0xbd
0x1002efb64: mov      x3, #-1
0x1002efb68: mov      x4, x19
0x1002efb6c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002efb70: mov      x29, x29
0x1002efb74: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002efb78: mov      x27, x0
0x1002efb7c: mov      x24, #0
0x1002efb80: mov      x23, #0
0x1002efb84: mov      x25, #0
0x1002efb88: mov      x21, #0
0x1002efb8c: mov      x22, x19
0x1002efb90: b        #0x1002ef8f0  ; -> _copy_keys_and_certs+0x14c
0x1002efb94: adrp     x8, #0x1003d1000
0x1002efb98: add      x8, x8, #0x120
0x1002efb9c: ldr      x2, [x8]
0x1002efba0: adrp     x0, #0x1003b7000
0x1002efba4: add      x0, x0, #0x9f2
0x1002efba8: adrp     x5, #0x1003ef000
0x1002efbac: add      x5, x5, #0x368  ; STR 'Failed to copy certificate from device identity.'
0x1002efbb0: mov      w1, #0xc5
0x1002efbb4: mov      x3, #-1
0x1002efbb8: mov      x4, #0
0x1002efbbc: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002efbc0: mov      x29, x29
0x1002efbc4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002efbc8: mov      x27, x0
0x1002efbcc: mov      x24, #0
0x1002efbd0: b        #0x1002ef8e4  ; -> _copy_keys_and_certs+0x140
0x1002efbd4: mov      x24, #0
0x1002efbd8: mov      x23, #0
0x1002efbdc: str      x25, [sp, #8]
0x1002efbe0: cbz      x28, #0x1002efcf0
0x1002efbe4: ldr      x8, [sp, #0x48]
0x1002efbe8: str      x8, [sp, #0x60]
0x1002efbec: adrp     x8, #0x1003fb000
0x1002efbf0: ldr      x0, [x8, #0x118]
0x1002efbf4: add      x2, sp, #0x60
0x1002efbf8: mov      w3, #1
0x1002efbfc: bl       #0x10034f9c0  ; -> _objc_msgSend$arrayWithObjects:count:
0x1002efc00: mov      x29, x29
0x1002efc04: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002efc08: mov      x25, x0
0x1002efc0c: str      x22, [sp, #0x28]
0x1002efc10: add      x1, sp, #0x28
0x1002efc14: bl       #0x1002e9158  ; -> _lockcrypto_extract_public
0x1002efc18: mov      x21, x0
0x1002efc1c: ldr      x0, [sp, #0x28]
0x1002efc20: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002efc24: mov      x19, x0
0x1002efc28: mov      x0, x22
0x1002efc2c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002efc30: cbz      x21, #0x1002efd34
0x1002efc34: str      x19, [sp, #0x20]
0x1002efc38: adrp     x1, #0x1003b6000
0x1002efc3c: add      x1, x1, #0x898
0x1002efc40: add      x2, sp, #0x20
0x1002efc44: mov      x0, x21
0x1002efc48: bl       #0x1002e8380  ; -> _lockcrypto_create_pem_from_key
0x1002efc4c: mov      x29, x29
0x1002efc50: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002efc54: str      x19, [sp]
0x1002efc58: mov      x19, x0
0x1002efc5c: ldr      x0, [sp, #0x20]
0x1002efc60: bl       #0x10034f01c  ; -> IMPORT _objc_retain
0x1002efc64: mov      x22, x0
0x1002efc68: ldr      x0, [sp]
0x1002efc6c: bl       #0x10034f00c  ; -> IMPORT _objc_release
0x1002efc70: cbnz     x19, #0x1002efab4
0x1002efc74: adrp     x8, #0x1003d1000
0x1002efc78: add      x8, x8, #0x120
0x1002efc7c: ldr      x2, [x8]
0x1002efc80: adrp     x0, #0x1003b7000
0x1002efc84: add      x0, x0, #0x9f2
0x1002efc88: adrp     x5, #0x1003ef000
0x1002efc8c: add      x5, x5, #0x3c8  ; STR 'Failed to create pem data for public key.'
0x1002efc90: mov      w1, #0xe5
0x1002efc94: mov      x3, #-1
0x1002efc98: mov      x4, x22
0x1002efc9c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002efca0: mov      x29, x29
0x1002efca4: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002efca8: mov      x27, x0
0x1002efcac: b        #0x1002ef8f0  ; -> _copy_keys_and_certs+0x14c
0x1002efcb0: adrp     x8, #0x1003d1000
0x1002efcb4: add      x8, x8, #0x120
0x1002efcb8: ldr      x2, [x8]
0x1002efcbc: adrp     x0, #0x1003b7000
0x1002efcc0: add      x0, x0, #0x9f2
0x1002efcc4: adrp     x5, #0x1003ed000
0x1002efcc8: add      x5, x5, #0x1e8  ; STR 'Failed to copy certificate data.'
0x1002efccc: mov      w1, #0xcc
0x1002efcd0: mov      x3, #-1
0x1002efcd4: mov      x4, #0
0x1002efcd8: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002efcdc: mov      x29, x29
0x1002efce0: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002efce4: mov      x27, x0
0x1002efce8: mov      x24, #0
0x1002efcec: b        #0x1002ef8e8  ; -> _copy_keys_and_certs+0x144
0x1002efcf0: mov      x19, #0
0x1002efcf4: b        #0x1002efaac  ; -> _copy_keys_and_certs+0x308
0x1002efcf8: adrp     x8, #0x1003d1000
0x1002efcfc: add      x8, x8, #0x120
0x1002efd00: ldr      x2, [x8]
0x1002efd04: adrp     x0, #0x1003b7000
0x1002efd08: add      x0, x0, #0x9f2
0x1002efd0c: adrp     x5, #0x1003ef000
0x1002efd10: add      x5, x5, #0x388  ; STR 'Failed to create pem data for certificate.'
0x1002efd14: mov      w1, #0xd2
0x1002efd18: mov      x3, #-1
0x1002efd1c: mov      x4, x19
0x1002efd20: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002efd24: mov      x29, x29
0x1002efd28: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002efd2c: mov      x27, x0
0x1002efd30: b        #0x1002efb84  ; -> _copy_keys_and_certs+0x3e0
0x1002efd34: adrp     x8, #0x1003d1000
0x1002efd38: add      x8, x8, #0x120
0x1002efd3c: ldr      x2, [x8]
0x1002efd40: adrp     x0, #0x1003b7000
0x1002efd44: add      x0, x0, #0x9f2
0x1002efd48: adrp     x5, #0x1003ef000
0x1002efd4c: add      x5, x5, #0x3a8  ; STR 'Failed to extract public key from certificate chain.'
0x1002efd50: mov      w1, #0xdf
0x1002efd54: mov      x3, #-1
0x1002efd58: mov      x4, x19
0x1002efd5c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1002efd60: mov      x29, x29
0x1002efd64: bl       #0x10034f04c  ; -> IMPORT _objc_retainAutoreleasedReturnValue
0x1002efd68: mov      x27, x0
0x1002efd6c: b        #0x1002efb8c  ; -> _copy_keys_and_certs+0x3e8
0x1002efd70: bl       #0x10034e80c  ; -> IMPORT ___stack_chk_fail
