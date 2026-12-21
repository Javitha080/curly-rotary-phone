0x1002ea9fc: pacibsp  
0x1002eaa00: sub      sp, sp, #0x130
0x1002eaa04: stp      x28, x27, [sp, #0xd0]
0x1002eaa08: stp      x26, x25, [sp, #0xe0]
0x1002eaa0c: stp      x24, x23, [sp, #0xf0]
0x1002eaa10: stp      x22, x21, [sp, #0x100]
0x1002eaa14: stp      x20, x19, [sp, #0x110]
0x1002eaa18: stp      x29, x30, [sp, #0x120]
0x1002eaa1c: add      x29, sp, #0x120
0x1002eaa20: mov      x20, x2
0x1002eaa24: mov      x22, x1
0x1002eaa28: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002eaa2c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002eaa30: ldr      x8, [x8]
0x1002eaa34: stur     x8, [x29, #-0x60]
0x1002eaa38: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_decode_pems+0x3c
0x1002eaa3c: mov      x19, x0
0x1002eaa40: movi     v0.2d, #0000000000000000
0x1002eaa44: stp      q0, q0, [sp, #0xa0]
0x1002eaa48: stp      q0, q0, [sp, #0x80]
0x1002eaa4c: stp      q0, q0, [sp, #0x60]
0x1002eaa50: stp      q0, q0, [sp, #0x40]
0x1002eaa54: stp      q0, q0, [sp, #0x20]
0x1002eaa58: cbz      x0, #0x1002eab9c
0x1002eaa5c: cbz      x22, #0x1002eab9c
0x1002eaa60: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002eaa64: ldr      x0, [x8, #0x150]  ; -> __mh_execute_header+0x191
0x1002eaa68: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _lockcrypto_decode_pems+0x6c
0x1002eaa6c: cbz      x0, #0x1002eabc0
0x1002eaa70: mov      x27, x0
0x1002eaa74: str      x20, [sp, #0x10]
0x1002eaa78: mov      x0, x19
0x1002eaa7c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_decode_pems+0x80
0x1002eaa80: bl       #0x10034fae0  ; objc_msgSend$bytes  ; _lockcrypto_decode_pems+0x84
0x1002eaa84: mov      x25, x0
0x1002eaa88: str      x19, [sp, #0x18]
0x1002eaa8c: mov      x0, x19
0x1002eaa90: bl       #0x1003511c0  ; objc_msgSend$length  ; _lockcrypto_decode_pems+0x94
0x1002eaa94: mov      x28, #0
0x1002eaa98: cbz      x25, #0x1002eac18
0x1002eaa9c: mov      x24, x0
0x1002eaaa0: cmp      x0, #1
0x1002eaaa4: b.lt     #0x1002eac18
0x1002eaaa8: mov      x23, #0
0x1002eaaac: str      x22, [sp]
0x1002eaab0: add      x0, sp, #0x70
0x1002eaab4: mov      w1, #0x50
0x1002eaab8: adrp     x2, #0x1003b6000  ; page 0x1003b6000
0x1002eaabc: add      x2, x2, #0xcdb  ; _numICDPRoots+0x28d9
0x1002eaac0: bl       #0x10034f23c  ; __merge_dict_cb.cold.1+0x107c  ; _lockcrypto_decode_pems+0xc4
0x1002eaac4: mov      x21, x0
0x1002eaac8: str      x22, [sp]
0x1002eaacc: add      x0, sp, #0x20
0x1002eaad0: mov      w1, #0x50
0x1002eaad4: adrp     x2, #0x1003b6000  ; page 0x1003b6000
0x1002eaad8: add      x2, x2, #0xcef  ; _numICDPRoots+0x28ed
0x1002eaadc: bl       #0x10034f23c  ; __merge_dict_cb.cold.1+0x107c  ; _lockcrypto_decode_pems+0xe0
0x1002eaae0: mov      x26, x0
0x1002eaae4: add      x1, sp, #0x70
0x1002eaae8: mov      x0, x25
0x1002eaaec: mov      x2, x24
0x1002eaaf0: bl       #0x10034f28c  ; __merge_dict_cb.cold.1+0x10cc  ; _lockcrypto_decode_pems+0xf4
0x1002eaaf4: mov      x28, x0
0x1002eaaf8: add      x1, sp, #0x20
0x1002eaafc: mov      x0, x25
0x1002eab00: mov      x2, x24
0x1002eab04: bl       #0x10034f28c  ; __merge_dict_cb.cold.1+0x10cc  ; _lockcrypto_decode_pems+0x108
0x1002eab08: cbz      x28, #0x1002eac14
0x1002eab0c: mov      x20, x0
0x1002eab10: cbz      x0, #0x1002eac14
0x1002eab14: add      x21, x28, w21, sxtw
0x1002eab18: subs     x28, x20, x21
0x1002eab1c: b.ls     #0x1002eac40
0x1002eab20: adrp     x19, #0x1003fb000  ; page 0x1003fb000
0x1002eab24: ldr      x0, [x19, #0x128]  ; -> __mh_execute_header+0x18c
0x1002eab28: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _lockcrypto_decode_pems+0x12c
0x1002eab2c: mov      x2, x21
0x1002eab30: mov      x3, x28
0x1002eab34: mov      w4, #0
0x1002eab38: bl       #0x100350ae0  ; objc_msgSend$initWithBytesNoCopy:length:freeWhenDone:  ; _lockcrypto_decode_pems+0x13c
0x1002eab3c: mov      x21, x0
0x1002eab40: ldr      x0, [x19, #0x128]  ; -> __mh_execute_header+0x18c
0x1002eab44: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _lockcrypto_decode_pems+0x148
0x1002eab48: mov      x2, x21
0x1002eab4c: mov      w3, #1
0x1002eab50: bl       #0x100350a20  ; objc_msgSend$initWithBase64EncodedData:options:  ; _lockcrypto_decode_pems+0x154
0x1002eab54: mov      x28, x0
0x1002eab58: mov      x0, x23
0x1002eab5c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pems+0x160
0x1002eab60: cbz      x28, #0x1002eac7c
0x1002eab64: sxtw     x23, w26
0x1002eab68: mov      x0, x27
0x1002eab6c: mov      x2, x28
0x1002eab70: bl       #0x10034f7a0  ; objc_msgSend$addObject:  ; _lockcrypto_decode_pems+0x174
0x1002eab74: add      x26, x20, x23
0x1002eab78: add      x8, x24, x25
0x1002eab7c: sub      x24, x8, x26
0x1002eab80: mov      x0, x21
0x1002eab84: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pems+0x188
0x1002eab88: mov      x25, x26
0x1002eab8c: mov      x23, x28
0x1002eab90: cmp      x24, #0
0x1002eab94: b.gt     #0x1002eaaac
0x1002eab98: b        #0x1002eac18
0x1002eab9c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eaba0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eaba4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eaba8: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eabac: add      x0, x0, #0xdb2  ; c@"lockcrypto_decode_pems"
0x1002eabb0: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002eabb4: add      x5, x5, #0xea8  ; cf@"Invalid input(s)."
0x1002eabb8: mov      w1, #0x603
0x1002eabbc: b        #0x1002eabe0
0x1002eabc0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eabc4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eabc8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eabcc: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eabd0: add      x0, x0, #0xdb2  ; c@"lockcrypto_decode_pems"
0x1002eabd4: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002eabd8: add      x5, x5, #0x768  ; cf@"Failed to allocate array."
0x1002eabdc: mov      w1, #0x609
0x1002eabe0: mov      x3, #-1
0x1002eabe4: mov      x4, #0
0x1002eabe8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_decode_pems+0x1ec
0x1002eabec: mov      x29, x29
0x1002eabf0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_decode_pems+0x1f4
0x1002eabf4: mov      x22, x0
0x1002eabf8: mov      x28, #0
0x1002eabfc: cbz      x20, #0x1002eacd8
0x1002eac00: mov      x0, x22
0x1002eac04: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_decode_pems+0x208
0x1002eac08: mov      x27, #0
0x1002eac0c: str      x22, [x20]
0x1002eac10: b        #0x1002eacdc
0x1002eac14: mov      x28, x23
0x1002eac18: mov      x0, x27
0x1002eac1c: bl       #0x100350020  ; objc_msgSend$count  ; _lockcrypto_decode_pems+0x220
0x1002eac20: cbz      x0, #0x1002eac30
0x1002eac24: mov      x22, #0
0x1002eac28: ldr      x19, [sp, #0x18]
0x1002eac2c: b        #0x1002eacdc
0x1002eac30: mov      x0, x27
0x1002eac34: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pems+0x238
0x1002eac38: mov      x22, #0
0x1002eac3c: b        #0x1002eacd0
0x1002eac40: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eac44: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eac48: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eac4c: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eac50: add      x0, x0, #0xdb2  ; c@"lockcrypto_decode_pems"
0x1002eac54: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eac58: add      x5, x5, #0x8e8  ; cf@"Invalid pem data."
0x1002eac5c: mov      w1, #0x623
0x1002eac60: mov      x3, #-1
0x1002eac64: mov      x4, #0
0x1002eac68: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_decode_pems+0x26c
0x1002eac6c: mov      x29, x29
0x1002eac70: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_decode_pems+0x274
0x1002eac74: mov      x22, x0
0x1002eac78: b        #0x1002eacc4
0x1002eac7c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eac80: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eac84: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eac88: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eac8c: add      x0, x0, #0xdb2  ; c@"lockcrypto_decode_pems"
0x1002eac90: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eac94: add      x5, x5, #0x908  ; cf@"Failed to decode data."
0x1002eac98: mov      w1, #0x62d
0x1002eac9c: mov      x3, #-1
0x1002eaca0: mov      x4, #0
0x1002eaca4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_decode_pems+0x2a8
0x1002eaca8: mov      x29, x29
0x1002eacac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_decode_pems+0x2b0
0x1002eacb0: mov      x22, x0
0x1002eacb4: mov      x0, x27
0x1002eacb8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pems+0x2bc
0x1002eacbc: mov      x23, #0
0x1002eacc0: mov      x27, x21
0x1002eacc4: mov      x0, x27
0x1002eacc8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pems+0x2cc
0x1002eaccc: mov      x28, x23
0x1002eacd0: ldp      x20, x19, [sp, #0x10]
0x1002eacd4: cbnz     x20, #0x1002eac00
0x1002eacd8: mov      x27, #0
0x1002eacdc: mov      x0, x22
0x1002eace0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pems+0x2e4
0x1002eace4: mov      x0, x28
0x1002eace8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pems+0x2ec
0x1002eacec: mov      x0, x19
0x1002eacf0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pems+0x2f4
0x1002eacf4: ldur     x8, [x29, #-0x60]
0x1002eacf8: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002eacfc: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002ead00: ldr      x9, [x9]
0x1002ead04: cmp      x9, x8
0x1002ead08: b.ne     #0x1002ead40
0x1002ead0c: mov      x0, x27
0x1002ead10: ldp      x29, x30, [sp, #0x120]
0x1002ead14: ldp      x20, x19, [sp, #0x110]
0x1002ead18: ldp      x22, x21, [sp, #0x100]
0x1002ead1c: ldp      x24, x23, [sp, #0xf0]
0x1002ead20: ldp      x26, x25, [sp, #0xe0]
0x1002ead24: ldp      x28, x27, [sp, #0xd0]
0x1002ead28: add      sp, sp, #0x130
0x1002ead2c: autibsp  
0x1002ead30: eor      x16, x30, x30, lsl #1
0x1002ead34: tbz      x16, #0x3e, #0x1002ead3c
0x1002ead38: brk      #0xc471
0x1002ead3c: b        #0x10034ef5c
0x1002ead40: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _lockcrypto_decode_pems+0x344
0x1002ead44: pacibsp  
0x1002ead48: sub      sp, sp, #0x60
0x1002ead4c: stp      x26, x25, [sp, #0x10]
0x1002ead50: stp      x24, x23, [sp, #0x20]
0x1002ead54: stp      x22, x21, [sp, #0x30]
0x1002ead58: stp      x20, x19, [sp, #0x40]
0x1002ead5c: stp      x29, x30, [sp, #0x50]
0x1002ead60: add      x29, sp, #0x50
0x1002ead64: mov      x20, x2
0x1002ead68: mov      x22, x1
0x1002ead6c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_decode_pem_trailing_data+0x28
0x1002ead70: mov      x19, x0
0x1002ead74: cbz      x0, #0x1002eadf8
0x1002ead78: cbz      x22, #0x1002eadf8
0x1002ead7c: adrp     x23, #0x1003fb000  ; page 0x1003fb000
0x1002ead80: ldr      x0, [x23, #0x258]  ; -> c@"TEXT"
0x1002ead84: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _lockcrypto_decode_pem_trailing_data+0x40
0x1002ead88: mov      x2, x19
0x1002ead8c: mov      w3, #4
0x1002ead90: bl       #0x100350b80  ; objc_msgSend$initWithData:encoding:  ; _lockcrypto_decode_pem_trailing_data+0x4c
0x1002ead94: mov      x21, x0
0x1002ead98: cbz      x0, #0x1002eae3c
0x1002ead9c: ldr      x0, [x23, #0x258]  ; -> c@"TEXT"
0x1002eada0: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _lockcrypto_decode_pem_trailing_data+0x5c
0x1002eada4: str      x22, [sp]
0x1002eada8: adrp     x2, #0x1003ee000  ; page 0x1003ee000
0x1002eadac: add      x2, x2, #0x968  ; _icdpFederationAnchors+0x24e8
0x1002eadb0: bl       #0x100350be0  ; objc_msgSend$initWithFormat:  ; _lockcrypto_decode_pem_trailing_data+0x6c
0x1002eadb4: mov      x22, x0
0x1002eadb8: cbz      x0, #0x1002eae80
0x1002eadbc: mov      x0, x21
0x1002eadc0: mov      x2, x22
0x1002eadc4: bl       #0x1003517c0  ; objc_msgSend$rangeOfString:  ; _lockcrypto_decode_pem_trailing_data+0x80
0x1002eadc8: mov      x8, #0x7fffffffffffffff
0x1002eadcc: cmp      x0, x8
0x1002eadd0: b.ne     #0x1002eaea4
0x1002eadd4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eadd8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eaddc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eade0: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eade4: add      x0, x0, #0xdc9  ; c@"lockcrypto_decode_pem_trailing_data"
0x1002eade8: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eadec: add      x5, x5, #0x988  ; cf@"String does not exist."
0x1002eadf0: mov      w1, #0x661
0x1002eadf4: b        #0x1002eaf3c
0x1002eadf8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eadfc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eae00: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eae04: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eae08: add      x0, x0, #0xdc9  ; c@"lockcrypto_decode_pem_trailing_data"
0x1002eae0c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002eae10: add      x5, x5, #0xea8  ; cf@"Invalid input(s)."
0x1002eae14: mov      w1, #0x64f
0x1002eae18: mov      x3, #-2
0x1002eae1c: mov      x4, #0
0x1002eae20: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_decode_pem_trailing_data+0xdc
0x1002eae24: mov      x29, x29
0x1002eae28: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_decode_pem_trailing_data+0xe4
0x1002eae2c: mov      x22, #0
0x1002eae30: mov      x21, #0
0x1002eae34: cbz      x20, #0x1002eae78
0x1002eae38: b        #0x1002eaf54
0x1002eae3c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eae40: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eae44: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eae48: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eae4c: add      x0, x0, #0xdc9  ; c@"lockcrypto_decode_pem_trailing_data"
0x1002eae50: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eae54: add      x5, x5, #0x948  ; cf@"Failed to create string from pem data."
0x1002eae58: mov      w1, #0x655
0x1002eae5c: mov      x3, #-1
0x1002eae60: mov      x4, #0
0x1002eae64: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_decode_pem_trailing_data+0x120
0x1002eae68: mov      x29, x29
0x1002eae6c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_decode_pem_trailing_data+0x128
0x1002eae70: mov      x22, #0
0x1002eae74: cbnz     x20, #0x1002eaf54
0x1002eae78: mov      x23, #0
0x1002eae7c: b        #0x1002eaf60
0x1002eae80: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eae84: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eae88: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eae8c: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eae90: add      x0, x0, #0xdc9  ; c@"lockcrypto_decode_pem_trailing_data"
0x1002eae94: adrp     x5, #0x1003ed000  ; page 0x1003ed000
0x1002eae98: add      x5, x5, #0x928  ; cf@"Failed to create string."
0x1002eae9c: mov      w1, #0x65b
0x1002eaea0: b        #0x1002eaf3c
0x1002eaea4: mov      x23, x0
0x1002eaea8: mov      x24, x1
0x1002eaeac: mov      x0, x19
0x1002eaeb0: bl       #0x1003511c0  ; objc_msgSend$length  ; _lockcrypto_decode_pem_trailing_data+0x16c
0x1002eaeb4: cmp      x23, x0
0x1002eaeb8: b.hs     #0x1002eaf1c
0x1002eaebc: add      x26, x23, x24
0x1002eaec0: mov      x0, x19
0x1002eaec4: bl       #0x1003511c0  ; objc_msgSend$length  ; _lockcrypto_decode_pem_trailing_data+0x180
0x1002eaec8: cmp      x26, x0
0x1002eaecc: b.hs     #0x1002eaf1c
0x1002eaed0: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002eaed4: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x1002eaed8: bl       #0x10034ef0c  ; __merge_dict_cb.cold.1+0xd4c  ; _lockcrypto_decode_pem_trailing_data+0x194
0x1002eaedc: mov      x25, x0
0x1002eaee0: mov      x0, x19
0x1002eaee4: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_decode_pem_trailing_data+0x1a0
0x1002eaee8: bl       #0x10034fae0  ; objc_msgSend$bytes  ; _lockcrypto_decode_pem_trailing_data+0x1a4
0x1002eaeec: add      x8, x0, x23
0x1002eaef0: add      x23, x8, x24
0x1002eaef4: mov      x0, x19
0x1002eaef8: bl       #0x1003511c0  ; objc_msgSend$length  ; _lockcrypto_decode_pem_trailing_data+0x1b4
0x1002eaefc: sub      x3, x0, x26
0x1002eaf00: mov      x0, x25
0x1002eaf04: mov      x2, x23
0x1002eaf08: bl       #0x100350a80  ; objc_msgSend$initWithBytes:length:  ; _lockcrypto_decode_pem_trailing_data+0x1c4
0x1002eaf0c: cbz      x0, #0x1002eafac
0x1002eaf10: mov      x23, x0
0x1002eaf14: mov      x0, #0
0x1002eaf18: b        #0x1002eaf60
0x1002eaf1c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eaf20: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eaf24: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eaf28: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eaf2c: add      x0, x0, #0xdc9  ; c@"lockcrypto_decode_pem_trailing_data"
0x1002eaf30: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eaf34: add      x5, x5, #0x9a8  ; cf@"Invalid or no trailing data."
0x1002eaf38: mov      w1, #0x666
0x1002eaf3c: mov      x3, #-1
0x1002eaf40: mov      x4, #0
0x1002eaf44: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_decode_pem_trailing_data+0x200
0x1002eaf48: mov      x29, x29
0x1002eaf4c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_decode_pem_trailing_data+0x208
0x1002eaf50: cbz      x20, #0x1002eae78
0x1002eaf54: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_decode_pem_trailing_data+0x210
0x1002eaf58: mov      x23, #0
0x1002eaf5c: str      x0, [x20]
0x1002eaf60: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pem_trailing_data+0x21c
0x1002eaf64: mov      x0, x22
0x1002eaf68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pem_trailing_data+0x224
0x1002eaf6c: mov      x0, x21
0x1002eaf70: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pem_trailing_data+0x22c
0x1002eaf74: mov      x0, x19
0x1002eaf78: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_decode_pem_trailing_data+0x234
0x1002eaf7c: mov      x0, x23
0x1002eaf80: ldp      x29, x30, [sp, #0x50]
0x1002eaf84: ldp      x20, x19, [sp, #0x40]
0x1002eaf88: ldp      x22, x21, [sp, #0x30]
0x1002eaf8c: ldp      x24, x23, [sp, #0x20]
0x1002eaf90: ldp      x26, x25, [sp, #0x10]
0x1002eaf94: add      sp, sp, #0x60
0x1002eaf98: autibsp  
0x1002eaf9c: eor      x16, x30, x30, lsl #1
0x1002eafa0: tbz      x16, #0x3e, #0x1002eafa8
0x1002eafa4: brk      #0xc471
0x1002eafa8: b        #0x10034ef5c
0x1002eafac: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eafb0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eafb4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eafb8: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eafbc: add      x0, x0, #0xdc9  ; c@"lockcrypto_decode_pem_trailing_data"
0x1002eafc0: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eafc4: add      x5, x5, #0x9c8  ; cf@"Failed to encode data."
0x1002eafc8: mov      w1, #0x66c
0x1002eafcc: b        #0x1002eaf3c
0x1002eafd0: pacibsp  
0x1002eafd4: sub      sp, sp, #0x40
0x1002eafd8: stp      x22, x21, [sp, #0x10]
0x1002eafdc: stp      x20, x19, [sp, #0x20]
0x1002eafe0: stp      x29, x30, [sp, #0x30]
0x1002eafe4: add      x29, sp, #0x30
0x1002eafe8: mov      x20, x1
0x1002eafec: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_trailing_data_from_cert_pem_data+0x1c
0x1002eaff0: mov      x19, x0
0x1002eaff4: cbz      x0, #0x1002eb07c
0x1002eaff8: str      xzr, [sp, #8]
0x1002eaffc: adrp     x1, #0x1003b4000  ; page 0x1003b4000
0x1002eb000: add      x1, x1, #0x9d5  ; c@"CERTIFICATE"
0x1002eb004: add      x2, sp, #8
0x1002eb008: mov      x0, x19
0x1002eb00c: bl       #0x1002ead44  ; _lockcrypto_decode_pem_trailing_data+0x0  ; _lockcrypto_trailing_data_from_cert_pem_data+0x3c
0x1002eb010: mov      x29, x29
0x1002eb014: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_trailing_data_from_cert_pem_data+0x44
0x1002eb018: mov      x22, x0
0x1002eb01c: ldr      x0, [sp, #8]
0x1002eb020: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_trailing_data_from_cert_pem_data+0x50
0x1002eb024: mov      x21, x0
0x1002eb028: cbnz     x22, #0x1002eb0c8
0x1002eb02c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb030: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb034: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb038: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eb03c: add      x0, x0, #0xe5f  ; c@"lockcrypto_trailing_data_from_cert_pem_data"
0x1002eb040: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eb044: add      x5, x5, #0x9e8  ; cf@"Failed to retrieve trailing pem data."
0x1002eb048: mov      w1, #0x686
0x1002eb04c: mov      x3, #-1
0x1002eb050: mov      x4, x21
0x1002eb054: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_trailing_data_from_cert_pem_data+0x84
0x1002eb058: mov      x29, x29
0x1002eb05c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_trailing_data_from_cert_pem_data+0x8c
0x1002eb060: mov      x22, x0
0x1002eb064: mov      x0, x21
0x1002eb068: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_trailing_data_from_cert_pem_data+0x98
0x1002eb06c: mov      x21, x22
0x1002eb070: cbnz     x20, #0x1002eb0b8
0x1002eb074: mov      x22, #0
0x1002eb078: b        #0x1002eb0c8
0x1002eb07c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb080: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb084: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb088: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eb08c: add      x0, x0, #0xe5f  ; c@"lockcrypto_trailing_data_from_cert_pem_data"
0x1002eb090: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002eb094: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002eb098: mov      w1, #0x680
0x1002eb09c: mov      x3, #-2
0x1002eb0a0: mov      x4, #0
0x1002eb0a4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_trailing_data_from_cert_pem_data+0xd4
0x1002eb0a8: mov      x29, x29
0x1002eb0ac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_trailing_data_from_cert_pem_data+0xdc
0x1002eb0b0: mov      x21, x0
0x1002eb0b4: cbz      x20, #0x1002eb074
0x1002eb0b8: mov      x0, x21
0x1002eb0bc: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_trailing_data_from_cert_pem_data+0xec
0x1002eb0c0: mov      x22, #0
0x1002eb0c4: str      x21, [x20]
0x1002eb0c8: mov      x0, x21
0x1002eb0cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_trailing_data_from_cert_pem_data+0xfc
0x1002eb0d0: mov      x0, x19
0x1002eb0d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_trailing_data_from_cert_pem_data+0x104
0x1002eb0d8: mov      x0, x22
0x1002eb0dc: ldp      x29, x30, [sp, #0x30]
0x1002eb0e0: ldp      x20, x19, [sp, #0x20]
0x1002eb0e4: ldp      x22, x21, [sp, #0x10]
0x1002eb0e8: add      sp, sp, #0x40
0x1002eb0ec: autibsp  
0x1002eb0f0: eor      x16, x30, x30, lsl #1
0x1002eb0f4: tbz      x16, #0x3e, #0x1002eb0fc
0x1002eb0f8: brk      #0xc471
0x1002eb0fc: b        #0x10034ef5c
0x1002eb100: pacibsp  
0x1002eb104: sub      sp, sp, #0x60
0x1002eb108: stp      x26, x25, [sp, #0x10]
0x1002eb10c: stp      x24, x23, [sp, #0x20]
0x1002eb110: stp      x22, x21, [sp, #0x30]
0x1002eb114: stp      x20, x19, [sp, #0x40]
0x1002eb118: stp      x29, x30, [sp, #0x50]
0x1002eb11c: add      x29, sp, #0x50
0x1002eb120: mov      x21, x2
0x1002eb124: mov      x20, x1
0x1002eb128: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_identity_from_pem_data+0x28
0x1002eb12c: mov      x19, x0
0x1002eb130: mov      x0, x20
0x1002eb134: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_identity_from_pem_data+0x34
0x1002eb138: mov      x20, x0
0x1002eb13c: cbz      x19, #0x1002eb1b0
0x1002eb140: cbz      x20, #0x1002eb1b0
0x1002eb144: str      xzr, [sp, #8]
0x1002eb148: add      x1, sp, #8
0x1002eb14c: mov      x0, x19
0x1002eb150: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _lockcrypto_identity_from_pem_data+0x50
0x1002eb154: mov      x22, x0
0x1002eb158: ldr      x0, [sp, #8]
0x1002eb15c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_identity_from_pem_data+0x5c
0x1002eb160: mov      x25, x0
0x1002eb164: cbz      x22, #0x1002eb1f0
0x1002eb168: str      x25, [sp]
0x1002eb16c: mov      x1, sp
0x1002eb170: mov      x0, x20
0x1002eb174: bl       #0x1002e9ae8  ; _lockcrypto_private_key_from_pem_data+0x0  ; _lockcrypto_identity_from_pem_data+0x74
0x1002eb178: mov      x24, x0
0x1002eb17c: ldr      x0, [sp]
0x1002eb180: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_identity_from_pem_data+0x80
0x1002eb184: mov      x23, x0
0x1002eb188: mov      x0, x25
0x1002eb18c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_identity_from_pem_data+0x8c
0x1002eb190: cbz      x24, #0x1002eb2a0
0x1002eb194: mov      x0, #0
0x1002eb198: mov      x1, x22
0x1002eb19c: mov      x2, x24
0x1002eb1a0: bl       #0x10034e52c  ; __merge_dict_cb.cold.1+0x36c  ; _lockcrypto_identity_from_pem_data+0xa0
0x1002eb1a4: cbz      x0, #0x1002eb2cc
0x1002eb1a8: mov      x25, x0
0x1002eb1ac: b        #0x1002eb250
0x1002eb1b0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb1b4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb1b8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb1bc: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eb1c0: add      x0, x0, #0xeb1  ; c@"lockcrypto_identity_from_pem_data"
0x1002eb1c4: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002eb1c8: add      x5, x5, #0xea8  ; cf@"Invalid input(s)."
0x1002eb1cc: mov      w1, #0x69c
0x1002eb1d0: mov      x3, #-2
0x1002eb1d4: mov      x4, #0
0x1002eb1d8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_identity_from_pem_data+0xd8
0x1002eb1dc: mov      x29, x29
0x1002eb1e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_identity_from_pem_data+0xe0
0x1002eb1e4: mov      x23, x0
0x1002eb1e8: mov      x22, #0
0x1002eb1ec: b        #0x1002eb230
0x1002eb1f0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb1f4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb1f8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb1fc: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eb200: add      x0, x0, #0xeb1  ; c@"lockcrypto_identity_from_pem_data"
0x1002eb204: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eb208: add      x5, x5, #0xa08  ; cf@"Failed to get certificate from pem data."
0x1002eb20c: mov      w1, #0x6a2
0x1002eb210: mov      x3, #-1
0x1002eb214: mov      x4, x25
0x1002eb218: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_identity_from_pem_data+0x118
0x1002eb21c: mov      x29, x29
0x1002eb220: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_identity_from_pem_data+0x120
0x1002eb224: mov      x23, x0
0x1002eb228: mov      x0, x25
0x1002eb22c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_identity_from_pem_data+0x12c
0x1002eb230: mov      x24, #0
0x1002eb234: cbz      x21, #0x1002eb244
0x1002eb238: mov      x0, x23
0x1002eb23c: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_identity_from_pem_data+0x13c
0x1002eb240: str      x23, [x21]
0x1002eb244: mov      x25, #0
0x1002eb248: mov      x21, #0
0x1002eb24c: cbz      x24, #0x1002eb25c
0x1002eb250: mov      x0, x24
0x1002eb254: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _lockcrypto_identity_from_pem_data+0x154
0x1002eb258: mov      x21, x25
0x1002eb25c: cbz      x22, #0x1002eb268
0x1002eb260: mov      x0, x22
0x1002eb264: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _lockcrypto_identity_from_pem_data+0x164
0x1002eb268: mov      x0, x23
0x1002eb26c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_identity_from_pem_data+0x16c
0x1002eb270: mov      x0, x20
0x1002eb274: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_identity_from_pem_data+0x174
0x1002eb278: mov      x0, x19
0x1002eb27c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_identity_from_pem_data+0x17c
0x1002eb280: mov      x0, x21
0x1002eb284: ldp      x29, x30, [sp, #0x50]
0x1002eb288: ldp      x20, x19, [sp, #0x40]
0x1002eb28c: ldp      x22, x21, [sp, #0x30]
0x1002eb290: ldp      x24, x23, [sp, #0x20]
0x1002eb294: ldp      x26, x25, [sp, #0x10]
0x1002eb298: add      sp, sp, #0x60
0x1002eb29c: retab    
0x1002eb2a0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb2a4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb2a8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb2ac: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eb2b0: add      x0, x0, #0xeb1  ; c@"lockcrypto_identity_from_pem_data"
0x1002eb2b4: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eb2b8: add      x5, x5, #0xa28  ; cf@"Failed to get private key from pem data."
0x1002eb2bc: mov      w1, #0x6a8
0x1002eb2c0: mov      x3, #-1
0x1002eb2c4: mov      x4, x23
0x1002eb2c8: b        #0x1002eb2f4
0x1002eb2cc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb2d0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb2d4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb2d8: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eb2dc: add      x0, x0, #0xeb1  ; c@"lockcrypto_identity_from_pem_data"
0x1002eb2e0: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eb2e4: add      x5, x5, #0xa48  ; cf@"Failed to create identity from certificate/private key."
0x1002eb2e8: mov      w1, #0x6ae
0x1002eb2ec: mov      x3, #-1
0x1002eb2f0: mov      x4, #0
0x1002eb2f4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_identity_from_pem_data+0x1f4
0x1002eb2f8: mov      x29, x29
0x1002eb2fc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_identity_from_pem_data+0x1fc
0x1002eb300: mov      x25, x0
0x1002eb304: mov      x0, x23
0x1002eb308: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_identity_from_pem_data+0x208
0x1002eb30c: mov      x23, x25
0x1002eb310: cbz      x21, #0x1002eb244
0x1002eb314: b        #0x1002eb238