0x1002fec44: pacibsp  
0x1002fec48: sub      sp, sp, #0x80
0x1002fec4c: stp      x26, x25, [sp, #0x30]
0x1002fec50: stp      x24, x23, [sp, #0x40]
0x1002fec54: stp      x22, x21, [sp, #0x50]
0x1002fec58: stp      x20, x19, [sp, #0x60]
0x1002fec5c: stp      x29, x30, [sp, #0x70]
0x1002fec60: add      x29, sp, #0x70
0x1002fec64: mov      x20, x1
0x1002fec68: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fec6c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002fec70: ldr      x8, [x8]
0x1002fec74: str      x8, [sp, #0x28]
0x1002fec78: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _store_activation_record+0x34
0x1002fec7c: mov      x19, x0
0x1002fec80: bl       #0x100002bb8  ; _copy_activation_records_directory_path+0x0  ; _store_activation_record+0x3c
0x1002fec84: mov      x29, x29
0x1002fec88: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_activation_record+0x44
0x1002fec8c: mov      x21, x0
0x1002fec90: cbz      x0, #0x1002fedd8
0x1002fec94: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fec98: ldr      x0, [x8, #0x220]  ; -> c@"list"
0x1002fec9c: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _store_activation_record+0x58
0x1002feca0: mov      x29, x29
0x1002feca4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_activation_record+0x60
0x1002feca8: mov      x22, x0
0x1002fecac: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fecb0: ldr      x8, [x8, #0x1d0]  ; -> c@"_objc_methlist"
0x1002fecb4: ldr      x9, [x8]
0x1002fecb8: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x1002fecbc: add      x8, x8, #0xe08  ; __OBJC_PROTOCOL_REFERENCE_$_MobileActivationProtocol+0x180
0x1002fecc0: stp      x9, x8, [sp, #0x18]
0x1002fecc4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fecc8: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002feccc: add      x2, sp, #0x20
0x1002fecd0: add      x3, sp, #0x18
0x1002fecd4: mov      w4, #1
0x1002fecd8: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _store_activation_record+0x94
0x1002fecdc: mov      x29, x29
0x1002fece0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_activation_record+0x9c
0x1002fece4: mov      x23, x0
0x1002fece8: str      xzr, [sp, #0x10]
0x1002fecec: add      x5, sp, #0x10
0x1002fecf0: mov      x0, x22
0x1002fecf4: mov      x2, x21
0x1002fecf8: mov      w3, #1
0x1002fecfc: mov      x4, x23
0x1002fed00: bl       #0x100350080  ; objc_msgSend$createDirectoryAtPath:withIntermediateDirectories:attributes:error:  ; _store_activation_record+0xbc
0x1002fed04: mov      x25, x0
0x1002fed08: ldr      x0, [sp, #0x10]
0x1002fed0c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _store_activation_record+0xc8
0x1002fed10: mov      x24, x0
0x1002fed14: mov      x0, x23
0x1002fed18: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0xd4
0x1002fed1c: mov      x0, x22
0x1002fed20: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0xdc
0x1002fed24: tbz      w25, #0, #0x1002fee14
0x1002fed28: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x1002fed2c: add      x2, x2, #0x808  ; cf@"activation_record.plist"
0x1002fed30: mov      x0, x21
0x1002fed34: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _store_activation_record+0xf0
0x1002fed38: mov      x29, x29
0x1002fed3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_activation_record+0xf8
0x1002fed40: mov      x23, x0
0x1002fed44: mov      x0, x21
0x1002fed48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0x104
0x1002fed4c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fed50: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x1002fed54: mov      x2, x19
0x1002fed58: bl       #0x100350520  ; objc_msgSend$dictionaryWithDictionary:  ; _store_activation_record+0x114
0x1002fed5c: mov      x29, x29
0x1002fed60: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_activation_record+0x11c
0x1002fed64: mov      x22, x0
0x1002fed68: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fed6c: ldr      x0, [x8, #0x240]  ; -> __mh_execute_header+0x1af
0x1002fed70: mov      w2, #2
0x1002fed74: bl       #0x1003514a0  ; objc_msgSend$numberWithUnsignedChar:  ; _store_activation_record+0x130
0x1002fed78: mov      x29, x29
0x1002fed7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_activation_record+0x138
0x1002fed80: mov      x21, x0
0x1002fed84: adrp     x3, #0x1003ef000  ; page 0x1003ef000
0x1002fed88: add      x3, x3, #0x8c8  ; cf@"LDActivationVersion"
0x1002fed8c: mov      x0, x22
0x1002fed90: mov      x2, x21
0x1002fed94: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _store_activation_record+0x150
0x1002fed98: mov      x0, x21
0x1002fed9c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0x158
0x1002feda0: str      x24, [sp, #8]
0x1002feda4: add      x2, sp, #8
0x1002feda8: mov      x0, x23
0x1002fedac: mov      x1, x22
0x1002fedb0: bl       #0x10033a62c  ; _store_dict+0x0  ; _store_activation_record+0x16c
0x1002fedb4: mov      x21, x0
0x1002fedb8: ldr      x0, [sp, #8]
0x1002fedbc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _store_activation_record+0x178
0x1002fedc0: mov      x25, x0
0x1002fedc4: mov      x0, x24
0x1002fedc8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0x184
0x1002fedcc: tbz      w21, #0, #0x1002feec8
0x1002fedd0: mov      w24, #1
0x1002fedd4: b        #0x1002fee70
0x1002fedd8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002feddc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fede0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fede4: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x1002fede8: add      x0, x0, #0x234  ; c@"store_activation_record"
0x1002fedec: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x1002fedf0: add      x5, x5, #0x188  ; cf@"Failed to retrieve activation records path."
0x1002fedf4: mov      w1, #0x142
0x1002fedf8: mov      x3, #-1
0x1002fedfc: mov      x4, #0
0x1002fee00: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _store_activation_record+0x1bc
0x1002fee04: mov      x29, x29
0x1002fee08: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_activation_record+0x1c4
0x1002fee0c: mov      x25, x0
0x1002fee10: b        #0x1002fee58
0x1002fee14: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fee18: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fee1c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fee20: str      x21, [sp]
0x1002fee24: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x1002fee28: add      x0, x0, #0x234  ; c@"store_activation_record"
0x1002fee2c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002fee30: add      x5, x5, #0xa48  ; cf@"Failed to create %@."
0x1002fee34: mov      w1, #0x148
0x1002fee38: mov      x3, #-1
0x1002fee3c: mov      x4, x24
0x1002fee40: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _store_activation_record+0x1fc
0x1002fee44: mov      x29, x29
0x1002fee48: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_activation_record+0x204
0x1002fee4c: mov      x25, x0
0x1002fee50: mov      x0, x24
0x1002fee54: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0x210
0x1002fee58: mov      x22, #0
0x1002fee5c: mov      x0, x25
0x1002fee60: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _store_activation_record+0x21c
0x1002fee64: mov      w24, #0
0x1002fee68: str      x25, [x20]
0x1002fee6c: mov      x23, x21
0x1002fee70: mov      x0, x25
0x1002fee74: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0x230
0x1002fee78: mov      x0, x22
0x1002fee7c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0x238
0x1002fee80: mov      x0, x23
0x1002fee84: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0x240
0x1002fee88: mov      x0, x19
0x1002fee8c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0x248
0x1002fee90: ldr      x8, [sp, #0x28]
0x1002fee94: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002fee98: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002fee9c: ldr      x9, [x9]
0x1002feea0: cmp      x9, x8
0x1002feea4: b.ne     #0x1002fef18
0x1002feea8: mov      x0, x24
0x1002feeac: ldp      x29, x30, [sp, #0x70]
0x1002feeb0: ldp      x20, x19, [sp, #0x60]
0x1002feeb4: ldp      x22, x21, [sp, #0x50]
0x1002feeb8: ldp      x24, x23, [sp, #0x40]
0x1002feebc: ldp      x26, x25, [sp, #0x30]
0x1002feec0: add      sp, sp, #0x80
0x1002feec4: retab    
0x1002feec8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002feecc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002feed0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002feed4: str      x23, [sp]
0x1002feed8: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x1002feedc: add      x0, x0, #0x234  ; c@"store_activation_record"
0x1002feee0: adrp     x5, #0x1003f1000  ; page 0x1003f1000
0x1002feee4: add      x5, x5, #0x1a8  ; cf@"Failed to write activation record to %@."
0x1002feee8: mov      w1, #0x152
0x1002feeec: mov      x3, #-1
0x1002feef0: mov      x4, x25
0x1002feef4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _store_activation_record+0x2b0
0x1002feef8: mov      x29, x29
0x1002feefc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _store_activation_record+0x2b8
0x1002fef00: mov      x24, x0
0x1002fef04: mov      x0, x25
0x1002fef08: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _store_activation_record+0x2c4
0x1002fef0c: mov      x21, x23
0x1002fef10: mov      x25, x24
0x1002fef14: b        #0x1002fee5c
0x1002fef18: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _store_activation_record+0x2d4
0x1002fef1c: pacibsp  
0x1002fef20: sub      sp, sp, #0x30
0x1002fef24: stp      x20, x19, [sp, #0x10]
0x1002fef28: stp      x29, x30, [sp, #0x20]
0x1002fef2c: add      x29, sp, #0x20
0x1002fef30: mov      x19, x1
0x1002fef34: str      xzr, [sp, #8]
0x1002fef38: add      x1, sp, #8
0x1002fef3c: bl       #0x1002f401c  ; _dealwith_activation+0x0  ; _handle_unbrick+0x20
0x1002fef40: mov      x20, x0
0x1002fef44: ldr      x0, [sp, #8]
0x1002fef48: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_unbrick+0x2c
0x1002fef4c: cbz      x19, #0x1002fef5c
0x1002fef50: tbnz     w20, #0, #0x1002fef5c
0x1002fef54: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _handle_unbrick+0x38
0x1002fef58: str      x0, [x19]
0x1002fef5c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_unbrick+0x40
0x1002fef60: mov      x0, x20
0x1002fef64: ldp      x29, x30, [sp, #0x20]
0x1002fef68: ldp      x20, x19, [sp, #0x10]
0x1002fef6c: add      sp, sp, #0x30
0x1002fef70: retab    
0x1002fef74: pacibsp  
0x1002fef78: sub      sp, sp, #0x120
0x1002fef7c: stp      x28, x27, [sp, #0xc0]
0x1002fef80: stp      x26, x25, [sp, #0xd0]
0x1002fef84: stp      x24, x23, [sp, #0xe0]
0x1002fef88: stp      x22, x21, [sp, #0xf0]
0x1002fef8c: stp      x20, x19, [sp, #0x100]
0x1002fef90: stp      x29, x30, [sp, #0x110]
0x1002fef94: add      x29, sp, #0x110
0x1002fef98: str      x3, [sp, #0x48]
0x1002fef9c: mov      x19, x2
0x1002fefa0: mov      x20, x1
0x1002fefa4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fefa8: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002fefac: ldr      x8, [x8]
0x1002fefb0: stur     x8, [x29, #-0x60]
0x1002fefb4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_recert+0x40
0x1002fefb8: mov      x26, x0
0x1002fefbc: mov      x0, x20
0x1002fefc0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_recert+0x4c
0x1002fefc4: mov      x20, x0
0x1002fefc8: mov      x0, x19
0x1002fefcc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_recert+0x58
0x1002fefd0: stp      x0, x26, [sp, #0x60]
0x1002fefd4: cbz      x20, #0x1002ff380
0x1002fefd8: mov      x22, x0
0x1002fefdc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fefe0: ldr      x0, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x1002fefe4: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _handle_recert+0x70
0x1002fefe8: mov      x23, x0
0x1002fefec: cbz      x0, #0x1002ff3d8
0x1002feff0: cbz      x22, #0x1002ff000
0x1002feff4: mov      x0, x23
0x1002feff8: mov      x2, x22
0x1002feffc: bl       #0x10034f780  ; objc_msgSend$addEntriesFromDictionary:  ; _handle_recert+0x88
0x1002ff000: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff004: add      x8, x8, #0x6a8  ; c@"(E?"
0x1002ff008: ldr      x3, [x8]  ; -> cf@"UseEnhancedValidation"
0x1002ff00c: adrp     x25, #0x1003fb000  ; page 0x1003fb000
0x1002ff010: ldr      x25, [x25, #0x198]  ; -> __mh_execute_header+0x19a
0x1002ff014: mov      x0, x23
0x1002ff018: mov      x2, x25
0x1002ff01c: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_recert+0xa8
0x1002ff020: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff024: add      x8, x8, #0x6c0  ; _kMAUseEnhancedValidationWithVersionCheck+0x0
0x1002ff028: ldr      x3, [x8]  ; -> cf@"UseEnhancedValidationWithVersionCheck"
0x1002ff02c: mov      x0, x23
0x1002ff030: mov      x2, x25
0x1002ff034: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _handle_recert+0xc0
0x1002ff038: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002ff03c: add      x8, x8, #0x628  ; _kMACertificationRecord+0x0