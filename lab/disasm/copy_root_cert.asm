0x10031125c: pacibsp  
0x100311260: sub      sp, sp, #0x40
0x100311264: stp      x22, x21, [sp, #0x10]
0x100311268: stp      x20, x19, [sp, #0x20]
0x10031126c: stp      x29, x30, [sp, #0x30]
0x100311270: add      x29, sp, #0x30
0x100311274: mov      x19, x2
0x100311278: sub      w16, w0, #1
0x10031127c: cmp      w16, #0xe
0x100311280: b.hi     #0x1003113c4
0x100311284: cmp      x16, #0xe
0x100311288: csel     x16, x16, xzr, ls
0x10031128c: adrp     x17, #0x100006000  ; page 0x100006000
0x100311290: add      x17, x17, #0x580  ; ___Block_byref_object_dispose_+0x8
0x100311294: ldrsw    x16, [x17, x16, lsl #2]
0x100311298: adr      x17, #0x100311298  ; _copyRootCertificate+0x3c
0x10031129c: add      x16, x17, x16
0x1003112a0: br       x16
0x1003112a4: adrp     x8, #0x100357000  ; page 0x100357000
0x1003112a8: add      x8, x8, #0x140  ; _BAAUCRTRootCAPEM+0x0
0x1003112ac: adrp     x9, #0x100358000  ; page 0x100358000
0x1003112b0: add      x9, x9, #0xec8  ; _QABAAUCRTRootCAPEM+0x0
0x1003112b4: cmp      w1, #0
0x1003112b8: csel     x20, x9, x8, ne
0x1003112bc: adrp     x8, #0x100359000  ; page 0x100359000
0x1003112c0: add      x8, x8, #0x1dc  ; _QABAAUCRTRootCAPEMLen+0x0
0x1003112c4: adrp     x9, #0x100357000  ; page 0x100357000
0x1003112c8: add      x9, x9, #0x458  ; _BAAUCRTRootCAPEMLen+0x0
0x1003112cc: b        #0x100311524
0x1003112d0: adrp     x8, #0x100354000  ; page 0x100354000
0x1003112d4: add      x8, x8, #0xb9c  ; _RepairModeUCRTRootCAPEM+0x0
0x1003112d8: adrp     x9, #0x100356000  ; page 0x100356000
0x1003112dc: add      x9, x9, #0xdf0  ; _QARepairModeUCRTRootCAPEM+0x0
0x1003112e0: cmp      w1, #0
0x1003112e4: csel     x20, x9, x8, ne
0x1003112e8: adrp     x8, #0x100357000  ; page 0x100357000
0x1003112ec: add      x8, x8, #0x13c  ; _QARepairModeUCRTRootCAPEMLen+0x0
0x1003112f0: adrp     x9, #0x100354000  ; page 0x100354000
0x1003112f4: add      x9, x9, #0xec8  ; _RepairModeUCRTRootCAPEMLen+0x0
0x1003112f8: b        #0x100311524
0x1003112fc: adrp     x8, #0x100359000  ; page 0x100359000
0x100311300: add      x8, x8, #0xd48  ; _iPhoneDeviceCAPEM+0x0
0x100311304: adrp     x9, #0x10035a000  ; page 0x10035a000
0x100311308: add      x9, x9, #0xbcc  ; _QAIphoneDeviceCAPEM+0x0
0x10031130c: cmp      w1, #0
0x100311310: csel     x20, x9, x8, ne
0x100311314: adrp     x8, #0x10035b000  ; page 0x10035b000
0x100311318: add      x8, x8, #0xb60  ; _QAIphoneDeviceCAPEMLen+0x0
0x10031131c: adrp     x9, #0x10035a000  ; page 0x10035a000
0x100311320: add      x9, x9, #0x328  ; _iPhoneDeviceCAPEMLen+0x0
0x100311324: b        #0x100311524
0x100311328: adrp     x8, #0x100354000  ; page 0x100354000
0x10031132c: add      x8, x8, #0x52c  ; _BAAASMFiOSRootCAPEM+0x0
0x100311330: adrp     x9, #0x100353000  ; page 0x100353000
0x100311334: add      x9, x9, #0x920  ; _QABAAASMFiOSRootCAPEM+0x0
0x100311338: cmp      w1, #0
0x10031133c: csel     x20, x9, x8, ne
0x100311340: adrp     x8, #0x100353000  ; page 0x100353000
0x100311344: add      x8, x8, #0xc08  ; _QABAAASMFiOSRootCAPEMLen+0x0
0x100311348: adrp     x9, #0x100354000  ; page 0x100354000
0x10031134c: add      x9, x9, #0x86c  ; _BAAASMFiOSRootCAPEMLen+0x0
0x100311350: b        #0x100311524
0x100311354: adrp     x8, #0x100353000  ; page 0x100353000
0x100311358: add      x8, x8, #0xf48  ; _iPhoneActivationPEM+0x0
0x10031135c: adrp     x9, #0x100354000  ; page 0x100354000
0x100311360: add      x9, x9, #0xecc  ; _QAIphoneActivationPEM+0x0
0x100311364: cmp      w1, #0
0x100311368: csel     x20, x9, x8, ne
0x10031136c: adrp     x8, #0x100355000  ; page 0x100355000
0x100311370: add      x8, x8, #0xe44  ; _QAIphoneActivationPEMLen+0x0
0x100311374: adrp     x9, #0x100354000  ; page 0x100354000
0x100311378: add      x9, x9, #0x528  ; _iPhoneActivationPEMLen+0x0
0x10031137c: b        #0x100311524
0x100311380: adrp     x8, #0x100356000  ; page 0x100356000
0x100311384: add      x8, x8, #0xdec  ; _RaptorActivationPEMLen+0x0
0x100311388: ldr      w21, [x8]
0x10031138c: adrp     x20, #0x100356000  ; page 0x100356000
0x100311390: add      x20, x20, #0x990  ; _RaptorActivationPEM+0x0
0x100311394: b        #0x10031152c
0x100311398: adrp     x8, #0x10035a000  ; page 0x10035a000
0x10031139c: add      x8, x8, #0x8e4  ; _BAAMFiRootCAPEM+0x0
0x1003113a0: adrp     x9, #0x100359000  ; page 0x100359000
0x1003113a4: add      x9, x9, #0x6c0  ; _QABAAMFiRootCAPEM+0x0
0x1003113a8: cmp      w1, #0
0x1003113ac: csel     x20, x9, x8, ne
0x1003113b0: adrp     x8, #0x100359000  ; page 0x100359000
0x1003113b4: add      x8, x8, #0x9d4  ; _QABAAMFiRootCAPEMLen+0x0
0x1003113b8: adrp     x9, #0x10035a000  ; page 0x10035a000
0x1003113bc: add      x9, x9, #0xbc8  ; _BAAMFiRootCAPEMLen+0x0
0x1003113c0: b        #0x100311524
0x1003113c4: adrp     x8, #0x1003d1000  ; page 0x1003d1000
0x1003113c8: add      x8, x8, #0x120  ; _MobileActivationErrorDomain+0x0
0x1003113cc: ldr      x2, [x8]  ; -> cf@"com.apple.MobileActivation.ErrorDomain"
0x1003113d0: str      x0, [sp]
0x1003113d4: adrp     x0, #0x1003ba000  ; page 0x1003ba000
0x1003113d8: add      x0, x0, #0x78e  ; c@"copyRootCertificate"
0x1003113dc: adrp     x5, #0x1003ef000  ; page 0x1003ef000
0x1003113e0: add      x5, x5, #0xfa8  ; cf@"Invalid certificate type: %d"
0x1003113e4: mov      w1, #0xb0
0x1003113e8: mov      x3, #-1
0x1003113ec: mov      x4, #0
0x1003113f0: bl       #0x100321bf8  ; _createMobileActivationError+0x0  ; _copyRootCertificate+0x194
0x1003113f4: mov      x29, x29
0x1003113f8: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _copyRootCertificate+0x19c
0x1003113fc: cbnz     x0, #0x10031158c