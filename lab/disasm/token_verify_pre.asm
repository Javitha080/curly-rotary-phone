0x100324700: ldr      x0, [sp, #0x78]
0x100324704: bl       #0x1002eb318  ; _lockcrypto_cert_from_pem_data+0x0  ; _verify_activation_record_certificates+0x6f0
0x100324708: mov      x25, x0
0x10032470c: ldur     x0, [x29, #-0x80]
0x100324710: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x6fc
0x100324714: mov      x24, x0
0x100324718: str      x25, [sp, #0x68]
0x10032471c: cbz      x25, #0x100324a4c
0x100324720: cbz      w22, #0x100324764
0x100324724: cmp      w23, #0
0x100324728: mov      w8, #2
0x10032472c: cinc     w0, w8, eq
0x100324730: stur     x24, [x29, #-0x88]
0x100324734: sub      x3, x29, #0x88
0x100324738: mov      w1, #2
0x10032473c: ldr      x2, [sp, #0x68]
0x100324740: bl       #0x1002d7fe8  ; _certificatePublicKeyMatchesSystemPublicKey+0x0  ; _verify_activation_record_certificates+0x72c
0x100324744: mov      x25, x0
0x100324748: ldur     x0, [x29, #-0x88]
0x10032474c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x738
0x100324750: mov      x23, x0
0x100324754: mov      x0, x24
0x100324758: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x744
0x10032475c: tbz      w25, #0, #0x100324c98
0x100324760: mov      x24, x23
0x100324764: stur     x24, [x29, #-0x90]
0x100324768: sub      x2, x29, #0x90
0x10032476c: ldr      x0, [sp, #0x78]
0x100324770: mov      x1, x21
0x100324774: bl       #0x1002da638  ; _verify_ucrt+0x0  ; _verify_activation_record_certificates+0x760
0x100324778: mov      x25, x0
0x10032477c: ldur     x0, [x29, #-0x90]
0x100324780: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0x76c
0x100324784: mov      x23, x0
0x100324788: mov      x0, x24
0x10032478c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x778
0x100324790: sub      x8, x25, #3
0x100324794: cmn      x8, #3
0x100324798: b.hi     #0x100324b40
0x10032479c: adrp     x19, #0x1003bc000  ; page 0x1003bc000
0x1003247a0: add      x19, x19, #0xd11  ; c@"verify_activation_record_certificates"
0x1003247a4: mov      x0, x27
0x1003247a8: mov      w1, #5
0x1003247ac: mov      x2, #-1
0x1003247b0: mov      x3, x19
0x1003247b4: mov      w4, #0xaa
0x1003247b8: mov      x5, #0
0x1003247bc: mov      x6, #0
0x1003247c0: bl       #0x10030dbb0  ; _writeSplunkLog+0x0  ; _verify_activation_record_certificates+0x7ac
0x1003247c4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003247c8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003247cc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003247d0: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1003247d4: add      x5, x5, #0xb28  ; cf@"Failed to verify UCRT."
0x1003247d8: mov      x0, x19
0x1003247dc: mov      w1, #0xab
0x1003247e0: b        #0x100324cb8
0x1003247e4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003247e8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003247ec: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003247f0: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x1003247f4: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x1003247f8: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x1003247fc: add      x5, x5, #0x3e8  ; cf@"Failed to load activation certificate."
0x100324800: mov      w1, #0xc1
0x100324804: mov      x3, #-1
0x100324808: mov      x4, x22
0x10032480c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0x7f8
0x100324810: mov      x29, x29
0x100324814: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x800
0x100324818: mov      x27, x0
0x10032481c: mov      x0, x22
0x100324820: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x80c
0x100324824: str      xzr, [sp, #0x40]
0x100324828: mov      x0, #0
0x10032482c: mov      x20, #0
0x100324830: b        #0x10032487c
0x100324834: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324838: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x10032483c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324840: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324844: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324848: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x10032484c: add      x5, x5, #0x428  ; cf@"Failed to retrieve account token certificate from activation record."
0x100324850: mov      w1, #0xde
0x100324854: mov      x3, #-1
0x100324858: mov      x4, #0
0x10032485c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0x848
0x100324860: mov      x29, x29
0x100324864: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x850
0x100324868: mov      x27, x0
0x10032486c: mov      x0, x23
0x100324870: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x85c
0x100324874: str      xzr, [sp, #0x40]
0x100324878: mov      x0, #0
0x10032487c: mov      x22, #0
0x100324880: mov      x23, #0
0x100324884: b        #0x1003248d4
0x100324888: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x10032488c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324890: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324894: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324898: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x10032489c: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1003248a0: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x1003248a4: mov      w1, #0xc7
0x1003248a8: mov      x3, #-1
0x1003248ac: mov      x4, x20
0x1003248b0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0x89c
0x1003248b4: mov      x29, x29
0x1003248b8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x8a4
0x1003248bc: mov      x27, x0
0x1003248c0: mov      x0, x20
0x1003248c4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x8b0
0x1003248c8: mov      x0, #0
0x1003248cc: mov      x20, #0
0x1003248d0: mov      x22, #0
0x1003248d4: mov      x28, #0
0x1003248d8: str      xzr, [sp, #0x60]
0x1003248dc: stp      xzr, xzr, [sp, #0x30]
0x1003248e0: stp      xzr, xzr, [sp, #0x48]
0x1003248e4: b        #0x100324d84
0x1003248e8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003248ec: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003248f0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003248f4: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x1003248f8: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x1003248fc: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100324900: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x100324904: mov      w1, #0xe4
0x100324908: mov      x3, #-1
0x10032490c: mov      x4, x25
0x100324910: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0x8fc
0x100324914: mov      x29, x29
0x100324918: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x904
0x10032491c: mov      x27, x0
0x100324920: mov      x0, x25
0x100324924: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x910
0x100324928: str      xzr, [sp, #0x40]
0x10032492c: mov      x0, #0
0x100324930: mov      x20, #0
0x100324934: mov      x22, #0
0x100324938: mov      x23, #0
0x10032493c: mov      x28, #0
0x100324940: str      xzr, [sp, #0x60]
0x100324944: b        #0x100324c3c
0x100324948: mov      x0, x24
0x10032494c: bl       #0x10034e48c  ; __merge_dict_cb.cold.1+0x2cc  ; _verify_activation_record_certificates+0x938