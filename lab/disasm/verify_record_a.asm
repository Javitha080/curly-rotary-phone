0x100325068: pacibsp  
0x10032506c: sub      sp, sp, #0xf0
0x100325070: stp      x28, x27, [sp, #0x90]
0x100325074: stp      x26, x25, [sp, #0xa0]
0x100325078: stp      x24, x23, [sp, #0xb0]
0x10032507c: stp      x22, x21, [sp, #0xc0]
0x100325080: stp      x20, x19, [sp, #0xd0]
0x100325084: stp      x29, x30, [sp, #0xe0]
0x100325088: add      x29, sp, #0xe0
0x10032508c: str      x3, [sp, #0x40]
0x100325090: mov      x19, x2
0x100325094: mov      x20, x1
0x100325098: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record+0x30
0x10032509c: str      x0, [sp, #0x60]
0x1003250a0: mov      x0, x20
0x1003250a4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record+0x3c
0x1003250a8: mov      x20, x0
0x1003250ac: mov      x0, x19
0x1003250b0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record+0x48
0x1003250b4: mov      x21, x0
0x1003250b8: stur     x20, [x29, #-0x68]
0x1003250bc: mov      x0, x20
0x1003250c0: bl       #0x10033a108  ; _isNSDictionary+0x0  ; _verify_activation_record+0x58
0x1003250c4: mov      x29, x29
0x1003250c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x60
0x1003250cc: mov      x19, x0
0x1003250d0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x68
0x1003250d4: cbz      x19, #0x10032514c
0x1003250d8: cbz      x21, #0x100325170
0x1003250dc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003250e0: add      x8, x8, #0x6a8  ; c@"(E?"
0x1003250e4: ldr      x19, [x8]  ; -> cf@"UseEnhancedValidation"
0x1003250e8: mov      x0, x21
0x1003250ec: mov      x2, x19
0x1003250f0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x88
0x1003250f4: mov      x29, x29
0x1003250f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x90
0x1003250fc: mov      x22, x0
0x100325100: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_activation_record+0x98
0x100325104: mov      x29, x29
0x100325108: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0xa0
0x10032510c: mov      x23, x0
0x100325110: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0xa8
0x100325114: mov      x0, x22
0x100325118: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0xb0
0x10032511c: cbz      x23, #0x100325178
0x100325120: mov      x0, x21
0x100325124: mov      x2, x19
0x100325128: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0xc0
0x10032512c: mov      x29, x29
0x100325130: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0xc8
0x100325134: mov      x19, x0
0x100325138: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_activation_record+0xd0
0x10032513c: mov      x26, x0
0x100325140: mov      x0, x19
0x100325144: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0xdc
0x100325148: b        #0x10032517c
0x10032514c: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100325150: add      x0, x0, #0xfd8  ; c@"verify_activation_record"
0x100325154: adrp     x2, #0x1003f3000  ; page 0x1003f3000
0x100325158: add      x2, x2, #0x548  ; cf@"activation record is invalid"
0x10032515c: mov      w1, #0
0x100325160: bl       #0x1002d7aec  ; _maLog+0x0  ; _verify_activation_record+0xf8
0x100325164: mov      x28, #0
0x100325168: mov      x23, #0
0x10032516c: b        #0x1003252c4
0x100325170: mov      w26, #0
0x100325174: b        #0x1003251ec
0x100325178: mov      w26, #0
0x10032517c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100325180: add      x8, x8, #0x6b8  ; c@"hE?"
0x100325184: ldr      x19, [x8]  ; -> cf@"SkipActivationRandomnessCheck"
0x100325188: mov      x0, x21
0x10032518c: mov      x2, x19
0x100325190: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x128
0x100325194: mov      x29, x29
0x100325198: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x130
0x10032519c: mov      x23, x0
0x1003251a0: bl       #0x10000240c  ; _isNSNumber+0x0  ; _verify_activation_record+0x138
0x1003251a4: mov      x29, x29
0x1003251a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x140
0x1003251ac: mov      x24, x0
0x1003251b0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x148
0x1003251b4: mov      x0, x23
0x1003251b8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x150
0x1003251bc: cbz      x24, #0x1003251ec
0x1003251c0: mov      x0, x21
0x1003251c4: mov      x2, x19
0x1003251c8: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x160
0x1003251cc: mov      x29, x29
0x1003251d0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x168
0x1003251d4: mov      x19, x0
0x1003251d8: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _verify_activation_record+0x170
0x1003251dc: mov      x22, x0
0x1003251e0: mov      x0, x19
0x1003251e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x17c
0x1003251e8: b        #0x1003251f0
0x1003251ec: mov      w22, #0
0x1003251f0: stur     xzr, [x29, #-0x58]
0x1003251f4: sub      x1, x29, #0x58
0x1003251f8: ldur     x0, [x29, #-0x68]
0x1003251fc: bl       #0x100323e34  ; _extract_account_token+0x0  ; _verify_activation_record+0x194
0x100325200: mov      x29, x29
0x100325204: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x19c
0x100325208: mov      x23, x0
0x10032520c: ldur     x0, [x29, #-0x58]
0x100325210: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record+0x1a8
0x100325214: mov      x19, x0
0x100325218: cbz      x23, #0x100325284
0x10032521c: str      w22, [sp, #0x14]
0x100325220: str      x19, [sp, #0x18]
0x100325224: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100325228: add      x8, x8, #0x9b0  ; c@"HQ?"
0x10032522c: ldr      x19, [x8]  ; -> cf@"ActivationRandomness"
0x100325230: mov      x0, x21
0x100325234: mov      x2, x19
0x100325238: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x1d0
0x10032523c: mov      x29, x29
0x100325240: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x1d8
0x100325244: mov      x24, x0
0x100325248: bl       #0x100002480  ; _isNSString+0x0  ; _verify_activation_record+0x1e0
0x10032524c: mov      x29, x29
0x100325250: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x1e8
0x100325254: mov      x25, x0
0x100325258: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x1f0
0x10032525c: mov      x0, x24
0x100325260: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x1f8
0x100325264: cbz      x25, #0x1003252ec
0x100325268: mov      x0, x21
0x10032526c: mov      x2, x19
0x100325270: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x208
0x100325274: mov      x29, x29
0x100325278: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x210
0x10032527c: str      x0, [sp, #0x58]
0x100325280: b        #0x1003252f0
0x100325284: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100325288: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032528c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100325290: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100325294: add      x0, x0, #0xfd8  ; c@"verify_activation_record"
0x100325298: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x10032529c: add      x5, x5, #0x2a8  ; cf@"Failed to retrieve account token."
0x1003252a0: mov      w1, #0x197
0x1003252a4: mov      x3, #-1
0x1003252a8: mov      x4, x19
0x1003252ac: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record+0x244
0x1003252b0: mov      x29, x29
0x1003252b4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x24c
0x1003252b8: mov      x28, x0
0x1003252bc: mov      x0, x19
0x1003252c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x258
0x1003252c4: stp      xzr, xzr, [sp, #0x50]
0x1003252c8: stp      xzr, xzr, [sp, #0x68]
0x1003252cc: mov      x20, #0
0x1003252d0: mov      x22, #0
0x1003252d4: mov      x27, #0
0x1003252d8: str      xzr, [sp, #0x48]
0x1003252dc: mov      x24, #0
0x1003252e0: mov      x25, #0
0x1003252e4: mov      w19, #3
0x1003252e8: b        #0x100325598
0x1003252ec: str      xzr, [sp, #0x58]
0x1003252f0: adrp     x28, #0x1003fb000  ; page 0x1003fb000
0x1003252f4: ldr      x0, [x28, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x1003252f8: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_activation_record+0x290
0x1003252fc: mov      x29, x29
0x100325300: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x298
0x100325304: mov      x24, x0
0x100325308: adrp     x25, #0x1003ed000  ; page 0x1003ed000
0x10032530c: add      x25, x25, #0x5c8  ; cf@"SerialNumber"
0x100325310: mov      x2, x25
0x100325314: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_activation_record+0x2ac
0x100325318: mov      x20, x0
0x10032531c: mov      x0, x24
0x100325320: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x2b8
0x100325324: ldr      x0, [x28, #0x40]  ; -> _OBJC_CLASS_$_GestaltHlpr+0x0
0x100325328: bl       #0x1003508a0  ; objc_msgSend$getSharedInstance  ; _verify_activation_record+0x2c0
0x10032532c: mov      x29, x29
0x100325330: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x2c8
0x100325334: mov      x24, x0
0x100325338: adrp     x27, #0x1003ed000  ; page 0x1003ed000
0x10032533c: add      x27, x27, #0x608  ; cf@"UniqueDeviceID"
0x100325340: mov      x2, x27
0x100325344: bl       #0x10034fdc0  ; objc_msgSend$copyAnswer:  ; _verify_activation_record+0x2dc
0x100325348: mov      x22, x0
0x10032534c: mov      x0, x24
0x100325350: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record+0x2e8
0x100325354: mov      x0, x23
0x100325358: mov      x2, x19
0x10032535c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x2f4
0x100325360: mov      x29, x29
0x100325364: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x2fc
0x100325368: str      x0, [sp, #0x28]
0x10032536c: mov      x0, x23
0x100325370: mov      x2, x25
0x100325374: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x30c
0x100325378: mov      x29, x29
0x10032537c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x314
0x100325380: mov      x19, x0
0x100325384: mov      x0, x23
0x100325388: mov      x2, x27
0x10032538c: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record+0x324
0x100325390: mov      x29, x29
0x100325394: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record+0x32c
0x100325398: str      x0, [sp, #0x70]
0x10032539c: adrp     x2, #0x1003ed000  ; page 0x1003ed000