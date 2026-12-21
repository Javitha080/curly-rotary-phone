0x100324ebc: str      x25, [sp, #0x40]
0x100324ec0: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324ec4: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324ec8: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324ecc: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324ed0: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324ed4: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100324ed8: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x100324edc: mov      w1, #0x103
0x100324ee0: mov      x3, #-1
0x100324ee4: mov      x4, x20
0x100324ee8: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xed4
0x100324eec: mov      x29, x29
0x100324ef0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xedc
0x100324ef4: mov      x27, x0
0x100324ef8: mov      x0, x20
0x100324efc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xee8
0x100324f00: mov      x0, #0
0x100324f04: mov      x20, #0
0x100324f08: b        #0x100324d7c
0x100324f0c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324f10: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324f14: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324f18: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324f1c: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324f20: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324f24: add      x5, x5, #0x488  ; cf@"Failed to load device CA certificate."
0x100324f28: mov      w1, #0x10d
0x100324f2c: mov      x3, #-1
0x100324f30: mov      x4, x19
0x100324f34: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xf20
0x100324f38: mov      x29, x29
0x100324f3c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xf28
0x100324f40: mov      x27, x0
0x100324f44: mov      x0, x19
0x100324f48: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xf34
0x100324f4c: str      xzr, [sp, #0x40]
0x100324f50: mov      x0, #0
0x100324f54: mov      x20, #0
0x100324f58: b        #0x100324d80
0x100324f5c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324f60: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324f64: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324f68: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324f6c: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324f70: adrp     x5, #0x1003ec000  ; page 0x1003ec000
0x100324f74: add      x5, x5, #0x8e8  ; cf@"Failed to create certificate from pem data."
0x100324f78: mov      w1, #0x113
0x100324f7c: mov      x3, #-1
0x100324f80: mov      x4, x23
0x100324f84: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xf70
0x100324f88: mov      x29, x29
0x100324f8c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xf78
0x100324f90: mov      x27, x0
0x100324f94: mov      x0, x23
0x100324f98: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xf84
0x100324f9c: mov      x0, #0
0x100324fa0: mov      x23, #0
0x100324fa4: stp      xzr, xzr, [sp, #0x30]
0x100324fa8: str      xzr, [sp, #0x28]
0x100324fac: mov      x19, #0
0x100324fb0: mov      w25, #6
0x100324fb4: str      x24, [sp, #0x40]
0x100324fb8: b        #0x100324d90
0x100324fbc: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100324fc0: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100324fc4: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100324fc8: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x100324fcc: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100324fd0: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100324fd4: add      x5, x5, #0x4a8  ; cf@"Failed to verify device certificate."
0x100324fd8: mov      w1, #0x11c
0x100324fdc: mov      x3, #-1
0x100324fe0: mov      x4, x19
0x100324fe4: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0xfd0
0x100324fe8: mov      x29, x29
0x100324fec: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0xfd8
0x100324ff0: mov      x27, x0
0x100324ff4: mov      x0, x19
0x100324ff8: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0xfe4
0x100324ffc: mov      x0, #0
0x100325000: mov      x23, #0
0x100325004: stp      xzr, xzr, [sp, #0x30]
0x100325008: b        #0x100325054
0x10032500c: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x100325010: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x100325014: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x100325018: adrp     x0, #0x1003bc000  ; page 0x1003bc000
0x10032501c: add      x0, x0, #0xd11  ; c@"verify_activation_record_certificates"
0x100325020: adrp     x5, #0x1003f3000  ; page 0x1003f3000
0x100325024: add      x5, x5, #0x4c8  ; cf@"Failed to extract public key from production cert chain."
0x100325028: mov      w1, #0x126
0x10032502c: mov      x3, #-1
0x100325030: mov      x4, x24
0x100325034: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _verify_activation_record_certificates+0x1020
0x100325038: mov      x29, x29
0x10032503c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _verify_activation_record_certificates+0x1028
0x100325040: mov      x27, x0
0x100325044: mov      x0, x24
0x100325048: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _verify_activation_record_certificates+0x1034
0x10032504c: mov      x0, #0
0x100325050: str      xzr, [sp, #0x38]
0x100325054: str      xzr, [sp, #0x28]
0x100325058: mov      x19, #0
0x10032505c: mov      w25, #7
0x100325060: b        #0x100324d90
0x100325064: bl       #0x10034e80c  ; __merge_dict_cb.cold.1+0x64c  ; _verify_activation_record_certificates+0x1050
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