0x1002fc178: pacibsp  
0x1002fc17c: sub      sp, sp, #0x80
0x1002fc180: stp      x24, x23, [sp, #0x40]
0x1002fc184: stp      x22, x21, [sp, #0x50]
0x1002fc188: stp      x20, x19, [sp, #0x60]
0x1002fc18c: stp      x29, x30, [sp, #0x70]
0x1002fc190: add      x29, sp, #0x70
0x1002fc194: mov      x20, x1
0x1002fc198: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fc19c: ldr      x8, [x8, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002fc1a0: ldr      x8, [x8]
0x1002fc1a4: str      x8, [sp, #0x38]
0x1002fc1a8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_deactivate+0x30
0x1002fc1ac: mov      x19, x0
0x1002fc1b0: cbz      w20, #0x1002fc4e0
0x1002fc1b4: adrp     x22, #0x1003fb000  ; page 0x1003fb000
0x1002fc1b8: ldr      x22, [x22, #0x198]  ; -> __mh_execute_header+0x19a
0x1002fc1bc: bl       #0x100002bb8  ; _copy_activation_records_directory_path+0x0  ; _handle_deactivate+0x44
0x1002fc1c0: mov      x29, x29
0x1002fc1c4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_deactivate+0x4c
0x1002fc1c8: mov      x20, x0
0x1002fc1cc: bl       #0x1002fcd50  ; _delete_an_item+0x0  ; _handle_deactivate+0x54
0x1002fc1d0: mov      x0, x20
0x1002fc1d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x5c
0x1002fc1d8: bl       #0x100311abc  ; _copy_uik_path+0x0  ; _handle_deactivate+0x60
0x1002fc1dc: mov      x29, x29
0x1002fc1e0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_deactivate+0x68
0x1002fc1e4: mov      x20, x0
0x1002fc1e8: bl       #0x1002fcd50  ; _delete_an_item+0x0  ; _handle_deactivate+0x70
0x1002fc1ec: mov      x0, x20
0x1002fc1f0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x78
0x1002fc1f4: bl       #0x100311850  ; _copy_regulatory_images_directory_path+0x0  ; _handle_deactivate+0x7c
0x1002fc1f8: mov      x29, x29
0x1002fc1fc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_deactivate+0x84
0x1002fc200: mov      x20, x0
0x1002fc204: adrp     x2, #0x1003ef000  ; page 0x1003ef000
0x1002fc208: add      x2, x2, #0x7c8  ; cf@"regulatory_images.plist"
0x1002fc20c: bl       #0x100352380  ; objc_msgSend$stringByAppendingPathComponent:  ; _handle_deactivate+0x94
0x1002fc210: mov      x29, x29
0x1002fc214: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_deactivate+0x9c
0x1002fc218: mov      x21, x0
0x1002fc21c: bl       #0x1002fcd50  ; _delete_an_item+0x0  ; _handle_deactivate+0xa4
0x1002fc220: mov      x0, x21
0x1002fc224: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0xac
0x1002fc228: mov      x0, x20
0x1002fc22c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0xb4
0x1002fc230: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc234: add      x8, x8, #0x540  ; _kMAOptionsUseSystemKeychainSharediPadOnly+0x0
0x1002fc238: ldr      x8, [x8]  ; -> cf@"UseSystemKeychainSharediPadOnly"
0x1002fc23c: stp      x8, x22, [sp, #0x28]
0x1002fc240: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fc244: ldr      x0, [x8, #0x138]  ; -> __mh_execute_header+0x18e
0x1002fc248: add      x2, sp, #0x30
0x1002fc24c: add      x3, sp, #0x28
0x1002fc250: mov      w4, #1
0x1002fc254: bl       #0x100350540  ; objc_msgSend$dictionaryWithObjects:forKeys:count:  ; _handle_deactivate+0xdc
0x1002fc258: mov      x29, x29
0x1002fc25c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_deactivate+0xe4
0x1002fc260: mov      x20, x0
0x1002fc264: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc268: add      x8, x8, #0x140  ; _LOCKDOWN_KEYCHAIN_GROUP+0x0
0x1002fc26c: ldr      x0, [x8]  ; -> cf@"lockdown-identities"
0x1002fc270: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc274: add      x8, x8, #0x148  ; _ACTIVATION_IDENTITY_KEYCHAIN_LABEL+0x0
0x1002fc278: ldr      x1, [x8]  ; -> cf@"com.apple.lockdown.identity.activation"
0x1002fc27c: str      xzr, [sp, #0x20]
0x1002fc280: add      x3, sp, #0x20
0x1002fc284: mov      x2, x20
0x1002fc288: bl       #0x100312b68  ; _delete_identity+0x0  ; _handle_deactivate+0x110
0x1002fc28c: mov      x22, x0
0x1002fc290: ldr      x0, [sp, #0x20]
0x1002fc294: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_deactivate+0x11c
0x1002fc298: mov      x21, x0
0x1002fc29c: tbnz     w22, #0, #0x1002fc2bc
0x1002fc2a0: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002fc2a4: add      x0, x0, #0x3e1  ; c@"handle_deactivate"
0x1002fc2a8: str      x21, [sp]
0x1002fc2ac: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002fc2b0: add      x2, x2, #0x5e8  ; cf@"Failed to delete device identity: %@"
0x1002fc2b4: mov      w1, #0
0x1002fc2b8: bl       #0x1002d7aec  ; _maLog+0x0  ; _handle_deactivate+0x140
0x1002fc2bc: bl       #0x100312390  ; _copy_ucrt_path+0x0  ; _handle_deactivate+0x144
0x1002fc2c0: mov      x29, x29
0x1002fc2c4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_deactivate+0x14c
0x1002fc2c8: mov      x22, x0
0x1002fc2cc: bl       #0x1002fcd50  ; _delete_an_item+0x0  ; _handle_deactivate+0x154
0x1002fc2d0: mov      x0, x22
0x1002fc2d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x15c
0x1002fc2d8: str      x21, [sp, #0x18]
0x1002fc2dc: add      x2, sp, #0x18
0x1002fc2e0: mov      w0, #2
0x1002fc2e4: mov      w1, #1
0x1002fc2e8: bl       #0x100339130  ; _libaks_system_key_operate+0x0  ; _handle_deactivate+0x170
0x1002fc2ec: mov      x23, x0
0x1002fc2f0: ldr      x0, [sp, #0x18]
0x1002fc2f4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_deactivate+0x17c
0x1002fc2f8: mov      x22, x0
0x1002fc2fc: mov      x0, x21
0x1002fc300: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x188
0x1002fc304: tbnz     w23, #0, #0x1002fc32c
0x1002fc308: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; _handle_deactivate+0x190
0x1002fc30c: mov      x29, x29
0x1002fc310: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_deactivate+0x198
0x1002fc314: mov      x21, x0
0x1002fc318: mov      w1, #0x11
0x1002fc31c: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; _handle_deactivate+0x1a4
0x1002fc320: cbnz     w0, #0x1002fc594
0x1002fc324: mov      x0, x21
0x1002fc328: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x1b0
0x1002fc32c: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002fc330: add      x0, x0, #0x3e1  ; c@"handle_deactivate"
0x1002fc334: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002fc338: add      x2, x2, #0x608  ; cf@"UIK bumped."
0x1002fc33c: mov      w1, #0
0x1002fc340: bl       #0x1002d7aec  ; _maLog+0x0  ; _handle_deactivate+0x1c8
0x1002fc344: str      x22, [sp, #0x10]
0x1002fc348: add      x2, sp, #0x10
0x1002fc34c: mov      w0, #2
0x1002fc350: mov      w1, #2
0x1002fc354: bl       #0x100339130  ; _libaks_system_key_operate+0x0  ; _handle_deactivate+0x1dc
0x1002fc358: mov      x23, x0
0x1002fc35c: ldr      x0, [sp, #0x10]
0x1002fc360: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _handle_deactivate+0x1e8
0x1002fc364: mov      x21, x0
0x1002fc368: mov      x0, x22
0x1002fc36c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x1f4
0x1002fc370: tbnz     w23, #0, #0x1002fc398
0x1002fc374: bl       #0x1002d7818  ; _copyLoggingHandle+0x0  ; _handle_deactivate+0x1fc
0x1002fc378: mov      x29, x29
0x1002fc37c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_deactivate+0x204
0x1002fc380: mov      x22, x0
0x1002fc384: mov      w1, #0x11
0x1002fc388: bl       #0x10034f10c  ; __merge_dict_cb.cold.1+0xf4c  ; _handle_deactivate+0x210
0x1002fc38c: cbnz     w0, #0x1002fc5a4
0x1002fc390: mov      x0, x22
0x1002fc394: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x21c
0x1002fc398: adrp     x0, #0x1003b9000  ; page 0x1003b9000
0x1002fc39c: add      x0, x0, #0x3e1  ; c@"handle_deactivate"
0x1002fc3a0: adrp     x2, #0x1003ec000  ; page 0x1003ec000
0x1002fc3a4: add      x2, x2, #0xba8  ; cf@"UIK committed."
0x1002fc3a8: mov      w1, #0
0x1002fc3ac: bl       #0x1002d7aec  ; _maLog+0x0  ; _handle_deactivate+0x234
0x1002fc3b0: bl       #0x1003122cc  ; _copy_device_region_info_path+0x0  ; _handle_deactivate+0x238
0x1002fc3b4: mov      x29, x29
0x1002fc3b8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _handle_deactivate+0x240
0x1002fc3bc: mov      x22, x0
0x1002fc3c0: bl       #0x1002fcd50  ; _delete_an_item+0x0  ; _handle_deactivate+0x248
0x1002fc3c4: mov      x0, x22
0x1002fc3c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x250
0x1002fc3cc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc3d0: add      x8, x8, #0x7e8  ; c@"(J?"
0x1002fc3d4: ldr      x2, [x8]  ; -> cf@"UCRTOOBForbidden"
0x1002fc3d8: mov      x0, x19
0x1002fc3dc: mov      x1, #0
0x1002fc3e0: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x268
0x1002fc3e4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc3e8: add      x8, x8, #0x938  ; c@"hO?"
0x1002fc3ec: ldr      x2, [x8]  ; -> cf@"UCRTOOBForbiddenCount"
0x1002fc3f0: mov      x0, x19
0x1002fc3f4: mov      x1, #0
0x1002fc3f8: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x280
0x1002fc3fc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc400: add      x8, x8, #0x7f0  ; c@"HJ?"
0x1002fc404: ldr      x2, [x8]  ; -> cf@"DCRTOOBForbidden"
0x1002fc408: mov      x0, x19
0x1002fc40c: mov      x1, #0
0x1002fc410: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x298
0x1002fc414: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc418: add      x8, x8, #0x928  ; c@"(O?"
0x1002fc41c: ldr      x2, [x8]  ; -> cf@"DCRTOOBForbiddenCount"
0x1002fc420: mov      x0, x19
0x1002fc424: mov      x1, #0
0x1002fc428: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x2b0
0x1002fc42c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc430: add      x8, x8, #0x7f8  ; c@"hJ?"
0x1002fc434: ldr      x2, [x8]  ; -> cf@"SDCRTOOBForbidden"
0x1002fc438: mov      x0, x19
0x1002fc43c: mov      x1, #0
0x1002fc440: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x2c8
0x1002fc444: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc448: add      x8, x8, #0x930  ; c@"HO?"
0x1002fc44c: ldr      x2, [x8]  ; -> cf@"SDCRTOOBForbiddenCount"
0x1002fc450: mov      x0, x19
0x1002fc454: mov      x1, #0
0x1002fc458: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x2e0
0x1002fc45c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc460: add      x8, x8, #0x6d0  ; _kMAUCRTHealingRequired+0x0
0x1002fc464: ldr      x2, [x8]  ; -> cf@"UCRTHealingRequired"
0x1002fc468: mov      x0, x19
0x1002fc46c: mov      x1, #0
0x1002fc470: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x2f8
0x1002fc474: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc478: add      x8, x8, #0x6d8  ; _kMAUCRTUpgradeRequired+0x0
0x1002fc47c: ldr      x2, [x8]  ; -> cf@"UCRTUpgradeRequired"
0x1002fc480: mov      x0, x19
0x1002fc484: mov      x1, #0
0x1002fc488: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x310
0x1002fc48c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc490: add      x8, x8, #0x6f0  ; c@"HF?"
0x1002fc494: ldr      x2, [x8]  ; -> cf@"UIKUpgradeRequired"
0x1002fc498: mov      x0, x19
0x1002fc49c: mov      x1, #0
0x1002fc4a0: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x328
0x1002fc4a4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc4a8: add      x8, x8, #0x670  ; _kMALastBuildActivatedKey+0x0
0x1002fc4ac: ldr      x2, [x8]  ; -> cf@"LastActivated"
0x1002fc4b0: mov      x0, x19
0x1002fc4b4: mov      x1, #0
0x1002fc4b8: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x340
0x1002fc4bc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc4c0: add      x8, x8, #0x6c8  ; _kMAActivationExpired+0x0
0x1002fc4c4: ldr      x2, [x8]  ; -> cf@"ActivationExpired"
0x1002fc4c8: mov      x0, x19
0x1002fc4cc: mov      x1, #0
0x1002fc4d0: bl       #0x1002e1d78  ; _data_ark_remove+0x0  ; _handle_deactivate+0x358
0x1002fc4d4: mov      x0, x20
0x1002fc4d8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x360
0x1002fc4dc: b        #0x1002fc4e4
0x1002fc4e0: mov      x21, #0
0x1002fc4e4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc4e8: add      x8, x8, #0x6f8  ; c@"hF?"
0x1002fc4ec: ldr      x2, [x8]  ; -> cf@"BrickState"
0x1002fc4f0: adrp     x3, #0x1003fb000  ; page 0x1003fb000
0x1002fc4f4: ldr      x3, [x3, #0x198]  ; -> __mh_execute_header+0x19a
0x1002fc4f8: mov      x0, x19
0x1002fc4fc: mov      x1, #0
0x1002fc500: mov      w4, #1
0x1002fc504: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _handle_deactivate+0x38c
0x1002fc508: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc50c: add      x8, x8, #0x668  ; c@"hD?"
0x1002fc510: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x1002fc514: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc518: add      x8, x8, #0x340  ; c@"H8?"
0x1002fc51c: ldr      x3, [x8]  ; -> cf@"Unactivated"
0x1002fc520: mov      x0, x19
0x1002fc524: mov      x1, #0
0x1002fc528: mov      w4, #1
0x1002fc52c: bl       #0x1002e1788  ; _data_ark_set+0x0  ; _handle_deactivate+0x3b4
0x1002fc530: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc534: add      x8, x8, #0xca0  ; c@"h\?"
0x1002fc538: ldr      x0, [x8]  ; -> cf@"com.apple.mobileactivationd.temporalactivation"
0x1002fc53c: bl       #0x10034f5c0  ; objc_msgSend$UTF8String  ; _handle_deactivate+0x3c4
0x1002fc540: bl       #0x10034f37c  ; __merge_dict_cb.cold.1+0x11bc  ; _handle_deactivate+0x3c8
0x1002fc544: adrp     x8, #0x100400000  ; page 0x100400000
0x1002fc548: ldr      x0, [x8, #0xc28]  ; -> __mh_execute_header+0x0
0x1002fc54c: str      xzr, [x8, #0xc28]
0x1002fc550: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x3d8
0x1002fc554: mov      x0, x21
0x1002fc558: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x3e0
0x1002fc55c: mov      x0, x19
0x1002fc560: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _handle_deactivate+0x3e8
0x1002fc564: ldr      x8, [sp, #0x38]
0x1002fc568: adrp     x9, #0x1003fb000  ; page 0x1003fb000
0x1002fc56c: ldr      x9, [x9, #0x4a8]  ; -> __mh_execute_header+0x1fc
0x1002fc570: ldr      x9, [x9]
0x1002fc574: cmp      x9, x8
0x1002fc578: b.ne     #0x1002fc5b4
0x1002fc57c: ldp      x29, x30, [sp, #0x70]
0x1002fc580: ldp      x20, x19, [sp, #0x60]
0x1002fc584: ldp      x22, x21, [sp, #0x50]
0x1002fc588: ldp      x24, x23, [sp, #0x40]
0x1002fc58c: add      sp, sp, #0x80
0x1002fc590: retab    
0x1002fc594: mov      x0, x22
0x1002fc598: mov      x1, x21
0x1002fc59c: bl       #0x10034adf0  ; _handle_deactivate.cold.1+0x0  ; _handle_deactivate+0x424
0x1002fc5a0: b        #0x1002fc324
0x1002fc5a4: mov      x0, x21
0x1002fc5a8: mov      x1, x22
0x1002fc5ac: bl       #0x10034ae24  ; _handle_deactivate.cold.2+0x0  ; _handle_deactivate+0x434
0x1002fc5b0: b        #0x1002fc390
0x1002fc5b4: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _handle_deactivate+0x43c
0x1002fc5b8: pacibsp  
0x1002fc5bc: stp      x20, x19, [sp, #-0x20]!
0x1002fc5c0: stp      x29, x30, [sp, #0x10]
0x1002fc5c4: add      x29, sp, #0x10
0x1002fc5c8: mov      x20, x1
0x1002fc5cc: mov      x19, x0
0x1002fc5d0: ldr      x0, [x1, #0x20]
0x1002fc5d4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x1c
0x1002fc5d8: ldr      x0, [x20, #0x28]
0x1002fc5dc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x24
0x1002fc5e0: ldr      x0, [x20, #0x30]
0x1002fc5e4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x2c
0x1002fc5e8: ldr      x0, [x20, #0x38]
0x1002fc5ec: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x34
0x1002fc5f0: ldr      x0, [x20, #0x40]
0x1002fc5f4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x3c
0x1002fc5f8: ldr      x0, [x20, #0x48]
0x1002fc5fc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x44
0x1002fc600: ldr      x0, [x20, #0x50]
0x1002fc604: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x4c
0x1002fc608: ldr      x0, [x20, #0x58]
0x1002fc60c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x54
0x1002fc610: ldr      x1, [x20, #0x60]
0x1002fc614: add      x0, x19, #0x60
0x1002fc618: mov      w2, #7
0x1002fc61c: bl       #0x10034e74c  ; __merge_dict_cb.cold.1+0x58c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x64
0x1002fc620: ldr      x1, [x20, #0x68]
0x1002fc624: add      x0, x19, #0x68
0x1002fc628: mov      w2, #8
0x1002fc62c: bl       #0x10034e74c  ; __merge_dict_cb.cold.1+0x58c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x74
0x1002fc630: ldr      x1, [x20, #0x70]
0x1002fc634: add      x0, x19, #0x70
0x1002fc638: mov      w2, #8
0x1002fc63c: bl       #0x10034e74c  ; __merge_dict_cb.cold.1+0x58c  ; ___copy_helper_block_e8_32s40s48s56s64s72s80s88s96b104r112r120r+0x84
0x1002fc640: ldr      x1, [x20, #0x78]
0x1002fc644: add      x0, x19, #0x78
0x1002fc648: mov      w2, #8
0x1002fc64c: ldp      x29, x30, [sp, #0x10]
0x1002fc650: ldp      x20, x19, [sp], #0x20
0x1002fc654: autibsp  
0x1002fc658: eor      x16, x30, x30, lsl #1
0x1002fc65c: tbz      x16, #0x3e, #0x1002fc664
0x1002fc660: brk      #0xc471
0x1002fc664: b        #0x10034e74c
0x1002fc668: pacibsp  
0x1002fc66c: stp      x20, x19, [sp, #-0x20]!
0x1002fc670: stp      x29, x30, [sp, #0x10]
0x1002fc674: add      x29, sp, #0x10
0x1002fc678: mov      x19, x0
0x1002fc67c: ldr      x0, [x0, #0x78]
0x1002fc680: mov      w1, #8
0x1002fc684: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x1c
0x1002fc688: ldr      x0, [x19, #0x70]
0x1002fc68c: mov      w1, #8
0x1002fc690: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x28
0x1002fc694: ldr      x0, [x19, #0x68]
0x1002fc698: mov      w1, #8
0x1002fc69c: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x34
0x1002fc6a0: ldr      x0, [x19, #0x60]
0x1002fc6a4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x3c
0x1002fc6a8: ldr      x0, [x19, #0x58]
0x1002fc6ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x44
0x1002fc6b0: ldr      x0, [x19, #0x50]
0x1002fc6b4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x4c
0x1002fc6b8: ldr      x0, [x19, #0x48]
0x1002fc6bc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x54
0x1002fc6c0: ldr      x0, [x19, #0x40]
0x1002fc6c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x5c
0x1002fc6c8: ldr      x0, [x19, #0x38]
0x1002fc6cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x64
0x1002fc6d0: ldr      x0, [x19, #0x30]
0x1002fc6d4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x6c
0x1002fc6d8: ldr      x0, [x19, #0x28]
0x1002fc6dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s72s80s88s96s104r112r120r+0x74
0x1002fc6e0: ldr      x0, [x19, #0x20]
0x1002fc6e4: ldp      x29, x30, [sp, #0x10]
0x1002fc6e8: ldp      x20, x19, [sp], #0x20
0x1002fc6ec: autibsp  
0x1002fc6f0: eor      x16, x30, x30, lsl #1
0x1002fc6f4: tbz      x16, #0x3e, #0x1002fc6fc
0x1002fc6f8: brk      #0xc471
0x1002fc6fc: b        #0x10034f00c
0x1002fc700: pacibsp  
0x1002fc704: stp      x20, x19, [sp, #-0x20]!
0x1002fc708: stp      x29, x30, [sp, #0x10]
0x1002fc70c: add      x29, sp, #0x10
0x1002fc710: mov      x19, x1
0x1002fc714: mov      x20, x0
0x1002fc718: ldr      x0, [x1, #0x20]
0x1002fc71c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64b+0x1c
0x1002fc720: ldr      x0, [x19, #0x28]
0x1002fc724: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64b+0x24
0x1002fc728: ldr      x0, [x19, #0x30]
0x1002fc72c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64b+0x2c
0x1002fc730: ldr      x0, [x19, #0x38]
0x1002fc734: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48s56s64b+0x34
0x1002fc738: ldr      x1, [x19, #0x40]
0x1002fc73c: add      x0, x20, #0x40
0x1002fc740: mov      w2, #7
0x1002fc744: ldp      x29, x30, [sp, #0x10]
0x1002fc748: ldp      x20, x19, [sp], #0x20
0x1002fc74c: autibsp  
0x1002fc750: eor      x16, x30, x30, lsl #1
0x1002fc754: tbz      x16, #0x3e, #0x1002fc75c
0x1002fc758: brk      #0xc471
0x1002fc75c: b        #0x10034e74c
0x1002fc760: pacibsp  
0x1002fc764: stp      x20, x19, [sp, #-0x20]!
0x1002fc768: stp      x29, x30, [sp, #0x10]
0x1002fc76c: add      x29, sp, #0x10
0x1002fc770: mov      x19, x0
0x1002fc774: ldr      x0, [x0, #0x40]
0x1002fc778: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s+0x18
0x1002fc77c: ldr      x0, [x19, #0x38]
0x1002fc780: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s+0x20
0x1002fc784: ldr      x0, [x19, #0x30]
0x1002fc788: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s+0x28
0x1002fc78c: ldr      x0, [x19, #0x28]
0x1002fc790: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___destroy_helper_block_e8_32s40s48s56s64s+0x30
0x1002fc794: ldr      x0, [x19, #0x20]
0x1002fc798: ldp      x29, x30, [sp, #0x10]
0x1002fc79c: ldp      x20, x19, [sp], #0x20
0x1002fc7a0: autibsp  
0x1002fc7a4: eor      x16, x30, x30, lsl #1
0x1002fc7a8: tbz      x16, #0x3e, #0x1002fc7b0
0x1002fc7ac: brk      #0xc471
0x1002fc7b0: b        #0x10034f00c
0x1002fc7b4: pacibsp  
0x1002fc7b8: stp      x24, x23, [sp, #-0x40]!
0x1002fc7bc: stp      x22, x21, [sp, #0x10]
0x1002fc7c0: stp      x20, x19, [sp, #0x20]
0x1002fc7c4: stp      x29, x30, [sp, #0x30]
0x1002fc7c8: add      x29, sp, #0x30
0x1002fc7cc: mov      x22, x2
0x1002fc7d0: mov      x23, x1
0x1002fc7d4: mov      x20, x0
0x1002fc7d8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc7dc: add      x8, x8, #0x7f0  ; c@"HJ?"
0x1002fc7e0: ldr      x0, [x8]  ; -> cf@"DCRTOOBForbidden"
0x1002fc7e4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dcrtOOBAlreadyPerformed+0x30
0x1002fc7e8: mov      x19, x0
0x1002fc7ec: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fc7f0: ldr      x24, [x8, #0x160]  ; -> __mh_execute_header+0x193
0x1002fc7f4: mov      x0, x20
0x1002fc7f8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dcrtOOBAlreadyPerformed+0x44
0x1002fc7fc: mov      x21, x0
0x1002fc800: mov      x0, x24
0x1002fc804: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; _dcrtOOBAlreadyPerformed+0x50
0x1002fc808: mov      x20, x0
0x1002fc80c: cbz      w23, #0x1002fc84c
0x1002fc810: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc814: add      x8, x8, #0x7f8  ; c@"hJ?"
0x1002fc818: ldr      x0, [x8]  ; -> cf@"SDCRTOOBForbidden"
0x1002fc81c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _dcrtOOBAlreadyPerformed+0x68
0x1002fc820: mov      x23, x0
0x1002fc824: mov      x0, x19
0x1002fc828: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dcrtOOBAlreadyPerformed+0x74
0x1002fc82c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc830: add      x8, x8, #0x518  ; c@"h??"
0x1002fc834: ldr      x3, [x8]  ; -> cf@"sdcrtAttestation"
0x1002fc838: adrp     x2, #0x1003fb000  ; page 0x1003fb000
0x1002fc83c: ldr      x2, [x2, #0x198]  ; -> __mh_execute_header+0x19a
0x1002fc840: mov      x0, x20
0x1002fc844: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _dcrtOOBAlreadyPerformed+0x90
0x1002fc848: mov      x19, x23
0x1002fc84c: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002fc850: ldr      x0, [x8, #0x240]  ; -> __mh_execute_header+0x1af
0x1002fc854: mov      x2, x22
0x1002fc858: bl       #0x1003513e0  ; objc_msgSend$numberWithBool:  ; _dcrtOOBAlreadyPerformed+0xa4
0x1002fc85c: mov      x29, x29
0x1002fc860: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dcrtOOBAlreadyPerformed+0xac
0x1002fc864: mov      x22, x0
0x1002fc868: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc86c: add      x8, x8, #0x530  ; _kMAOptionsCanonicalizeDcrtOIDs+0x0
0x1002fc870: ldr      x3, [x8]  ; -> cf@"CanonicalizeDcrtOIDs"
0x1002fc874: mov      x0, x20
0x1002fc878: mov      x2, x22
0x1002fc87c: bl       #0x100351ea0  ; objc_msgSend$setObject:forKeyedSubscript:  ; _dcrtOOBAlreadyPerformed+0xc8
0x1002fc880: mov      x0, x22
0x1002fc884: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dcrtOOBAlreadyPerformed+0xd0
0x1002fc888: mov      x0, x21
0x1002fc88c: mov      x1, #0
0x1002fc890: mov      x2, x19
0x1002fc894: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _dcrtOOBAlreadyPerformed+0xe0
0x1002fc898: mov      x29, x29
0x1002fc89c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dcrtOOBAlreadyPerformed+0xe8
0x1002fc8a0: mov      x22, x0
0x1002fc8a4: mov      x0, x21
0x1002fc8a8: mov      x1, #0
0x1002fc8ac: mov      x2, #0
0x1002fc8b0: mov      x3, x20
0x1002fc8b4: mov      x4, #0
0x1002fc8b8: bl       #0x100003d88  ; _copyDCRT+0x0  ; _dcrtOOBAlreadyPerformed+0x104
0x1002fc8bc: mov      x29, x29
0x1002fc8c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dcrtOOBAlreadyPerformed+0x10c
0x1002fc8c4: mov      x23, x0
0x1002fc8c8: mov      x0, x21
0x1002fc8cc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dcrtOOBAlreadyPerformed+0x118
0x1002fc8d0: cbz      x23, #0x1002fc8dc
0x1002fc8d4: mov      w21, #1
0x1002fc8d8: b        #0x1002fc910
0x1002fc8dc: mov      x0, x22
0x1002fc8e0: bl       #0x10000240c  ; _isNSNumber+0x0  ; _dcrtOOBAlreadyPerformed+0x12c
0x1002fc8e4: mov      x29, x29
0x1002fc8e8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _dcrtOOBAlreadyPerformed+0x134
0x1002fc8ec: cbz      x0, #0x1002fc90c
0x1002fc8f0: mov      x21, x0
0x1002fc8f4: mov      x0, x22
0x1002fc8f8: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _dcrtOOBAlreadyPerformed+0x144
0x1002fc8fc: mov      x24, x0
0x1002fc900: mov      x0, x21
0x1002fc904: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dcrtOOBAlreadyPerformed+0x150
0x1002fc908: tbnz     w24, #0, #0x1002fc8d4
0x1002fc90c: mov      w21, #0
0x1002fc910: mov      x0, x20
0x1002fc914: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dcrtOOBAlreadyPerformed+0x160
0x1002fc918: mov      x0, x19
0x1002fc91c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dcrtOOBAlreadyPerformed+0x168
0x1002fc920: mov      x0, x22
0x1002fc924: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dcrtOOBAlreadyPerformed+0x170
0x1002fc928: mov      x0, x23
0x1002fc92c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _dcrtOOBAlreadyPerformed+0x178
0x1002fc930: mov      x0, x21
0x1002fc934: ldp      x29, x30, [sp, #0x30]
0x1002fc938: ldp      x20, x19, [sp, #0x20]
0x1002fc93c: ldp      x22, x21, [sp, #0x10]
0x1002fc940: ldp      x24, x23, [sp], #0x40
0x1002fc944: retab    
0x1002fc948: pacibsp  
0x1002fc94c: stp      x22, x21, [sp, #-0x30]!
0x1002fc950: stp      x20, x19, [sp, #0x10]
0x1002fc954: stp      x29, x30, [sp, #0x20]
0x1002fc958: add      x29, sp, #0x20
0x1002fc95c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fc960: add      x8, x8, #0x7e8  ; c@"(J?"
0x1002fc964: ldr      x19, [x8]  ; -> cf@"UCRTOOBForbidden"
0x1002fc968: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _ucrtOOBAlreadyPerformed+0x20
0x1002fc96c: mov      x21, x0
0x1002fc970: mov      x1, #0
0x1002fc974: mov      x2, x19
0x1002fc978: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _ucrtOOBAlreadyPerformed+0x30
0x1002fc97c: mov      x29, x29
0x1002fc980: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _ucrtOOBAlreadyPerformed+0x38
0x1002fc984: mov      x19, x0
0x1002fc988: mov      x0, x21
0x1002fc98c: mov      x1, #0
0x1002fc990: bl       #0x1002db660  ; _copyUCRT+0x0  ; _ucrtOOBAlreadyPerformed+0x48
0x1002fc994: mov      x20, x0
0x1002fc998: mov      x0, x21
0x1002fc99c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _ucrtOOBAlreadyPerformed+0x54
0x1002fc9a0: cbz      x20, #0x1002fc9b4
0x1002fc9a4: mov      x0, x20
0x1002fc9a8: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _ucrtOOBAlreadyPerformed+0x60
0x1002fc9ac: mov      w20, #1
0x1002fc9b0: b        #0x1002fc9e8
0x1002fc9b4: mov      x0, x19
0x1002fc9b8: bl       #0x10000240c  ; _isNSNumber+0x0  ; _ucrtOOBAlreadyPerformed+0x70
0x1002fc9bc: mov      x29, x29
0x1002fc9c0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _ucrtOOBAlreadyPerformed+0x78
0x1002fc9c4: cbz      x0, #0x1002fc9e4
0x1002fc9c8: mov      x20, x0
0x1002fc9cc: mov      x0, x19
0x1002fc9d0: bl       #0x10034fac0  ; objc_msgSend$boolValue  ; _ucrtOOBAlreadyPerformed+0x88
0x1002fc9d4: mov      x21, x0
0x1002fc9d8: mov      x0, x20
0x1002fc9dc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _ucrtOOBAlreadyPerformed+0x94
0x1002fc9e0: tbnz     w21, #0, #0x1002fc9ac
0x1002fc9e4: mov      w20, #0
0x1002fc9e8: mov      x0, x19
0x1002fc9ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _ucrtOOBAlreadyPerformed+0xa4
0x1002fc9f0: mov      x0, x20
0x1002fc9f4: ldp      x29, x30, [sp, #0x20]
0x1002fc9f8: ldp      x20, x19, [sp, #0x10]
0x1002fc9fc: ldp      x22, x21, [sp], #0x30
0x1002fca00: retab    
0x1002fca04: pacibsp  
0x1002fca08: sub      sp, sp, #0x70
0x1002fca0c: stp      x24, x23, [sp, #0x30]
0x1002fca10: stp      x22, x21, [sp, #0x40]
0x1002fca14: stp      x20, x19, [sp, #0x50]
0x1002fca18: stp      x29, x30, [sp, #0x60]
0x1002fca1c: add      x29, sp, #0x60
0x1002fca20: mov      x20, x2
0x1002fca24: mov      x21, x0
0x1002fca28: mov      x0, x1
0x1002fca2c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___dealwith_activation_block_invoke+0x28
0x1002fca30: mov      x19, x0
0x1002fca34: mov      x0, x20
0x1002fca38: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___dealwith_activation_block_invoke+0x34
0x1002fca3c: mov      x20, x0
0x1002fca40: adrp     x23, #0x1003d1000  ; page 0x1003d1000
0x1002fca44: add      x23, x23, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002fca48: cbz      x19, #0x1002fcaf0
0x1002fca4c: ldr      x2, [x23]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fca50: adrp     x22, #0x1003b8000  ; page 0x1003b8000
0x1002fca54: add      x22, x22, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fca58: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1002fca5c: add      x5, x5, #0x408  ; cf@"Failed to validate activation record."
0x1002fca60: mov      x0, x22
0x1002fca64: mov      w1, #0xf1a
0x1002fca68: mov      x3, #-1
0x1002fca6c: mov      x4, x19
0x1002fca70: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___dealwith_activation_block_invoke+0x6c
0x1002fca74: mov      x29, x29
0x1002fca78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___dealwith_activation_block_invoke+0x74
0x1002fca7c: ldr      x8, [x21, #0x30]
0x1002fca80: ldr      x9, [x8, #8]  ; -> cf@"DCRTOOBForbidden"
0x1002fca84: ldr      x8, [x9, #0x28]  ; -> __mh_execute_header+0x7c8
0x1002fca88: str      x0, [x9, #0x28]
0x1002fca8c: mov      x0, x8
0x1002fca90: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x8c
0x1002fca94: str      x19, [sp]
0x1002fca98: adrp     x2, #0x1003ec000  ; page 0x1003ec000
0x1002fca9c: add      x2, x2, #0x588  ; cf@"%@"
0x1002fcaa0: mov      x0, x22
0x1002fcaa4: mov      w1, #1
0x1002fcaa8: bl       #0x1002d7aec  ; _maLog+0x0  ; ___dealwith_activation_block_invoke+0xa4
0x1002fcaac: ldr      x0, [x21, #0x20]
0x1002fcab0: bl       #0x1002f1e84  ; _shouldEnforceValidActivationRecord+0x0  ; ___dealwith_activation_block_invoke+0xac
0x1002fcab4: cbz      w0, #0x1002fcaf0
0x1002fcab8: ldr      x0, [x21, #0x20]
0x1002fcabc: str      x19, [sp]
0x1002fcac0: adrp     x3, #0x1003b8000  ; page 0x1003b8000
0x1002fcac4: add      x3, x3, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fcac8: adrp     x6, #0x1003ec000  ; page 0x1003ec000
0x1002fcacc: add      x6, x6, #0x588  ; cf@"%@"
0x1002fcad0: mov      w1, #0x22
0x1002fcad4: mov      x2, #-1
0x1002fcad8: mov      w4, #0xf1e
0x1002fcadc: mov      x5, #0
0x1002fcae0: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; ___dealwith_activation_block_invoke+0xdc
0x1002fcae4: mov      w24, #1
0x1002fcae8: cbnz     x20, #0x1002fcaf8
0x1002fcaec: b        #0x1002fcb94
0x1002fcaf0: mov      w24, #0
0x1002fcaf4: cbz      x20, #0x1002fcb94
0x1002fcaf8: ldr      x2, [x23]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002fcafc: adrp     x22, #0x1003b8000  ; page 0x1003b8000
0x1002fcb00: add      x22, x22, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fcb04: adrp     x5, #0x1003f0000  ; page 0x1003f0000
0x1002fcb08: add      x5, x5, #0x1a8  ; cf@"Failed to validate UCRT."
0x1002fcb0c: mov      x0, x22
0x1002fcb10: mov      w1, #0xf23
0x1002fcb14: mov      x3, #-1
0x1002fcb18: mov      x4, x20
0x1002fcb1c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; ___dealwith_activation_block_invoke+0x118
0x1002fcb20: mov      x29, x29
0x1002fcb24: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___dealwith_activation_block_invoke+0x120
0x1002fcb28: ldr      x8, [x21, #0x30]
0x1002fcb2c: ldr      x9, [x8, #8]  ; -> __mh_execute_header+0x0
0x1002fcb30: ldr      x8, [x9, #0x28]
0x1002fcb34: str      x0, [x9, #0x28]
0x1002fcb38: mov      x0, x8
0x1002fcb3c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x138
0x1002fcb40: str      x20, [sp]
0x1002fcb44: adrp     x2, #0x1003ec000  ; page 0x1003ec000
0x1002fcb48: add      x2, x2, #0x588  ; cf@"%@"
0x1002fcb4c: mov      x0, x22
0x1002fcb50: mov      w1, #1
0x1002fcb54: bl       #0x1002d7aec  ; _maLog+0x0  ; ___dealwith_activation_block_invoke+0x150
0x1002fcb58: ldr      x0, [x21, #0x20]
0x1002fcb5c: bl       #0x1002f201c  ; _shouldEnforceValidUCRT+0x0  ; ___dealwith_activation_block_invoke+0x158
0x1002fcb60: cbz      w0, #0x1002fcb94
0x1002fcb64: ldr      x0, [x21, #0x20]
0x1002fcb68: str      x20, [sp]
0x1002fcb6c: adrp     x3, #0x1003b8000  ; page 0x1003b8000
0x1002fcb70: add      x3, x3, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fcb74: adrp     x6, #0x1003ec000  ; page 0x1003ec000
0x1002fcb78: add      x6, x6, #0x588  ; cf@"%@"
0x1002fcb7c: mov      w1, #0x22
0x1002fcb80: mov      x2, #-1
0x1002fcb84: mov      w4, #0xf27
0x1002fcb88: mov      x5, #0
0x1002fcb8c: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; ___dealwith_activation_block_invoke+0x188
0x1002fcb90: b        #0x1002fcb98
0x1002fcb94: cbz      w24, #0x1002fcc30
0x1002fcb98: adrp     x0, #0x1003b8000  ; page 0x1003b8000
0x1002fcb9c: add      x0, x0, #0xcc1  ; c@"dealwith_activation_block_invoke"
0x1002fcba0: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002fcba4: add      x2, x2, #0x1c8  ; cf@"Deactivating device..."
0x1002fcba8: mov      w1, #1
0x1002fcbac: bl       #0x1002d7aec  ; _maLog+0x0  ; ___dealwith_activation_block_invoke+0x1a8
0x1002fcbb0: bl       #0x100005e00  ; _copyMobileActivationSerialQueue+0x0  ; ___dealwith_activation_block_invoke+0x1ac
0x1002fcbb4: mov      x29, x29
0x1002fcbb8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___dealwith_activation_block_invoke+0x1b4
0x1002fcbbc: mov      x22, x0
0x1002fcbc0: add      x8, sp, #8
0x1002fcbc4: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x1002fcbc8: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x1002fcbcc: mov      x17, x8
0x1002fcbd0: movk     x17, #0x6ae1, lsl #48
0x1002fcbd4: pacda    x16, x17
0x1002fcbd8: str      x16, [sp, #8]
0x1002fcbdc: adrp     x9, #0x100353000  ; page 0x100353000
0x1002fcbe0: ldr      d0, [x9, #0x8a0]
0x1002fcbe4: str      d0, [sp, #0x10]
0x1002fcbe8: add      x8, x8, #0x10
0x1002fcbec: adrp     x16, #0x1002fc000  ; page 0x1002fc000
0x1002fcbf0: add      x16, x16, #0xc74  ; ___dealwith_activation_block_invoke_2+0x0
0x1002fcbf4: pacia    x16, x8
0x1002fcbf8: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1002fcbfc: add      x8, x8, #0x40  ; ___block_descriptor_40_e8_32s_e5_v8?0l+0x0
0x1002fcc00: stp      x16, x8, [sp, #0x18]
0x1002fcc04: ldr      x0, [x21, #0x20]
0x1002fcc08: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___dealwith_activation_block_invoke+0x204
0x1002fcc0c: str      x0, [sp, #0x28]
0x1002fcc10: add      x1, sp, #8
0x1002fcc14: mov      x0, x22
0x1002fcc18: bl       #0x10034ec8c  ; __merge_dict_cb.cold.1+0xacc  ; ___dealwith_activation_block_invoke+0x214
0x1002fcc1c: mov      x0, x22
0x1002fcc20: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x21c
0x1002fcc24: ldr      x0, [sp, #0x28]
0x1002fcc28: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x224
0x1002fcc2c: b        #0x1002fcc4c
0x1002fcc30: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcc34: add      x8, x8, #0x908  ; _kMAEnhancedActivationValidationBootSessionUUID+0x0
0x1002fcc38: ldr      x2, [x8]  ; -> cf@"EnhancedActivationValidationBootSessionUUID"
0x1002fcc3c: ldp      x0, x3, [x21, #0x20]
0x1002fcc40: mov      x1, #0
0x1002fcc44: mov      w4, #1
0x1002fcc48: bl       #0x1002e1788  ; _data_ark_set+0x0  ; ___dealwith_activation_block_invoke+0x244
0x1002fcc4c: mov      x0, x20
0x1002fcc50: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x24c
0x1002fcc54: mov      x0, x19
0x1002fcc58: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; ___dealwith_activation_block_invoke+0x254
0x1002fcc5c: ldp      x29, x30, [sp, #0x60]
0x1002fcc60: ldp      x20, x19, [sp, #0x50]
0x1002fcc64: ldp      x22, x21, [sp, #0x40]
0x1002fcc68: ldp      x24, x23, [sp, #0x30]
0x1002fcc6c: add      sp, sp, #0x70
0x1002fcc70: retab    
0x1002fcc74: ldr      x0, [x0, #0x20]
0x1002fcc78: mov      w1, #1
0x1002fcc7c: b        #0x1002fc178
0x1002fcc80: pacibsp  
0x1002fcc84: stp      x20, x19, [sp, #-0x20]!
0x1002fcc88: stp      x29, x30, [sp, #0x10]
0x1002fcc8c: add      x29, sp, #0x10
0x1002fcc90: mov      x19, x1
0x1002fcc94: mov      x20, x0
0x1002fcc98: ldr      x0, [x1, #0x20]
0x1002fcc9c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48r+0x1c
0x1002fcca0: ldr      x0, [x19, #0x28]
0x1002fcca4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; ___copy_helper_block_e8_32s40s48r+0x24
0x1002fcca8: ldr      x1, [x19, #0x30]
0x1002fccac: add      x0, x20, #0x30  ; 0x30
0x1002fccb0: mov      w2, #8
0x1002fccb4: ldp      x29, x30, [sp, #0x10]
0x1002fccb8: ldp      x20, x19, [sp], #0x20
0x1002fccbc: autibsp  
0x1002fccc0: eor      x16, x30, x30, lsl #1
0x1002fccc4: tbz      x16, #0x3e, #0x1002fcccc
0x1002fccc8: brk      #0xc471
0x1002fcccc: b        #0x10034e74c
0x1002fccd0: pacibsp  
0x1002fccd4: stp      x20, x19, [sp, #-0x20]!
0x1002fccd8: stp      x29, x30, [sp, #0x10]
0x1002fccdc: add      x29, sp, #0x10
0x1002fcce0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcce4: add      x8, x8, #0x668  ; c@"hD?"
0x1002fcce8: ldr      x2, [x8]  ; -> cf@"ActivationState"
0x1002fccec: mov      x1, #0
0x1002fccf0: bl       #0x1000020e0  ; _data_ark_copy+0x0  ; _is_temporal_activation+0x20
0x1002fccf4: mov      x29, x29
0x1002fccf8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_temporal_activation+0x28
0x1002fccfc: mov      x19, x0
0x1002fcd00: bl       #0x100002480  ; _isNSString+0x0  ; _is_temporal_activation+0x30
0x1002fcd04: mov      x29, x29
0x1002fcd08: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _is_temporal_activation+0x38
0x1002fcd0c: mov      x20, x0
0x1002fcd10: mov      x0, x19
0x1002fcd14: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_temporal_activation+0x44
0x1002fcd18: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002fcd1c: add      x8, x8, #0x350  ; _kMAActivationStateFactoryActivated+0x0
0x1002fcd20: ldr      x2, [x8]  ; -> cf@"FactoryActivated"
0x1002fcd24: mov      x0, x20
0x1002fcd28: bl       #0x100350ea0  ; objc_msgSend$isEqualToString:  ; _is_temporal_activation+0x58
0x1002fcd2c: mov      x19, x0
0x1002fcd30: mov      x0, x20
0x1002fcd34: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _is_temporal_activation+0x64
0x1002fcd38: mov      x0, x19
0x1002fcd3c: ldp      x29, x30, [sp, #0x10]
0x1002fcd40: ldp      x20, x19, [sp], #0x20
0x1002fcd44: retab    
0x1002fcd48: mov      w0, #1
0x1002fcd4c: ret      
0x1002fcd50: pacibsp  
0x1002fcd54: sub      sp, sp, #0x50
0x1002fcd58: stp      x22, x21, [sp, #0x20]
0x1002fcd5c: stp      x20, x19, [sp, #0x30]
0x1002fcd60: stp      x29, x30, [sp, #0x40]
0x1002fcd64: add      x29, sp, #0x40
0x1002fcd68: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _delete_an_item+0x18
0x1002fcd6c: mov      x19, x0
0x1002fcd70: adrp     x22, #0x1003fb000  ; page 0x1003fb000
0x1002fcd74: ldr      x0, [x22, #0x220]  ; -> c@"list"
0x1002fcd78: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _delete_an_item+0x28
0x1002fcd7c: mov      x29, x29
0x1002fcd80: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _delete_an_item+0x30
0x1002fcd84: mov      x20, x0
0x1002fcd88: mov      x2, x19
0x1002fcd8c: bl       #0x100350680  ; objc_msgSend$fileExistsAtPath:  ; _delete_an_item+0x3c
0x1002fcd90: mov      x21, x0
0x1002fcd94: mov      x0, x20
0x1002fcd98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0x48
0x1002fcd9c: cbz      w21, #0x1002fce14
0x1002fcda0: ldr      x0, [x22, #0x220]  ; -> c@"list"
0x1002fcda4: bl       #0x1003503e0  ; objc_msgSend$defaultManager  ; _delete_an_item+0x54
0x1002fcda8: mov      x29, x29
0x1002fcdac: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _delete_an_item+0x5c
0x1002fcdb0: mov      x21, x0
0x1002fcdb4: str      xzr, [sp, #0x18]
0x1002fcdb8: add      x3, sp, #0x18
0x1002fcdbc: mov      x2, x19
0x1002fcdc0: bl       #0x100351880  ; objc_msgSend$removeItemAtPath:error:  ; _delete_an_item+0x70
0x1002fcdc4: mov      x22, x0
0x1002fcdc8: ldr      x0, [sp, #0x18]
0x1002fcdcc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _delete_an_item+0x7c
0x1002fcdd0: mov      x20, x0
0x1002fcdd4: mov      x0, x21
0x1002fcdd8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0x88
0x1002fcddc: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x1002fcde0: add      x0, x0, #0x121  ; c@"delete_an_item"
0x1002fcde4: tbz      w22, #0, #0x1002fcdf8
0x1002fcde8: str      x19, [sp]
0x1002fcdec: adrp     x2, #0x1003f1000  ; page 0x1003f1000
0x1002fcdf0: add      x2, x2, #0x108  ; cf@"Successfully deleted %@"
0x1002fcdf4: b        #0x1002fce04
0x1002fcdf8: stp      x19, x20, [sp]
0x1002fcdfc: adrp     x2, #0x1003f0000  ; page 0x1003f0000
0x1002fce00: add      x2, x2, #0x8a8  ; cf@"Failed to delete %@: %@"
0x1002fce04: mov      w1, #0
0x1002fce08: bl       #0x1002d7aec  ; _maLog+0x0  ; _delete_an_item+0xb8
0x1002fce0c: mov      x0, x20
0x1002fce10: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0xc0
0x1002fce14: mov      x0, x19
0x1002fce18: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _delete_an_item+0xc8
0x1002fce1c: ldp      x29, x30, [sp, #0x40]
0x1002fce20: ldp      x20, x19, [sp, #0x30]
0x1002fce24: ldp      x22, x21, [sp, #0x20]
0x1002fce28: add      sp, sp, #0x50
0x1002fce2c: retab    