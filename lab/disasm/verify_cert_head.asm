0x100324014: pacibsp  
0x100324018: sub      sp, sp, #0x180
0x10032401c: stp      x28, x27, [sp, #0x120]
0x100324020: stp      x26, x25, [sp, #0x130]
0x100324024: stp      x24, x23, [sp, #0x140]
0x100324028: stp      x22, x21, [sp, #0x150]
0x10032402c: stp      x20, x19, [sp, #0x160]
0x100324030: stp      x29, x30, [sp, #0x170]
0x100324034: add      x29, sp, #0x170
0x100324038: str      x3, [sp, #0x20]
0x10032403c: mov      x19, x2
0x100324040: mov      x20, x1
0x100324044: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100324048: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x10032404c: ldr      x8, [x8]
0x100324050: stur     x8, [x29, #-0x60]
0x100324054: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x40
0x100324058: mov      x27, x0
0x10032405c: mov      x0, x20
0x100324060: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x4c
0x100324064: mov      x28, x0
0x100324068: mov      x0, x19
0x10032406c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x58
0x100324070: mov      x21, x0
0x100324074: cbz      x0, #0x1003240e8
0x100324078: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032407c: add      x8, x8, #0x6a0  ; _kMAUseFactoryCertificates+0x0
0x100324080: ldr      x19, [x8]  ; -> cf@"UseFactoryCertificates"
0x100324084: mov      x0, x21
0x100324088: mov      x2, x19
0x10032408c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x78
0x100324090: mov      x29, x29
0x100324094: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x80
0x100324098: mov      x20, x0
0x10032409c: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_activation_record_certificates+0x88
0x1003240a0: mov      x29, x29
0x1003240a4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x90
0x1003240a8: mov      x22, x0
0x1003240ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x98
0x1003240b0: mov      x0, x20
0x1003240b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xa0
0x1003240b8: cbz      x22, #0x1003240fc
0x1003240bc: mov      x0, x21
0x1003240c0: mov      x2, x19
0x1003240c4: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0xb0
0x1003240c8: mov      x29, x29
0x1003240cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xb8
0x1003240d0: mov      x20, x0
0x1003240d4: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_activation_record_certificates+0xc0
0x1003240d8: mov      x19, x0
0x1003240dc: mov      x0, x20
0x1003240e0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xcc
0x1003240e4: b        #0x100324100
0x1003240e8: mov      w19, #0
0x1003240ec: mov      w20, #0
0x1003240f0: mov      w23, #0
0x1003240f4: mov      w22, #0
0x1003240f8: b        #0x1003242cc
0x1003240fc: mov      w19, #0
0x100324100: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324104: add      x8, x8, #0x698  ; _kMAUseQACertificates+0x0
0x100324108: ldr      x20, [x8]  ; -> cf@"UseQACertificates"
0x10032410c: mov      x0, x21
0x100324110: mov      x2, x20
0x100324114: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x100
0x100324118: mov      x29, x29
0x10032411c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x108
0x100324120: mov      x22, x0
0x100324124: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_activation_record_certificates+0x110
0x100324128: mov      x29, x29
0x10032412c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x118
0x100324130: mov      x23, x0
0x100324134: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x120
0x100324138: mov      x0, x22
0x10032413c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x128
0x100324140: cbz      x23, #0x100324170
0x100324144: mov      x0, x21
0x100324148: mov      x2, x20
0x10032414c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x138
0x100324150: mov      x29, x29
0x100324154: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x140
0x100324158: mov      x22, x0
0x10032415c: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_activation_record_certificates+0x148
0x100324160: mov      x20, x0
0x100324164: mov      x0, x22
0x100324168: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x154
0x10032416c: b        #0x100324174
0x100324170: mov      w20, #0
0x100324174: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324178: add      x8, x8, #0x450  ; _kMAOptionsUseCommittedUIK+0x0
0x10032417c: ldr      x22, [x8]  ; -> cf@"UseCommittedUIK"
0x100324180: mov      x0, x21
0x100324184: mov      x2, x22
0x100324188: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x174
0x10032418c: mov      x29, x29
0x100324190: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x17c
0x100324194: mov      x23, x0
0x100324198: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_activation_record_certificates+0x184
0x10032419c: mov      x29, x29
0x1003241a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x18c
0x1003241a4: mov      x24, x0
0x1003241a8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x194
0x1003241ac: mov      x0, x23
0x1003241b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x19c
0x1003241b4: cbz      x24, #0x1003241e4
0x1003241b8: mov      x0, x21
0x1003241bc: mov      x2, x22
0x1003241c0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x1ac
0x1003241c4: mov      x29, x29
0x1003241c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x1b4
0x1003241cc: mov      x22, x0
0x1003241d0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_activation_record_certificates+0x1bc
0x1003241d4: mov      x23, x0
0x1003241d8: mov      x0, x22
0x1003241dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x1c8
0x1003241e0: b        #0x1003241e8
0x1003241e4: mov      w23, #0
0x1003241e8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003241ec: add      x8, x8, #0x6a8  ; c@"(E?"
0x1003241f0: ldr      x22, [x8]  ; -> cf@"UseEnhancedValidation"
0x1003241f4: mov      x0, x21
0x1003241f8: mov      x2, x22
0x1003241fc: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x1e8
0x100324200: mov      x29, x29
0x100324204: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x1f0
0x100324208: mov      x24, x0
0x10032420c: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_activation_record_certificates+0x1f8
0x100324210: mov      x29, x29
0x100324214: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x200
0x100324218: mov      x25, x0
0x10032421c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x208
0x100324220: mov      x0, x24
0x100324224: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x210
0x100324228: cbz      x25, #0x100324258
0x10032422c: mov      x0, x21
0x100324230: mov      x2, x22
0x100324234: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x220
0x100324238: mov      x29, x29
0x10032423c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x228
0x100324240: mov      x24, x0
0x100324244: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_activation_record_certificates+0x230
0x100324248: mov      x22, x0
0x10032424c: mov      x0, x24
0x100324250: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x23c
0x100324254: b        #0x10032425c
0x100324258: mov      w22, #0
0x10032425c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324260: add      x8, x8, #0x6b0  ; c@"HE?"
0x100324264: ldr      x24, [x8]  ; -> cf@"SkipUCRTValidation"
0x100324268: mov      x0, x21
0x10032426c: mov      x2, x24
0x100324270: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x25c
0x100324274: mov      x29, x29
0x100324278: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x264
0x10032427c: mov      x25, x0
0x100324280: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_activation_record_certificates+0x26c
0x100324284: mov      x29, x29
0x100324288: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x274
0x10032428c: mov      x26, x0
0x100324290: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x27c
0x100324294: mov      x0, x25
0x100324298: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x284
0x10032429c: cbz      x26, #0x1003242cc
0x1003242a0: mov      x0, x21
0x1003242a4: mov      x2, x24
0x1003242a8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x294
0x1003242ac: mov      x29, x29
0x1003242b0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x29c
0x1003242b4: mov      x25, x0
0x1003242b8: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_activation_record_certificates+0x2a4
0x1003242bc: mov      x24, x0
0x1003242c0: mov      x0, x25
0x1003242c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x2b0
0x1003242c8: b        #0x1003242d0
0x1003242cc: mov      w24, #0
0x1003242d0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003242d4: add      x8, x8, #0xa28  ; _kMAUniqueDeviceCertificate+0x0
0x1003242d8: ldr      x25, [x8]  ; -> cf@"UniqueDeviceCertificate"
0x1003242dc: mov      x0, x28
0x1003242e0: mov      x2, x25
0x1003242e4: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x2d0
0x1003242e8: mov      x29, x29
0x1003242ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x2d8
0x1003242f0: stp      x28, x0, [sp, #0x70]
0x1003242f4: str      x27, [sp, #0x58]
0x1003242f8: cbz      x0, #0x1003243b4
0x1003242fc: bl       #0x10033a1f0  ; _isNSData+0x0  ; _verify_activation_record_certificates+0x2e8
0x100324300: mov      x29, x29
0x100324304: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x2f0
0x100324308: mov      x26, x0
0x10032430c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x2f8
0x100324310: cbz      x26, #0x100324340
0x100324314: cbz      w19, #0x1003243b0
0x100324318: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032431c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324320: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324324: str      x25, [sp]
0x100324328: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x10032432c: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324330: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324334: add      x5, x5, #0x3c8  ; cf@"Unsupported key in activation record for requested validation type (factory): %@"
0x100324338: mov      w1, #0x96
0x10032433c: b        #0x100324360
0x100324340: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324344: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324348: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x10032434c: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324350: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324354: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324358: add      x5, x5, #0x3a8  ; cf@"Invalid value for UCRT."
0x10032435c: mov      w1, #0x91
0x100324360: mov      x3, #-1
0x100324364: mov      x4, #0
0x100324368: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0x354
0x10032436c: mov      x29, x29
0x100324370: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x35c
0x100324374: mov      x27, x0
0x100324378: str      xzr, [sp, #0x40]
0x10032437c: mov      x0, #0
0x100324380: mov      x20, #0
0x100324384: mov      x22, #0
0x100324388: str      xzr, [sp, #0x68]
0x10032438c: mov      x23, #0
0x100324390: mov      x28, #0
0x100324394: str      xzr, [sp, #0x60]
0x100324398: stp      xzr, xzr, [sp, #0x30]
0x10032439c: stp      xzr, xzr, [sp, #0x48]
0x1003243a0: str      xzr, [sp, #0x28]
0x1003243a4: mov      x19, #0
0x1003243a8: mov      w25, #9
0x1003243ac: b        #0x100324d90
0x1003243b0: tbz      w24, #0, #0x1003246f8
0x1003243b4: mov      w26, #0
0x1003243b8: mov      x23, #0
0x1003243bc: str      xzr, [sp, #0x68]