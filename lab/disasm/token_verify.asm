0x100324900: add      x5, x5, #0x8e8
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
0x100324950: mov      x23, x0
0x100324954: cbz      x0, #0x100324be8
0x100324958: stp      x25, xzr, [sp, #0x10]
0x10032495c: stp      xzr, xzr, [sp, #0x38]
0x100324960: mov      x20, #0
0x100324964: mov      x22, #0
0x100324968: mov      x28, #0
0x10032496c: str      xzr, [sp, #0x30]
0x100324970: str      xzr, [sp, #0x48]
0x100324974: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324978: add      x8, x8, #0xa70  ; _kMAAccounToken+0x0
0x10032497c: ldr      x2, [x8]  ; -> cf@"AccountToken"
0x100324980: ldr      x25, [sp, #0x70]
0x100324984: mov      x0, x25
0x100324988: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x974
0x10032498c: mov      x29, x29
0x100324990: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x97c
0x100324994: mov      x19, x0
0x100324998: bl       #0x10033a1f0  ; _isNSData+0x0  ; _verify_activation_record_certificates+0x984
0x10032499c: mov      x29, x29
0x1003249a0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x98c
0x1003249a4: mov      x24, x0
0x1003249a8: mov      x0, x19
0x1003249ac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x998
0x1003249b0: cbz      x24, #0x100324af4
0x1003249b4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003249b8: add      x8, x8, #0xa50  ; _kMAAccountTokenSignature+0x0
0x1003249bc: ldr      x2, [x8]  ; -> cf@"AccountTokenSignature"
0x1003249c0: mov      x0, x25
0x1003249c4: bl       #0x1003515a0  ; objc_msgSend$objectForKeyedSubscript:  ; _verify_activation_record_certificates+0x9b0
0x1003249c8: mov      x29, x29
0x1003249cc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x9b8
0x1003249d0: mov      x27, x0
0x1003249d4: bl       #0x10033a1f0  ; _isNSData+0x0  ; _verify_activation_record_certificates+0x9c0
0x1003249d8: mov      x29, x29
0x1003249dc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x9c8
0x1003249e0: mov      x19, x0
0x1003249e4: mov      x0, x27
0x1003249e8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x9d4
0x1003249ec: str      x24, [sp, #0x28]
0x1003249f0: cbz      x19, #0x100324b4c
0x1003249f4: str      w26, [sp, #0xc]
0x1003249f8: ldr      x26, [sp, #0x10]
0x1003249fc: str      x26, [sp, #0x80]
0x100324a00: add      x3, sp, #0x80
0x100324a04: mov      x0, x23
0x100324a08: mov      x1, x19
0x100324a0c: mov      x2, x24
0x100324a10: bl       #0x1002e8e7c  ; _lockcrypto_verify+0x0  ; _verify_activation_record_certificates+0x9fc
0x100324a14: mov      x25, x0
0x100324a18: ldr      x0, [sp, #0x80]
0x100324a1c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _verify_activation_record_certificates+0xa08
0x100324a20: mov      x27, x0
0x100324a24: mov      x0, x26
0x100324a28: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xa14
0x100324a2c: tbz      w25, #0, #0x100324c48
0x100324a30: mov      x24, x28
0x100324a34: ldr      w8, [sp, #0xc]
0x100324a38: tst      w8, #1
0x100324a3c: mov      w8, #1
0x100324a40: cinc     x25, x8, ne
0x100324a44: ldr      x0, [sp, #0x18]
0x100324a48: b        #0x100324dc0
0x100324a4c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324a50: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324a54: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324a58: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324a5c: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324a60: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100324a64: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x100324a68: mov      w1, #0x9d
0x100324a6c: mov      x3, #-1
0x100324a70: mov      x4, x24
0x100324a74: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xa60
0x100324a78: mov      x29, x29
0x100324a7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xa68
0x100324a80: mov      x27, x0
0x100324a84: mov      x0, x24
0x100324a88: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xa74
0x100324a8c: b        #0x100324378
0x100324a90: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324a94: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324a98: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324a9c: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324aa0: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324aa4: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324aa8: add      x5, x5, #0x408  ; cf@"Failed to extract the public key from the factory cert chain."
0x100324aac: mov      w1, #0xd5
0x100324ab0: mov      x3, #-1
0x100324ab4: mov      x4, x22
0x100324ab8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xaa4
0x100324abc: mov      x29, x29
0x100324ac0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xaac
0x100324ac4: mov      x27, x0
0x100324ac8: mov      x0, x22
0x100324acc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xab8
0x100324ad0: mov      x20, #0
0x100324ad4: mov      x22, #0
0x100324ad8: mov      x28, #0
0x100324adc: str      xzr, [sp, #0x60]
0x100324ae0: stp      xzr, xzr, [sp, #0x28]
0x100324ae4: stp      xzr, xzr, [sp, #0x48]
0x100324ae8: mov      x19, #0
0x100324aec: mov      w25, #6
0x100324af0: b        #0x100324c90
0x100324af4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324af8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324afc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324b00: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324b04: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324b08: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324b0c: add      x5, x5, #0x4e8  ; cf@"Failed to retrieve account token from activation record."
0x100324b10: mov      w1, #0x138
0x100324b14: mov      x3, #-2
0x100324b18: mov      x4, #0
0x100324b1c: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xb08
0x100324b20: mov      x29, x29
0x100324b24: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xb10
0x100324b28: mov      x27, x0
0x100324b2c: ldr      x0, [sp, #0x10]
0x100324b30: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xb1c
0x100324b34: str      xzr, [sp, #0x28]
0x100324b38: mov      x19, #0
0x100324b3c: b        #0x100324b8c
0x100324b40: cmp      x25, #2
0x100324b44: cset     w26, eq
0x100324b48: b        #0x1003243c0
0x100324b4c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324b50: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324b54: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324b58: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324b5c: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324b60: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324b64: add      x5, x5, #0x508  ; cf@"Failed to retrieve account token signature from activation record."
0x100324b68: mov      w1, #0x13e
0x100324b6c: mov      x3, #-2
0x100324b70: mov      x4, #0
0x100324b74: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xb60
0x100324b78: mov      x29, x29
0x100324b7c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xb68
0x100324b80: mov      x27, x0
0x100324b84: ldr      x0, [sp, #0x10]
0x100324b88: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xb74
0x100324b8c: mov      w25, #5
0x100324b90: b        #0x100324c90
0x100324b94: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324b98: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324b9c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324ba0: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324ba4: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324ba8: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324bac: add      x5, x5, #0x448  ; cf@"Failed to retrieve device certificate from activation record."
0x100324bb0: mov      w1, #0xed
0x100324bb4: mov      x3, #-1
0x100324bb8: mov      x4, #0
0x100324bbc: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xba8
0x100324bc0: mov      x29, x29
0x100324bc4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xbb0
0x100324bc8: mov      x27, x0
0x100324bcc: mov      x0, x25
0x100324bd0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xbbc
0x100324bd4: str      xzr, [sp, #0x40]
0x100324bd8: mov      x0, #0
0x100324bdc: mov      x20, #0
0x100324be0: mov      x23, #0
0x100324be4: b        #0x100324c38
0x100324be8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324bec: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324bf0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324bf4: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324bf8: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324bfc: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100324c00: add      x5, x5, #0x668  ; cf@"Failed to retrieve certificate public key."
0x100324c04: mov      w1, #0x12c
0x100324c08: mov      x3, #-1
0x100324c0c: mov      x4, #0
0x100324c10: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xbfc
0x100324c14: mov      x29, x29
0x100324c18: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xc04
0x100324c1c: mov      x27, x0
0x100324c20: mov      x0, x25
0x100324c24: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xc10
0x100324c28: str      xzr, [sp, #0x40]
0x100324c2c: mov      x0, #0
0x100324c30: mov      x20, #0
0x100324c34: mov      x22, #0
0x100324c38: mov      x28, #0
0x100324c3c: stp      xzr, xzr, [sp, #0x30]
0x100324c40: str      xzr, [sp, #0x48]
0x100324c44: b        #0x100324d84
0x100324c48: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324c4c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324c50: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324c54: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324c58: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324c5c: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324c60: add      x5, x5, #0x528  ; cf@"Failed to verify account token signature."
0x100324c64: mov      w1, #0x143
0x100324c68: mov      x3, #-1
0x100324c6c: mov      x4, x27
0x100324c70: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xc5c
0x100324c74: mov      x29, x29
0x100324c78: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xc64
0x100324c7c: mov      x24, x0
0x100324c80: mov      x0, x27
0x100324c84: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xc70
0x100324c88: mov      w25, #5
0x100324c8c: mov      x27, x24
0x100324c90: ldr      x0, [sp, #0x18]
0x100324c94: b        #0x100324d90
0x100324c98: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324c9c: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324ca0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324ca4: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324ca8: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324cac: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100324cb0: add      x5, x5, #0xb08  ; cf@"UCRT public key does not match UIK public key."
0x100324cb4: mov      w1, #0xa3
0x100324cb8: mov      x3, #-1
0x100324cbc: mov      x4, x23
0x100324cc0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xcac
0x100324cc4: mov      x29, x29
0x100324cc8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xcb4
0x100324ccc: mov      x27, x0
0x100324cd0: mov      x0, x23
0x100324cd4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xcc0
0x100324cd8: str      xzr, [sp, #0x40]
0x100324cdc: mov      x0, #0
0x100324ce0: mov      x20, #0
0x100324ce4: mov      x22, #0
0x100324ce8: b        #0x10032438c
0x100324cec: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324cf0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324cf4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324cf8: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324cfc: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324d00: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100324d04: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x100324d08: mov      w1, #0xf3
0x100324d0c: mov      x3, #-1
0x100324d10: mov      x4, x19
0x100324d14: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xd00
0x100324d18: mov      x29, x29
0x100324d1c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xd08
0x100324d20: mov      x27, x0
0x100324d24: mov      x0, x19
0x100324d28: b        #0x100324d68
0x100324d2c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324d30: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324d34: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324d38: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324d3c: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324d40: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324d44: add      x5, x5, #0x468  ; cf@"Failed to load iPhone CA certificate."
0x100324d48: mov      w1, #0xfd
0x100324d4c: mov      x3, #-1
0x100324d50: mov      x4, x23
0x100324d54: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xd40
0x100324d58: mov      x29, x29
0x100324d5c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xd48
0x100324d60: mov      x27, x0
0x100324d64: mov      x0, x23
0x100324d68: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xd54
0x100324d6c: str      xzr, [sp, #0x40]
0x100324d70: mov      x0, #0
0x100324d74: mov      x20, #0
0x100324d78: mov      x22, #0
0x100324d7c: mov      x23, #0