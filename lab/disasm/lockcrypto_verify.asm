0x1002e8e7c: pacibsp  
0x1002e8e80: sub      sp, sp, #0x60
0x1002e8e84: stp      x26, x25, [sp, #0x10]
0x1002e8e88: stp      x24, x23, [sp, #0x20]
0x1002e8e8c: stp      x22, x21, [sp, #0x30]
0x1002e8e90: stp      x20, x19, [sp, #0x40]
0x1002e8e94: stp      x29, x30, [sp, #0x50]
0x1002e8e98: add      x29, sp, #0x50
0x1002e8e9c: mov      x21, x3
0x1002e8ea0: mov      x20, x2
0x1002e8ea4: mov      x24, x0
0x1002e8ea8: mov      x0, x1
0x1002e8eac: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_verify+0x30
0x1002e8eb0: mov      x19, x0
0x1002e8eb4: mov      x0, x20
0x1002e8eb8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_verify+0x3c
0x1002e8ebc: mov      x20, x0
0x1002e8ec0: str      xzr, [sp, #8]
0x1002e8ec4: cbz      x24, #0x1002e8f40
0x1002e8ec8: cbz      x19, #0x1002e8f40
0x1002e8ecc: cbz      x20, #0x1002e8f40
0x1002e8ed0: str      xzr, [sp]
0x1002e8ed4: mov      x1, sp
0x1002e8ed8: mov      x0, x20
0x1002e8edc: bl       #0x1002e8d58  ; _lockcrypto_digest_data+0x0  ; _lockcrypto_verify+0x60
0x1002e8ee0: mov      x29, x29
0x1002e8ee4: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_verify+0x68
0x1002e8ee8: mov      x23, x0
0x1002e8eec: ldr      x0, [sp]
0x1002e8ef0: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _lockcrypto_verify+0x74
0x1002e8ef4: mov      x22, x0
0x1002e8ef8: cbz      x23, #0x1002e8f94
0x1002e8efc: adrp     x8, #0x1003fb000  ; page 0x1003fb000
0x1002e8f00: ldr      x8, [x8, #0x388]  ; -> __mh_execute_header+0x1d8
0x1002e8f04: ldr      x1, [x8]  ; -> __mh_execute_header+0x0
0x1002e8f08: add      x4, sp, #8
0x1002e8f0c: mov      x0, x24
0x1002e8f10: mov      x2, x23
0x1002e8f14: mov      x3, x19
0x1002e8f18: bl       #0x10034e64c  ; __merge_dict_cb.cold.1+0x48c  ; _lockcrypto_verify+0x9c
0x1002e8f1c: mov      x24, x0
0x1002e8f20: ldr      x25, [sp, #8]
0x1002e8f24: cbz      x25, #0x1002e8f34
0x1002e8f28: mov      x0, x22
0x1002e8f2c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_verify+0xb0
0x1002e8f30: mov      x22, x25
0x1002e8f34: cbz      w24, #0x1002e8fb8
0x1002e8f38: mov      w24, #1
0x1002e8f3c: b        #0x1002e9004
0x1002e8f40: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e8f44: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e8f48: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e8f4c: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e8f50: add      x0, x0, #0x964  ; c@"lockcrypto_verify"
0x1002e8f54: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x1002e8f58: add      x5, x5, #0xea8  ; cf@"Invalid input(s)."
0x1002e8f5c: mov      w1, #0x3b8
0x1002e8f60: mov      x3, #-2
0x1002e8f64: mov      x4, #0
0x1002e8f68: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_verify+0xec
0x1002e8f6c: mov      x29, x29
0x1002e8f70: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_verify+0xf4
0x1002e8f74: mov      x22, x0
0x1002e8f78: mov      x23, #0
0x1002e8f7c: cbz      x21, #0x1002e9000
0x1002e8f80: mov      x0, x22
0x1002e8f84: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_verify+0x108
0x1002e8f88: mov      w24, #0
0x1002e8f8c: str      x22, [x21]
0x1002e8f90: b        #0x1002e9004
0x1002e8f94: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e8f98: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e8f9c: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e8fa0: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e8fa4: add      x0, x0, #0x964  ; c@"lockcrypto_verify"
0x1002e8fa8: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e8fac: add      x5, x5, #0x588  ; cf@"Invalid digest length."
0x1002e8fb0: mov      w1, #0x3c0
0x1002e8fb4: b        #0x1002e8fd8
0x1002e8fb8: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e8fbc: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e8fc0: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e8fc4: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e8fc8: add      x0, x0, #0x964  ; c@"lockcrypto_verify"
0x1002e8fcc: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e8fd0: add      x5, x5, #0x5a8  ; cf@"Failed to verify signature."
0x1002e8fd4: mov      w1, #0x3cc
0x1002e8fd8: mov      x3, #-1
0x1002e8fdc: mov      x4, x22
0x1002e8fe0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_verify+0x164
0x1002e8fe4: mov      x29, x29
0x1002e8fe8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_verify+0x16c
0x1002e8fec: mov      x24, x0
0x1002e8ff0: mov      x0, x22
0x1002e8ff4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_verify+0x178
0x1002e8ff8: mov      x22, x24
0x1002e8ffc: cbnz     x21, #0x1002e8f80
0x1002e9000: mov      w24, #0
0x1002e9004: mov      x0, x23
0x1002e9008: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_verify+0x18c
0x1002e900c: mov      x0, x22
0x1002e9010: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_verify+0x194
0x1002e9014: mov      x0, x20
0x1002e9018: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_verify+0x19c
0x1002e901c: mov      x0, x19
0x1002e9020: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_verify+0x1a4
0x1002e9024: mov      x0, x24
0x1002e9028: ldp      x29, x30, [sp, #0x50]
0x1002e902c: ldp      x20, x19, [sp, #0x40]
0x1002e9030: ldp      x22, x21, [sp, #0x30]
0x1002e9034: ldp      x24, x23, [sp, #0x20]
0x1002e9038: ldp      x26, x25, [sp, #0x10]
0x1002e903c: add      sp, sp, #0x60
0x1002e9040: retab    
0x1002e9044: pacibsp  
0x1002e9048: sub      sp, sp, #0x40
0x1002e904c: stp      x22, x21, [sp, #0x10]
0x1002e9050: stp      x20, x19, [sp, #0x20]
0x1002e9054: stp      x29, x30, [sp, #0x30]
0x1002e9058: add      x29, sp, #0x30
0x1002e905c: mov      x20, x1
0x1002e9060: str      xzr, [sp, #8]
0x1002e9064: bl       #0x10034e48c  ; __merge_dict_cb.cold.1+0x2cc  ; _lockcrypto_extract_public_key_size+0x20
0x1002e9068: mov      x19, x0
0x1002e906c: cbz      x0, #0x1002e90a0
0x1002e9070: add      x1, sp, #8
0x1002e9074: mov      x0, x19
0x1002e9078: bl       #0x10034e58c  ; __merge_dict_cb.cold.1+0x3cc  ; _lockcrypto_extract_public_key_size+0x34
0x1002e907c: cbz      x0, #0x1002e90cc
0x1002e9080: mov      x22, x0
0x1002e9084: bl       #0x1003511c0  ; objc_msgSend$length  ; _lockcrypto_extract_public_key_size+0x40
0x1002e9088: mov      x21, x0
0x1002e908c: mov      x0, x22
0x1002e9090: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_extract_public_key_size+0x4c
0x1002e9094: mov      x22, #0
0x1002e9098: cbnz     x20, #0x1002e910c
0x1002e909c: b        #0x1002e911c
0x1002e90a0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e90a4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e90a8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e90ac: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e90b0: add      x0, x0, #0x9a9  ; c@"lockcrypto_extract_public_key_size"
0x1002e90b4: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e90b8: add      x5, x5, #0x5c8  ; cf@"Failed to copy public key."
0x1002e90bc: mov      w1, #0x3e8
0x1002e90c0: mov      x3, #-1
0x1002e90c4: mov      x4, #0
0x1002e90c8: b        #0x1002e90f4
0x1002e90cc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1002e90d0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1002e90d4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1002e90d8: ldr      x4, [sp, #8]
0x1002e90dc: adrp     x0, #0x1003b6000  ; page 0x1003b6000
0x1002e90e0: add      x0, x0, #0x9a9  ; c@"lockcrypto_extract_public_key_size"
0x1002e90e4: adrp     x5, #0x1003ee000  ; page 0x1003ee000
0x1002e90e8: add      x5, x5, #0x5e8  ; cf@"Failed to copy public key data."
0x1002e90ec: mov      w1, #0x3ee
0x1002e90f0: mov      x3, #-1
0x1002e90f4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _lockcrypto_extract_public_key_size+0xb0
0x1002e90f8: mov      x29, x29
0x1002e90fc: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _lockcrypto_extract_public_key_size+0xb8
0x1002e9100: mov      x22, x0
0x1002e9104: mov      w21, #0
0x1002e9108: cbz      x20, #0x1002e911c
0x1002e910c: cbnz     w21, #0x1002e911c
0x1002e9110: mov      x0, x22
0x1002e9114: bl       #0x10034f02c  ; __merge_dict_cb.cold.1+0xe6c  ; _lockcrypto_extract_public_key_size+0xd0
0x1002e9118: str      x22, [x20]
0x1002e911c: ldr      x0, [sp, #8]
0x1002e9120: cbz      x0, #0x1002e9128
0x1002e9124: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _lockcrypto_extract_public_key_size+0xe0
0x1002e9128: str      xzr, [sp, #8]
0x1002e912c: cbz      x19, #0x1002e9138
0x1002e9130: mov      x0, x19
0x1002e9134: bl       #0x10034e29c  ; __merge_dict_cb.cold.1+0xdc  ; _lockcrypto_extract_public_key_size+0xf0
0x1002e9138: mov      x0, x22
0x1002e913c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _lockcrypto_extract_public_key_size+0xf8
0x1002e9140: mov      x0, x21
0x1002e9144: ldp      x29, x30, [sp, #0x30]
0x1002e9148: ldp      x20, x19, [sp, #0x20]
0x1002e914c: ldp      x22, x21, [sp, #0x10]
0x1002e9150: add      sp, sp, #0x40
0x1002e9154: retab    