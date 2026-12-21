0x1003243c0: orr      w8, w20, w19
0x1003243c4: tbz      w8, #0, #0x1003244b0
0x1003243c8: cmp      w19, #0
0x1003243cc: mov      w8, #0xd
0x1003243d0: mov      w9, #0xa
0x1003243d4: csel     w0, w9, w8, ne
0x1003243d8: stur     x23, [x29, #-0x98]
0x1003243dc: sub      x2, x29, #0x98
0x1003243e0: mov      x1, x20
0x1003243e4: bl       #0x10031125c  ; _copyRootCertificate+0x0  ; _verify_activation_record_certificates+0x3d0
0x1003243e8: mov      x29, x29
0x1003243ec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x3d8
0x1003243f0: mov      x24, x0
0x1003243f4: ldur     x0, [x29, #-0x98]
0x1003243f8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x3e4
0x1003243fc: mov      x22, x0
0x100324400: mov      x0, x23
0x100324404: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x3f0
0x100324408: cbz      x24, #0x1003247e4
0x10032440c: stur     x22, [x29, #-0xa0]
0x100324410: sub      x1, x29, #0xa0
0x100324414: mov      x0, x24
0x100324418: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _verify_activation_record_certificates+0x404
0x10032441c: mov      x23, x0
0x100324420: ldur     x0, [x29, #-0xa0]
0x100324424: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x410
0x100324428: mov      x20, x0
0x10032442c: mov      x0, x22
0x100324430: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x41c
0x100324434: str      x24, [sp, #0x40]
0x100324438: cbz      x23, #0x100324888
0x10032443c: str      x23, [sp, #0x18]
0x100324440: stur     x23, [x29, #-0x68]
0x100324444: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x100324448: ldr      x0, [x8, #0x118]  ; -> __mh_execute_header+0x18a
0x10032444c: sub      x2, x29, #0x68
0x100324450: mov      w3, #1
0x100324454: bl       #0x10034f9c0  ; objc_msgSend$arrayWithObjects:count:  ; _verify_activation_record_certificates+0x440
0x100324458: mov      x29, x29
0x10032445c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x448
0x100324460: stur     x20, [x29, #-0xa8]
0x100324464: sub      x1, x29, #0xa8
0x100324468: str      x0, [sp, #0x38]
0x10032446c: bl       #0x1002e9158  ; _lockcrypto_extract_public+0x0  ; _verify_activation_record_certificates+0x458
0x100324470: mov      x23, x0
0x100324474: ldur     x0, [x29, #-0xa8]
0x100324478: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x464
0x10032447c: mov      x22, x0
0x100324480: mov      x0, x20
0x100324484: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x470
0x100324488: cbz      x23, #0x100324a90
0x10032448c: str      x22, [sp, #0x10]
0x100324490: mov      x20, #0
0x100324494: mov      x22, #0
0x100324498: mov      x28, #0
0x10032449c: str      xzr, [sp, #0x60]
0x1003244a0: str      xzr, [sp, #0x30]
0x1003244a4: stp      xzr, xzr, [sp, #0x48]
0x1003244a8: orr      w26, w19, w26
0x1003244ac: b        #0x100324974
0x1003244b0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003244b4: add      x8, x8, #0xa58  ; _kMAAccountTokenCertificate+0x0
0x1003244b8: ldr      x2, [x8]  ; -> cf@"AccountTokenCertificate"
0x1003244bc: mov      x0, x28
0x1003244c0: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x4ac
0x1003244c4: mov      x29, x29
0x1003244c8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x4b4
0x1003244cc: mov      x19, x0
0x1003244d0: bl       #0x10033a1f0  ; _isNSData+0x0  ; _verify_activation_record_certificates+0x4bc
0x1003244d4: mov      x29, x29
0x1003244d8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x4c4
0x1003244dc: mov      x20, x0
0x1003244e0: mov      x0, x19
0x1003244e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x4d0
0x1003244e8: cbz      x20, #0x100324834
0x1003244ec: stur     x23, [x29, #-0xb0]
0x1003244f0: sub      x1, x29, #0xb0
0x1003244f4: mov      x0, x20
0x1003244f8: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _verify_activation_record_certificates+0x4e4
0x1003244fc: mov      x24, x0
0x100324500: ldur     x0, [x29, #-0xb0]
0x100324504: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x4f0
0x100324508: mov      x25, x0
0x10032450c: mov      x0, x23
0x100324510: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x4fc
0x100324514: str      x20, [sp, #0x50]
0x100324518: cbz      x24, #0x1003248e8
0x10032451c: str      x24, [sp, #0x60]
0x100324520: cbz      w22, #0x100324948
0x100324524: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324528: add      x8, x8, #0xa20  ; _kMADeviceCertificate+0x0
0x10032452c: ldr      x2, [x8]  ; -> cf@"DeviceCertificate"
0x100324530: mov      x0, x28
0x100324534: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x520
0x100324538: mov      x29, x29
0x10032453c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x528
0x100324540: mov      x19, x0
0x100324544: bl       #0x10033a1f0  ; _isNSData+0x0  ; _verify_activation_record_certificates+0x530
0x100324548: mov      x29, x29
0x10032454c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x538
0x100324550: mov      x22, x0
0x100324554: mov      x0, x19
0x100324558: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x544
0x10032455c: cbz      x22, #0x100324b94
0x100324560: str      x25, [sp, #0xb8]
0x100324564: add      x1, sp, #0xb8
0x100324568: mov      x0, x22
0x10032456c: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _verify_activation_record_certificates+0x558
0x100324570: mov      x28, x0
0x100324574: ldr      x0, [sp, #0xb8]
0x100324578: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x564
0x10032457c: mov      x19, x0
0x100324580: mov      x0, x25
0x100324584: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x570
0x100324588: str      x22, [sp, #0x48]
0x10032458c: cbz      x28, #0x100324cec
0x100324590: str      x19, [sp, #0xb0]
0x100324594: add      x2, sp, #0xb0
0x100324598: mov      w0, #0xe
0x10032459c: mov      w1, #0
0x1003245a0: bl       #0x10031125c  ; _copyRootCertificate+0x0  ; _verify_activation_record_certificates+0x58c
0x1003245a4: mov      x29, x29
0x1003245a8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x594
0x1003245ac: mov      x25, x0
0x1003245b0: ldr      x0, [sp, #0xb0]
0x1003245b4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x5a0
0x1003245b8: mov      x23, x0
0x1003245bc: mov      x0, x19
0x1003245c0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x5ac
0x1003245c4: cbz      x25, #0x100324d2c
0x1003245c8: str      x23, [sp, #0xa8]
0x1003245cc: add      x1, sp, #0xa8
0x1003245d0: mov      x0, x25
0x1003245d4: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _verify_activation_record_certificates+0x5c0
0x1003245d8: mov      x22, x0
0x1003245dc: ldr      x0, [sp, #0xa8]
0x1003245e0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x5cc
0x1003245e4: mov      x20, x0
0x1003245e8: mov      x0, x23
0x1003245ec: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x5d8
0x1003245f0: cbz      x22, #0x100324ebc
0x1003245f4: str      x20, [sp, #0xa0]
0x1003245f8: add      x2, sp, #0xa0
0x1003245fc: mov      w0, #0xc
0x100324600: mov      w1, #0
0x100324604: bl       #0x10031125c  ; _copyRootCertificate+0x0  ; _verify_activation_record_certificates+0x5f0
0x100324608: mov      x29, x29
0x10032460c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x5f8
0x100324610: mov      x23, x0
0x100324614: ldr      x0, [sp, #0xa0]
0x100324618: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x604
0x10032461c: mov      x19, x0
0x100324620: mov      x0, x20
0x100324624: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x610
0x100324628: mov      x0, x25
0x10032462c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x618
0x100324630: cbz      x23, #0x100324f0c
0x100324634: str      x19, [sp, #0x98]
0x100324638: add      x1, sp, #0x98
0x10032463c: mov      x0, x23
0x100324640: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _verify_activation_record_certificates+0x62c
0x100324644: mov      x20, x0
0x100324648: ldr      x0, [sp, #0x98]
0x10032464c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x638
0x100324650: mov      x24, x23
0x100324654: mov      x23, x0
0x100324658: mov      x0, x19
0x10032465c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x648
0x100324660: cbz      x20, #0x100324f5c
0x100324664: str      x24, [sp, #0x40]
0x100324668: str      x23, [sp, #0x90]
0x10032466c: add      x3, sp, #0x90
0x100324670: mov      x0, x28
0x100324674: mov      x1, x20
0x100324678: mov      x2, x22
0x10032467c: bl       #0x1002e9d28  ; _lockcrypto_verify_device_cert+0x0  ; _verify_activation_record_certificates+0x668
0x100324680: mov      x24, x0
0x100324684: ldr      x0, [sp, #0x90]
0x100324688: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x674
0x10032468c: mov      x19, x0
0x100324690: mov      x0, x23
0x100324694: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x680
0x100324698: tbz      w24, #0, #0x100324fbc
0x10032469c: ldr      x8, [sp, #0x60]
0x1003246a0: stp      x8, x22, [x29, #-0x78]
0x1003246a4: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1003246a8: ldr      x0, [x8, #0x118]  ; -> __mh_execute_header+0x18a
0x1003246ac: sub      x2, x29, #0x78
0x1003246b0: mov      w3, #2
0x1003246b4: bl       #0x10034f9c0  ; objc_msgSend$arrayWithObjects:count:  ; _verify_activation_record_certificates+0x6a0
0x1003246b8: mov      x29, x29
0x1003246bc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x6a8
0x1003246c0: str      x19, [sp, #0x88]
0x1003246c4: add      x1, sp, #0x88
0x1003246c8: str      x0, [sp, #0x30]
0x1003246cc: bl       #0x1002e92e4  ; _lockcrypto_extract_public_with_intermediate+0x0  ; _verify_activation_record_certificates+0x6b8
0x1003246d0: mov      x23, x0
0x1003246d4: ldr      x0, [sp, #0x88]
0x1003246d8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x6c4
0x1003246dc: mov      x24, x0
0x1003246e0: mov      x0, x19
0x1003246e4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x6d0
0x1003246e8: cbz      x23, #0x10032500c
0x1003246ec: stp      x24, xzr, [sp, #0x10]
0x1003246f0: str      xzr, [sp, #0x38]
0x1003246f4: b        #0x100324974
0x1003246f8: stur     xzr, [x29, #-0x80]
0x1003246fc: sub      x1, x29, #0x80