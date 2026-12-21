# _verify_activation_record  0x100325068..0x100325820  (0x7b8 bytes, 494 insns)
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
0x100325098: bl       #0x10034f01c  ; -> __merge_dict_cb.cold.1+0xe5c
0x10032509c: str      x0, [sp, #0x60]
0x1003250a0: mov      x0, x20
0x1003250a4: bl       #0x10034f01c  ; -> __merge_dict_cb.cold.1+0xe5c
0x1003250a8: mov      x20, x0
0x1003250ac: mov      x0, x19
0x1003250b0: bl       #0x10034f01c  ; -> __merge_dict_cb.cold.1+0xe5c
0x1003250b4: mov      x21, x0
0x1003250b8: stur     x20, [x29, #-0x68]
0x1003250bc: mov      x0, x20
0x1003250c0: bl       #0x10033a108  ; -> _isNSDictionary
0x1003250c4: mov      x29, x29
0x1003250c8: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003250cc: mov      x19, x0
0x1003250d0: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003250d4: cbz      x19, #0x10032514c
0x1003250d8: cbz      x21, #0x100325170
0x1003250dc: adrp     x8, #0x1003d1000
0x1003250e0: add      x8, x8, #0x6a8
0x1003250e4: ldr      x19, [x8]
0x1003250e8: mov      x0, x21
0x1003250ec: mov      x2, x19
0x1003250f0: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003250f4: mov      x29, x29
0x1003250f8: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003250fc: mov      x22, x0
0x100325100: bl       #0x10000240c  ; -> _isNSNumber
0x100325104: mov      x29, x29
0x100325108: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x10032510c: mov      x23, x0
0x100325110: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325114: mov      x0, x22
0x100325118: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x10032511c: cbz      x23, #0x100325178
0x100325120: mov      x0, x21
0x100325124: mov      x2, x19
0x100325128: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x10032512c: mov      x29, x29
0x100325130: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325134: mov      x19, x0
0x100325138: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x10032513c: mov      x26, x0
0x100325140: mov      x0, x19
0x100325144: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325148: b        #0x10032517c  ; -> _verify_activation_record+0x114
0x10032514c: adrp     x0, #0x1003bc000
0x100325150: add      x0, x0, #0xfd8
0x100325154: adrp     x2, #0x1003f3000
0x100325158: add      x2, x2, #0x548  ; STR 'activation record is invalid'
0x10032515c: mov      w1, #0
0x100325160: bl       #0x1002d7aec  ; -> _maLog
0x100325164: mov      x28, #0
0x100325168: mov      x23, #0
0x10032516c: b        #0x1003252c4  ; -> _verify_activation_record+0x25c
0x100325170: mov      w26, #0
0x100325174: b        #0x1003251ec  ; -> _verify_activation_record+0x184
0x100325178: mov      w26, #0
0x10032517c: adrp     x8, #0x1003d1000
0x100325180: add      x8, x8, #0x6b8
0x100325184: ldr      x19, [x8]
0x100325188: mov      x0, x21
0x10032518c: mov      x2, x19
0x100325190: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325194: mov      x29, x29
0x100325198: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x10032519c: mov      x23, x0
0x1003251a0: bl       #0x10000240c  ; -> _isNSNumber
0x1003251a4: mov      x29, x29
0x1003251a8: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003251ac: mov      x24, x0
0x1003251b0: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003251b4: mov      x0, x23
0x1003251b8: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003251bc: cbz      x24, #0x1003251ec
0x1003251c0: mov      x0, x21
0x1003251c4: mov      x2, x19
0x1003251c8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003251cc: mov      x29, x29
0x1003251d0: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003251d4: mov      x19, x0
0x1003251d8: bl       #0x10034fac0  ; -> _objc_msgSend$boolValue
0x1003251dc: mov      x22, x0
0x1003251e0: mov      x0, x19
0x1003251e4: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003251e8: b        #0x1003251f0  ; -> _verify_activation_record+0x188
0x1003251ec: mov      w22, #0
0x1003251f0: stur     xzr, [x29, #-0x58]
0x1003251f4: sub      x1, x29, #0x58
0x1003251f8: ldur     x0, [x29, #-0x68]
0x1003251fc: bl       #0x100323e34  ; -> _extract_account_token
0x100325200: mov      x29, x29
0x100325204: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325208: mov      x23, x0
0x10032520c: ldur     x0, [x29, #-0x58]
0x100325210: bl       #0x10034f01c  ; -> __merge_dict_cb.cold.1+0xe5c
0x100325214: mov      x19, x0
0x100325218: cbz      x23, #0x100325284
0x10032521c: str      w22, [sp, #0x14]
0x100325220: str      x19, [sp, #0x18]
0x100325224: adrp     x8, #0x1003d1000
0x100325228: add      x8, x8, #0x9b0
0x10032522c: ldr      x19, [x8]
0x100325230: mov      x0, x21
0x100325234: mov      x2, x19
0x100325238: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x10032523c: mov      x29, x29
0x100325240: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325244: mov      x24, x0
0x100325248: bl       #0x100002480  ; -> _isNSString
0x10032524c: mov      x29, x29
0x100325250: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325254: mov      x25, x0
0x100325258: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x10032525c: mov      x0, x24
0x100325260: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325264: cbz      x25, #0x1003252ec
0x100325268: mov      x0, x21
0x10032526c: mov      x2, x19
0x100325270: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325274: mov      x29, x29
0x100325278: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x10032527c: str      x0, [sp, #0x58]
0x100325280: b        #0x1003252f0  ; -> _verify_activation_record+0x288
0x100325284: adrp     x8, #0x1003d1000
0x100325288: add      x8, x8, #0x120
0x10032528c: ldr      x2, [x8]
0x100325290: adrp     x0, #0x1003bc000
0x100325294: add      x0, x0, #0xfd8
0x100325298: adrp     x5, #0x1003f0000
0x10032529c: add      x5, x5, #0x2a8  ; STR 'Failed to retrieve account token.'
0x1003252a0: mov      w1, #0x197
0x1003252a4: mov      x3, #-1
0x1003252a8: mov      x4, x19
0x1003252ac: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1003252b0: mov      x29, x29
0x1003252b4: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003252b8: mov      x28, x0
0x1003252bc: mov      x0, x19
0x1003252c0: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003252c4: stp      xzr, xzr, [sp, #0x50]
0x1003252c8: stp      xzr, xzr, [sp, #0x68]
0x1003252cc: mov      x20, #0
0x1003252d0: mov      x22, #0
0x1003252d4: mov      x27, #0
0x1003252d8: str      xzr, [sp, #0x48]
0x1003252dc: mov      x24, #0
0x1003252e0: mov      x25, #0
0x1003252e4: mov      w19, #3
0x1003252e8: b        #0x100325598  ; -> _verify_activation_record+0x530
0x1003252ec: str      xzr, [sp, #0x58]
0x1003252f0: adrp     x28, #0x1003fb000
0x1003252f4: ldr      x0, [x28, #0x40]
0x1003252f8: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1003252fc: mov      x29, x29
0x100325300: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325304: mov      x24, x0
0x100325308: adrp     x25, #0x1003ed000
0x10032530c: add      x25, x25, #0x5c8  ; STR 'SerialNumber'
0x100325310: mov      x2, x25
0x100325314: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x100325318: mov      x20, x0
0x10032531c: mov      x0, x24
0x100325320: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325324: ldr      x0, [x28, #0x40]
0x100325328: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x10032532c: mov      x29, x29
0x100325330: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325334: mov      x24, x0
0x100325338: adrp     x27, #0x1003ed000
0x10032533c: add      x27, x27, #0x608  ; STR 'UniqueDeviceID'
0x100325340: mov      x2, x27
0x100325344: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x100325348: mov      x22, x0
0x10032534c: mov      x0, x24
0x100325350: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325354: mov      x0, x23
0x100325358: mov      x2, x19
0x10032535c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325360: mov      x29, x29
0x100325364: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325368: str      x0, [sp, #0x28]
0x10032536c: mov      x0, x23
0x100325370: mov      x2, x25
0x100325374: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325378: mov      x29, x29
0x10032537c: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325380: mov      x19, x0
0x100325384: mov      x0, x23
0x100325388: mov      x2, x27
0x10032538c: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x100325390: mov      x29, x29
0x100325394: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325398: str      x0, [sp, #0x70]
0x10032539c: adrp     x2, #0x1003ed000
0x1003253a0: add      x2, x2, #0x648  ; STR 'MobileEquipmentIdentifier'
0x1003253a4: mov      x0, x23
0x1003253a8: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003253ac: mov      x29, x29
0x1003253b0: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003253b4: str      x0, [sp, #0x20]
0x1003253b8: adrp     x2, #0x1003ed000
0x1003253bc: add      x2, x2, #0x48  ; STR 'InternationalMobileEquipmentIdentity'
0x1003253c0: mov      x0, x23
0x1003253c4: bl       #0x1003515a0  ; -> _objc_msgSend$objectForKeyedSubscript:
0x1003253c8: mov      x29, x29
0x1003253cc: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003253d0: str      x0, [sp, #0x30]
0x1003253d4: str      x20, [sp, #0x68]
0x1003253d8: mov      x0, x20
0x1003253dc: bl       #0x100002480  ; -> _isNSString
0x1003253e0: mov      x29, x29
0x1003253e4: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003253e8: mov      x24, x0
0x1003253ec: str      x19, [sp, #0x48]
0x1003253f0: cbz      x0, #0x100325430
0x1003253f4: mov      x0, x19
0x1003253f8: bl       #0x100002480  ; -> _isNSString
0x1003253fc: mov      x29, x29
0x100325400: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325404: mov      x25, x0
0x100325408: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x10032540c: mov      x0, x24
0x100325410: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325414: cbz      x25, #0x10032542c
0x100325418: ldr      x0, [sp, #0x68]
0x10032541c: mov      x2, x19
0x100325420: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x100325424: mov      x24, x0
0x100325428: b        #0x100325430  ; -> _verify_activation_record+0x3c8
0x10032542c: mov      w24, #0
0x100325430: mov      x20, x22
0x100325434: mov      x0, x22
0x100325438: bl       #0x100002480  ; -> _isNSString
0x10032543c: mov      x29, x29
0x100325440: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325444: cbz      x0, #0x100325544
0x100325448: mov      x25, x0
0x10032544c: ldr      x0, [sp, #0x70]
0x100325450: bl       #0x100002480  ; -> _isNSString
0x100325454: mov      x29, x29
0x100325458: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x10032545c: mov      x27, x0
0x100325460: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325464: mov      x0, x25
0x100325468: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x10032546c: cbz      x27, #0x100325544
0x100325470: mov      x0, x20
0x100325474: ldr      x2, [sp, #0x70]
0x100325478: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x10032547c: and      w8, w24, w0
0x100325480: tbz      w8, #0, #0x100325544
0x100325484: cbz      w26, #0x100325654
0x100325488: ldr      x0, [x28, #0x40]
0x10032548c: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x100325490: mov      x29, x29
0x100325494: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325498: mov      x22, x0
0x10032549c: adrp     x2, #0x1003ed000
0x1003254a0: add      x2, x2, #0x648  ; STR 'MobileEquipmentIdentifier'
0x1003254a4: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1003254a8: str      x0, [sp, #0x38]
0x1003254ac: mov      x0, x22
0x1003254b0: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003254b4: ldr      x0, [x28, #0x40]
0x1003254b8: bl       #0x1003508a0  ; -> _objc_msgSend$getSharedInstance
0x1003254bc: mov      x29, x29
0x1003254c0: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003254c4: mov      x22, x0
0x1003254c8: adrp     x2, #0x1003ed000
0x1003254cc: add      x2, x2, #0x48  ; STR 'InternationalMobileEquipmentIdentity'
0x1003254d0: bl       #0x10034fdc0  ; -> _objc_msgSend$copyAnswer:
0x1003254d4: mov      x24, x0
0x1003254d8: mov      x0, x22
0x1003254dc: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003254e0: ldr      x19, [sp, #0x30]
0x1003254e4: orr      x8, x24, x19
0x1003254e8: str      x24, [sp, #0x50]
0x1003254ec: cbz      x8, #0x100325664
0x1003254f0: mov      x0, x24
0x1003254f4: bl       #0x100002480  ; -> _isNSString
0x1003254f8: mov      x29, x29
0x1003254fc: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325500: ldp      x24, x27, [sp, #0x20]
0x100325504: cbz      x0, #0x100325670
0x100325508: mov      x22, x0
0x10032550c: mov      x0, x19
0x100325510: bl       #0x100002480  ; -> _isNSString
0x100325514: mov      x29, x29
0x100325518: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x10032551c: mov      x25, x0
0x100325520: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325524: mov      x0, x22
0x100325528: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x10032552c: cbz      x25, #0x100325670
0x100325530: ldr      x0, [sp, #0x50]
0x100325534: mov      x2, x19
0x100325538: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x10032553c: mov      x19, x0
0x100325540: b        #0x100325674  ; -> _verify_activation_record+0x60c
0x100325544: adrp     x8, #0x1003d1000
0x100325548: add      x8, x8, #0x120
0x10032554c: ldr      x2, [x8]
0x100325550: adrp     x0, #0x1003bc000
0x100325554: add      x0, x0, #0xfd8
0x100325558: adrp     x5, #0x1003f3000
0x10032555c: add      x5, x5, #0x568  ; STR 'Invalid Serial/UDID.'
0x100325560: mov      w1, #0x1ba
0x100325564: mov      x3, #-1
0x100325568: mov      x4, #0
0x10032556c: bl       #0x100321bf8  ; -> _createMobileActivationError
0x100325570: mov      x29, x29
0x100325574: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325578: mov      x28, x0
0x10032557c: ldr      x0, [sp, #0x18]
0x100325580: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325584: mov      x22, #0
0x100325588: str      xzr, [sp, #0x50]
0x10032558c: mov      w19, #4
0x100325590: ldp      x24, x27, [sp, #0x20]
0x100325594: ldr      x25, [sp, #0x30]
0x100325598: ldr      x8, [sp, #0x40]
0x10032559c: cbz      x8, #0x1003255b8
0x1003255a0: mov      x0, x28
0x1003255a4: str      x22, [sp, #0x38]
0x1003255a8: mov      x26, x8
0x1003255ac: bl       #0x10034f02c  ; -> __merge_dict_cb.cold.1+0xe6c
0x1003255b0: str      x28, [x26]
0x1003255b4: ldr      x22, [sp, #0x38]
0x1003255b8: mov      x0, x25
0x1003255bc: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003255c0: mov      x0, x24
0x1003255c4: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003255c8: ldr      x0, [sp, #0x70]
0x1003255cc: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003255d0: ldr      x0, [sp, #0x48]
0x1003255d4: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003255d8: mov      x0, x27
0x1003255dc: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003255e0: ldr      x0, [sp, #0x50]
0x1003255e4: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003255e8: mov      x0, x22
0x1003255ec: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003255f0: mov      x0, x20
0x1003255f4: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003255f8: ldr      x0, [sp, #0x68]
0x1003255fc: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325600: ldr      x0, [sp, #0x58]
0x100325604: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325608: mov      x0, x23
0x10032560c: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325610: mov      x0, x28
0x100325614: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325618: mov      x0, x21
0x10032561c: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325620: ldur     x0, [x29, #-0x68]
0x100325624: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325628: ldr      x0, [sp, #0x60]
0x10032562c: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325630: mov      x0, x19
0x100325634: ldp      x29, x30, [sp, #0xe0]
0x100325638: ldp      x20, x19, [sp, #0xd0]
0x10032563c: ldp      x22, x21, [sp, #0xc0]
0x100325640: ldp      x24, x23, [sp, #0xb0]
0x100325644: ldp      x26, x25, [sp, #0xa0]
0x100325648: ldp      x28, x27, [sp, #0x90]
0x10032564c: add      sp, sp, #0xf0
0x100325650: retab    
0x100325654: str      xzr, [sp, #0x38]
0x100325658: str      xzr, [sp, #0x50]
0x10032565c: ldp      x24, x27, [sp, #0x20]
0x100325660: b        #0x1003256e0  ; -> _verify_activation_record+0x678
0x100325664: mov      w19, #1
0x100325668: ldp      x24, x27, [sp, #0x20]
0x10032566c: b        #0x100325674  ; -> _verify_activation_record+0x60c
0x100325670: mov      w19, #0
0x100325674: ldr      x0, [sp, #0x38]
0x100325678: orr      x8, x0, x24
0x10032567c: cbz      x8, #0x1003256cc
0x100325680: bl       #0x100002480  ; -> _isNSString
0x100325684: mov      x29, x29
0x100325688: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x10032568c: mov      x25, x0
0x100325690: cbz      x0, #0x1003256d0
0x100325694: mov      x0, x24
0x100325698: bl       #0x100002480  ; -> _isNSString
0x10032569c: mov      x29, x29
0x1003256a0: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003256a4: mov      x22, x0
0x1003256a8: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003256ac: mov      x0, x25
0x1003256b0: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x1003256b4: cbz      x22, #0x100325818
0x1003256b8: ldr      x0, [sp, #0x38]
0x1003256bc: mov      x2, x24
0x1003256c0: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x1003256c4: mov      x25, x0
0x1003256c8: b        #0x1003256d0  ; -> _verify_activation_record+0x668
0x1003256cc: mov      w25, #1
0x1003256d0: ldr      w8, [sp, #0x14]
0x1003256d4: tbz      w8, #0, #0x100325768
0x1003256d8: and      w8, w19, w25
0x1003256dc: tbz      w8, #0, #0x1003257c8
0x1003256e0: ldr      x25, [sp, #0x30]
0x1003256e4: ldr      x22, [sp, #0x18]
0x1003256e8: stur     x22, [x29, #-0x60]
0x1003256ec: sub      x3, x29, #0x60
0x1003256f0: ldr      x0, [sp, #0x60]
0x1003256f4: ldur     x1, [x29, #-0x68]
0x1003256f8: mov      x2, x21
0x1003256fc: bl       #0x100324014  ; -> _verify_activation_record_certificates
0x100325700: mov      x19, x0
0x100325704: ldur     x0, [x29, #-0x60]
0x100325708: bl       #0x10034f01c  ; -> __merge_dict_cb.cold.1+0xe5c
0x10032570c: mov      x28, x0
0x100325710: mov      x0, x22
0x100325714: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325718: cmp      x19, #3
0x10032571c: b.lo     #0x1003255b4
0x100325720: adrp     x8, #0x1003d1000
0x100325724: add      x8, x8, #0x120
0x100325728: ldr      x2, [x8]
0x10032572c: adrp     x0, #0x1003bc000
0x100325730: add      x0, x0, #0xfd8
0x100325734: adrp     x5, #0x1003f3000
0x100325738: add      x5, x5, #0x5c8  ; STR 'Failed to verify activation record certificate.'
0x10032573c: mov      w1, #0x1f2
0x100325740: mov      x3, #-1
0x100325744: mov      x4, x28
0x100325748: bl       #0x100321bf8  ; -> _createMobileActivationError
0x10032574c: mov      x29, x29
0x100325750: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325754: mov      x26, x0
0x100325758: mov      x0, x28
0x10032575c: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325760: mov      x28, x26
0x100325764: b        #0x100325810  ; -> _verify_activation_record+0x7a8
0x100325768: ldr      x8, [sp, #0x58]
0x10032576c: cbz      x8, #0x10032579c
0x100325770: mov      x0, x27
0x100325774: bl       #0x100002480  ; -> _isNSString
0x100325778: mov      x29, x29
0x10032577c: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x100325780: mov      x22, x0
0x100325784: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325788: cbz      x22, #0x10032579c
0x10032578c: ldr      x0, [sp, #0x58]
0x100325790: mov      x2, x27
0x100325794: bl       #0x100350ea0  ; -> _objc_msgSend$isEqualToString:
0x100325798: tbnz     w0, #0, #0x1003256d8
0x10032579c: adrp     x8, #0x1003d1000
0x1003257a0: add      x8, x8, #0x120
0x1003257a4: ldr      x2, [x8]
0x1003257a8: ldr      x8, [sp, #0x58]
0x1003257ac: stp      x27, x8, [sp]
0x1003257b0: adrp     x0, #0x1003bc000
0x1003257b4: add      x0, x0, #0xfd8
0x1003257b8: adrp     x5, #0x1003f3000
0x1003257bc: add      x5, x5, #0x588  ; STR 'Invalid Randomness (actual, expected): %@, %@'
0x1003257c0: mov      w1, #0x1e3
0x1003257c4: b        #0x1003257e8  ; -> _verify_activation_record+0x780
0x1003257c8: adrp     x8, #0x1003d1000
0x1003257cc: add      x8, x8, #0x120
0x1003257d0: ldr      x2, [x8]
0x1003257d4: adrp     x0, #0x1003bc000
0x1003257d8: add      x0, x0, #0xfd8
0x1003257dc: adrp     x5, #0x1003f3000
0x1003257e0: add      x5, x5, #0x5a8  ; STR 'Invalid IMEI/MEID.'
0x1003257e4: mov      w1, #0x1ea
0x1003257e8: mov      x3, #-1
0x1003257ec: mov      x4, #0
0x1003257f0: bl       #0x100321bf8  ; -> _createMobileActivationError
0x1003257f4: mov      x29, x29
0x1003257f8: bl       #0x10034f04c  ; -> __merge_dict_cb.cold.1+0xe8c
0x1003257fc: mov      x28, x0
0x100325800: ldr      x0, [sp, #0x18]
0x100325804: bl       #0x10034f00c  ; -> __merge_dict_cb.cold.1+0xe4c
0x100325808: mov      w19, #4
0x10032580c: ldr      x25, [sp, #0x30]
0x100325810: ldr      x22, [sp, #0x38]
0x100325814: b        #0x100325598  ; -> _verify_activation_record+0x530
0x100325818: mov      w25, #0
0x10032581c: b        #0x1003256d0  ; -> _verify_activation_record+0x668
