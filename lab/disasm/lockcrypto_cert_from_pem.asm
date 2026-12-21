0x1002eb318: pacibsp  
0x1002eb31c: sub      sp, sp, #0x50
0x1002eb320: stp      x24, x23, [sp, #0x10]
0x1002eb324: stp      x22, x21, [sp, #0x20]
0x1002eb328: stp      x20, x19, [sp, #0x30]
0x1002eb32c: stp      x29, x30, [sp, #0x40]
0x1002eb330: add      x29, sp, #0x40
0x1002eb334: mov      x20, x1
0x1002eb338: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_cert_from_pem_data+0x20
0x1002eb33c: mov      x19, x0
0x1002eb340: cbz      x0, #0x1002eb398
0x1002eb344: str      xzr, [sp, #8]
0x1002eb348: adrp     x1, #0x1003b4000  ; page 0x1003b4000
0x1002eb34c: add      x1, x1, #0x9d5  ; c@"CERTIFICATE"
0x1002eb350: add      x2, sp, #8
0x1002eb354: mov      x0, x19
0x1002eb358: bl       #0x1002ea764  ; _lockcrypto_decode_pem+0x0  ; _lockcrypto_cert_from_pem_data+0x40
0x1002eb35c: mov      x29, x29
0x1002eb360: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_cert_from_pem_data+0x48
0x1002eb364: mov      x22, x0
0x1002eb368: ldr      x0, [sp, #8]
0x1002eb36c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_cert_from_pem_data+0x54
0x1002eb370: mov      x21, x0
0x1002eb374: cbz      x22, #0x1002eb3e0
0x1002eb378: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002eb37c: ldr      x8, [x8, #0x1a0]  ; -> __mh_execute_header+0x19b
0x1002eb380: ldr      x0, [x8]
0x1002eb384: mov      x1, x22
0x1002eb388: bl       #0x10034e4bc  ; __merge_dict_cb.cold.1+0x2fc  ; _lockcrypto_cert_from_pem_data+0x70
0x1002eb38c: cbz      x0, #0x1002eb40c
0x1002eb390: mov      x23, x0
0x1002eb394: b        #0x1002eb464
0x1002eb398: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb39c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb3a0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb3a4: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eb3a8: add      x0, x0, #0xf5d  ; c@"lockcrypto_cert_from_pem_data"
0x1002eb3ac: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002eb3b0: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002eb3b4: mov      w1, #0x6c6
0x1002eb3b8: mov      x3, #-2
0x1002eb3bc: mov      x4, #0
0x1002eb3c0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_cert_from_pem_data+0xa8
0x1002eb3c4: mov      x29, x29
0x1002eb3c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_cert_from_pem_data+0xb0
0x1002eb3cc: mov      x21, x0
0x1002eb3d0: mov      x22, #0
0x1002eb3d4: cbnz     x20, #0x1002eb454
0x1002eb3d8: mov      x23, #0
0x1002eb3dc: b        #0x1002eb464
0x1002eb3e0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb3e4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb3e8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb3ec: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eb3f0: add      x0, x0, #0xf5d  ; c@"lockcrypto_cert_from_pem_data"
0x1002eb3f4: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eb3f8: add      x5, x5, #0x908  ; cf@"Failed to decode data."
0x1002eb3fc: mov      w1, #0x6cc
0x1002eb400: mov      x3, #-1
0x1002eb404: mov      x4, x21
0x1002eb408: b        #0x1002eb434
0x1002eb40c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb410: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb414: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb418: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002eb41c: add      x0, x0, #0xf5d  ; c@"lockcrypto_cert_from_pem_data"
0x1002eb420: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eb424: add      x5, x5, #0xa68  ; cf@"Failed to create certificate with cert data."
0x1002eb428: mov      w1, #0x6d2
0x1002eb42c: mov      x3, #-1
0x1002eb430: mov      x4, #0
0x1002eb434: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_cert_from_pem_data+0x11c
0x1002eb438: mov      x29, x29
0x1002eb43c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_cert_from_pem_data+0x124
0x1002eb440: mov      x23, x0
0x1002eb444: mov      x0, x21
0x1002eb448: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_cert_from_pem_data+0x130
0x1002eb44c: mov      x21, x23
0x1002eb450: cbz      x20, #0x1002eb3d8
0x1002eb454: mov      x0, x21
0x1002eb458: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_cert_from_pem_data+0x140
0x1002eb45c: mov      x23, #0
0x1002eb460: str      x21, [x20]
0x1002eb464: mov      x0, x21
0x1002eb468: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_cert_from_pem_data+0x150
0x1002eb46c: mov      x0, x22
0x1002eb470: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_cert_from_pem_data+0x158
0x1002eb474: mov      x0, x19
0x1002eb478: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_cert_from_pem_data+0x160
0x1002eb47c: mov      x0, x23
0x1002eb480: ldp      x29, x30, [sp, #0x40]
0x1002eb484: ldp      x20, x19, [sp, #0x30]
0x1002eb488: ldp      x22, x21, [sp, #0x20]
0x1002eb48c: ldp      x24, x23, [sp, #0x10]
0x1002eb490: add      sp, sp, #0x50
0x1002eb494: retab    
0x1002eb498: pacibsp  
0x1002eb49c: stp      x22, x21, [sp, #-0x30]!
0x1002eb4a0: stp      x20, x19, [sp, #0x10]
0x1002eb4a4: stp      x29, x30, [sp, #0x20]
0x1002eb4a8: add      x29, sp, #0x20
0x1002eb4ac: mov      x19, x2
0x1002eb4b0: cbz      x0, #0x1002eb4e8
0x1002eb4b4: cbz      w1, #0x1002eb510
0x1002eb4b8: bl       #0x10034e4dc  ; __merge_dict_cb.cold.1+0x31c  ; _lockcrypto_copy_certificate_validity_date+0x20
0x1002eb4bc: fcmp     d0, #0.0
0x1002eb4c0: b.ne     #0x1002eb540
0x1002eb4c4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb4c8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb4cc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb4d0: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002eb4d4: add      x0, x0, #0x44  ; c@"lockcrypto_copy_certificate_validity_date"
0x1002eb4d8: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eb4dc: add      x5, x5, #0xac8  ; cf@"Failed to obtain 'not valid after' date."
0x1002eb4e0: mov      w1, #0x739
0x1002eb4e4: b        #0x1002eb588
0x1002eb4e8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb4ec: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb4f0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb4f4: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002eb4f8: add      x0, x0, #0x44  ; c@"lockcrypto_copy_certificate_validity_date"
0x1002eb4fc: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002eb500: add      x5, x5, #0x608  ; cf@"Invalid input."
0x1002eb504: mov      w1, #0x732
0x1002eb508: mov      x3, #-2
0x1002eb50c: b        #0x1002eb58c
0x1002eb510: bl       #0x10034e4ec  ; __merge_dict_cb.cold.1+0x32c  ; _lockcrypto_copy_certificate_validity_date+0x78
0x1002eb514: fcmp     d0, #0.0
0x1002eb518: b.ne     #0x1002eb540
0x1002eb51c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb520: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb524: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb528: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002eb52c: add      x0, x0, #0x44  ; c@"lockcrypto_copy_certificate_validity_date"
0x1002eb530: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eb534: add      x5, x5, #0xae8  ; cf@"Failed to obtain 'not valid before' date."
0x1002eb538: mov      w1, #0x73f
0x1002eb53c: b        #0x1002eb588
0x1002eb540: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002eb544: ldr      x0, [x8, #0x130]  ; -> __mh_execute_header+0x18d
0x1002eb548: bl       #0x100350380  ; objc_msgSend$dateWithTimeIntervalSinceReferenceDate:  ; _lockcrypto_copy_certificate_validity_date+0xb0
0x1002eb54c: mov      x29, x29
0x1002eb550: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_copy_certificate_validity_date+0xb8
0x1002eb554: cbz      x0, #0x1002eb568
0x1002eb558: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_copy_certificate_validity_date+0xc0
0x1002eb55c: mov      x21, x0
0x1002eb560: mov      x20, #0
0x1002eb564: b        #0x1002eb5bc
0x1002eb568: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002eb56c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002eb570: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002eb574: adrp     x0, #0x1003b7000  ; page 0x1003b7000
0x1002eb578: add      x0, x0, #0x44  ; c@"lockcrypto_copy_certificate_validity_date"
0x1002eb57c: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002eb580: add      x5, x5, #0xb08  ; cf@"Failed to convert validity date."
0x1002eb584: mov      w1, #0x746
0x1002eb588: mov      x3, #-1
0x1002eb58c: mov      x4, #0
0x1002eb590: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_copy_certificate_validity_date+0xf8
0x1002eb594: mov      x29, x29
0x1002eb598: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_copy_certificate_validity_date+0x100
0x1002eb59c: mov      x20, x0
0x1002eb5a0: cbz      x19, #0x1002eb5b8
0x1002eb5a4: mov      x0, x20
0x1002eb5a8: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_copy_certificate_validity_date+0x110
0x1002eb5ac: mov      x21, #0
0x1002eb5b0: str      x20, [x19]
0x1002eb5b4: b        #0x1002eb5bc
0x1002eb5b8: mov      x21, #0
0x1002eb5bc: mov      x0, x21
0x1002eb5c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_copy_certificate_validity_date+0x128
0x1002eb5c4: mov      x0, x20
0x1002eb5c8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_copy_certificate_validity_date+0x130
0x1002eb5cc: mov      x0, x21
0x1002eb5d0: ldp      x29, x30, [sp, #0x20]
0x1002eb5d4: ldp      x20, x19, [sp, #0x10]
0x1002eb5d8: ldp      x22, x21, [sp], #0x30
0x1002eb5dc: autibsp  
0x1002eb5e0: eor      x16, x30, x30, lsl #1
0x1002eb5e4: tbz      x16, #0x3e, #0x1002eb5ec
0x1002eb5e8: brk      #0xc471
0x1002eb5ec: b        #0x10034ef5c
0x1002eb5f0: pacibsp  
0x1002eb5f4: stp      x29, x30, [sp, #-0x10]!
0x1002eb5f8: mov      x29, sp
0x1002eb5fc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002eb600: ldr      x0, [x8, #0x128]  ; -> __mh_execute_header+0x18c
0x1002eb604: adrp     x2, #0x100354000  ; page 0x100354000
0x1002eb608: add      x2, x2, #0xb96  ; _P384_PUBKEY_BYTES_LEN+0x1
0x1002eb60c: mov      w3, #2
0x1002eb610: bl       #0x100350260  ; objc_msgSend$dataWithBytes:length:  ; ___lockcrypto_query_oid_der_sequence_data_block_invoke+0x20
0x1002eb614: mov      x29, x29
0x1002eb618: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; ___lockcrypto_query_oid_der_sequence_data_block_invoke+0x28
0x1002eb61c: adrp     x9, #0x100400000  ; page 0x100400000
0x1002eb620: ldr      x8, [x9, #0xbf8]  ; -> __mh_execute_header+0x0
0x1002eb624: str      x0, [x9, #0xbf8]
0x1002eb628: mov      x0, x8
0x1002eb62c: ldp      x29, x30, [sp], #0x10
0x1002eb630: autibsp  
0x1002eb634: eor      x16, x30, x30, lsl #1
0x1002eb638: tbz      x16, #0x3e, #0x1002eb640
0x1002eb63c: brk      #0xc471
0x1002eb640: b        #0x10034f00c
0x1002eb644: adrp     x8, #0x100400000  ; page 0x100400000
0x1002eb648: ldr      x8, [x8, #0xc10]  ; -> __mh_execute_header+0x0
0x1002eb64c: cmn      x8, #1
0x1002eb650: b.ne     #0x1002eb66c
0x1002eb654: adrp     x8, #0x100400000  ; page 0x100400000
0x1002eb658: ldr      x0, [x8, #0xc08]  ; -> __mh_execute_header+0x0
0x1002eb65c: eor      x16, x30, x30, lsl #1
0x1002eb660: tbz      x16, #0x3e, #0x1002eb668
0x1002eb664: brk      #0xc471
0x1002eb668: b        #0x10034f03c
0x1002eb66c: pacibsp  
0x1002eb670: stp      x29, x30, [sp, #-0x10]!
0x1002eb674: mov      x29, sp
0x1002eb678: bl       #0x10034ab68  ; +[DeviceType sharedInstance].cold.1+0x0  ; +[DeviceType sharedInstance]+0x34
0x1002eb67c: ldp      x29, x30, [sp], #0x10
0x1002eb680: autibsp  
0x1002eb684: b        #0x1002eb654
0x1002eb688: pacibsp  
0x1002eb68c: stp      x29, x30, [sp, #-0x10]!
0x1002eb690: mov      x29, sp
0x1002eb694: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002eb698: ldr      x0, [x8, #0x38]  ; -> _OBJC_CLASS_$_DeviceType+0x0
0x1002eb69c: bl       #0x10034ef1c  ; __merge_dict_cb.cold.1+0xd5c  ; ___28+[DeviceType sharedInstance]_block_invoke+0x14
0x1002eb6a0: adrp     x9, #0x100400000  ; page 0x100400000
0x1002eb6a4: ldr      x8, [x9, #0xc08]  ; -> __mh_execute_header+0x0
0x1002eb6a8: str      x0, [x9, #0xc08]
0x1002eb6ac: mov      x0, x8
0x1002eb6b0: ldp      x29, x30, [sp], #0x10
0x1002eb6b4: autibsp  
0x1002eb6b8: eor      x16, x30, x30, lsl #1
0x1002eb6bc: tbz      x16, #0x3e, #0x1002eb6c4
0x1002eb6c0: brk      #0xc471
0x1002eb6c4: b        #0x10034f00c