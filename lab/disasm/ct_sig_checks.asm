0x100348644: pacibsp  
0x100348648: sub      sp, sp, #0xa0
0x10034864c: stp      x22, x21, [sp, #0x70]
0x100348650: stp      x20, x19, [sp, #0x80]
0x100348654: stp      x29, x30, [sp, #0x90]
0x100348658: add      x29, sp, #0x90
0x10034865c: mov      x19, x5
0x100348660: mov      x8, x4
0x100348664: mov      x9, x3
0x100348668: mov      x20, x2
0x10034866c: mov      x21, x1
0x100348670: mov      x22, x0
0x100348674: adrp     x10, #0x1003fb000
0x100348678: ldr      x10, [x10, #0x4a8]
0x10034867c: ldr      x10, [x10]
0x100348680: stur     x10, [x29, #-0x28]
0x100348684: movi     v0.16b, #0xaa
0x100348688: stp      q0, q0, [sp, #0x40]
0x10034868c: stp      q0, q0, [sp, #0x20]
0x100348690: add      x10, sp, #0x20
0x100348694: mov      w11, #0x40
0x100348698: stp      x10, x11, [sp, #0x10]
0x10034869c: stp      xzr, xzr, [sp]
0x1003486a0: add      x2, sp, #0x10
0x1003486a4: mov      x3, sp
0x1003486a8: add      x4, sp, #0x20
0x1003486ac: mov      x0, x9
0x1003486b0: mov      x1, x8
0x1003486b4: bl       #0x100348708  ; -> _X509MatchSignatureAlgorithm
0x1003486b8: cbnz     w0, #0x1003486d8
0x1003486bc: add      x3, sp, #0x10
0x1003486c0: mov      x4, sp
0x1003486c4: mov      x0, x22
0x1003486c8: mov      x1, x21
0x1003486cc: mov      x2, x20
0x1003486d0: mov      x5, x19
0x1003486d4: bl       #0x10034841c
0x1003486d8: ldur     x8, [x29, #-0x28]
0x1003486dc: adrp     x9, #0x1003fb000
0x1003486e0: ldr      x9, [x9, #0x4a8]
0x1003486e4: ldr      x9, [x9]
0x1003486e8: cmp      x9, x8
0x1003486ec: b.ne     #0x100348704
0x1003486f0: ldp      x29, x30, [sp, #0x90]
0x1003486f4: ldp      x20, x19, [sp, #0x80]
0x1003486f8: ldp      x22, x21, [sp, #0x70]
0x1003486fc: add      sp, sp, #0xa0
0x100348700: retab    
0x100348704: bl       #0x10034e80c
0x100348708: pacibsp  
0x10034870c: stp      x24, x23, [sp, #-0x40]!
0x100348710: stp      x22, x21, [sp, #0x10]
0x100348714: stp      x20, x19, [sp, #0x20]
0x100348718: stp      x29, x30, [sp, #0x30]
0x10034871c: add      x29, sp, #0x30
0x100348720: mov      x19, x4
0x100348724: mov      x22, x3
0x100348728: mov      x21, x2
0x10034872c: mov      x23, x1
0x100348730: mov      x20, x0
0x100348734: adrp     x1, #0x1003b3000
0x100348738: add      x1, x1, #0x767  ; _sha512WithMLDSA87_RSA3072_draft7
0x10034873c: mov      x0, x23
0x100348740: mov      w2, #0xb
0x100348744: bl       #0x100346014
0x100348748: cbz      w0, #0x100348800
0x10034874c: adrp     x1, #0x1003b3000
0x100348750: add      x1, x1, #0x772  ; _sha512WithMLDSA87_RSA3072_draft13
0x100348754: mov      x0, x23
0x100348758: mov      w2, #8
0x10034875c: bl       #0x100346014
0x100348760: cbz      w0, #0x100348800
0x100348764: adrp     x1, #0x1003b3000
0x100348768: add      x1, x1, #0x6fc  ; _sha1WithRSA_oid
0x10034876c: mov      x0, x23
0x100348770: mov      w2, #9
0x100348774: bl       #0x100346014
0x100348778: cbz      w0, #0x10034882c
0x10034877c: adrp     x1, #0x1003b3000
0x100348780: add      x1, x1, #0x705  ; _sha256WithRSA_oid
0x100348784: mov      x0, x23
0x100348788: mov      w2, #9
0x10034878c: bl       #0x100346014
0x100348790: cbz      w0, #0x100348858
0x100348794: adrp     x1, #0x1003b3000
0x100348798: add      x1, x1, #0x70e  ; _sha384WithRSA_oid
0x10034879c: mov      x0, x23
0x1003487a0: mov      w2, #9
0x1003487a4: bl       #0x100346014
0x1003487a8: cbz      w0, #0x100348884
0x1003487ac: adrp     x1, #0x1003b3000
0x1003487b0: add      x1, x1, #0x729  ; _sha1WithECDSA_oid
0x1003487b4: mov      x0, x23
0x1003487b8: mov      w2, #7
0x1003487bc: bl       #0x100346014
0x1003487c0: cbz      w0, #0x10034882c
0x1003487c4: adrp     x1, #0x1003b3000
0x1003487c8: add      x1, x1, #0x730  ; _sha256WithECDSA_oid
0x1003487cc: mov      x0, x23
0x1003487d0: mov      w2, #8
0x1003487d4: bl       #0x100346014
0x1003487d8: cbz      w0, #0x100348858
0x1003487dc: adrp     x1, #0x1003b3000
0x1003487e0: add      x1, x1, #0x738  ; _sha384WithECDSA_oid
0x1003487e4: mov      x0, x23
0x1003487e8: mov      w2, #8
0x1003487ec: bl       #0x100346014
0x1003487f0: cbz      w0, #0x100348884
0x1003487f4: mov      w0, #0x500
0x1003487f8: movk     w0, #0xa, lsl #16
0x1003487fc: b        #0x1003488bc
0x100348800: adrp     x8, #0x1003b3000
0x100348804: add      x8, x8, #0x6ea  ; _CTOidSha512
0x100348808: mov      w9, #9
0x10034880c: stp      x8, x9, [x22]
0x100348810: ldr      x8, [x21, #8]
0x100348814: cmp      x8, #0x40
0x100348818: b.lo     #0x1003488d0
0x10034881c: mov      w8, #0x40
0x100348820: str      x8, [x21, #8]
0x100348824: bl       #0x10034eb3c
0x100348828: b        #0x1003488ac
0x10034882c: adrp     x8, #0x1003b3000
0x100348830: add      x8, x8, #0x6d3  ; _CTOidSha1
0x100348834: mov      w9, #5
0x100348838: stp      x8, x9, [x22]
0x10034883c: ldr      x8, [x21, #8]
0x100348840: cmp      x8, #0x14
0x100348844: b.lo     #0x1003488d0
0x100348848: mov      w8, #0x14
0x10034884c: str      x8, [x21, #8]
0x100348850: bl       #0x10034eb0c
0x100348854: b        #0x1003488ac
0x100348858: adrp     x8, #0x1003b3000
0x10034885c: add      x8, x8, #0x6d8  ; _CTOidSha256
0x100348860: mov      w9, #9
0x100348864: stp      x8, x9, [x22]
0x100348868: ldr      x8, [x21, #8]
0x10034886c: cmp      x8, #0x20
0x100348870: b.lo     #0x1003488d0
0x100348874: mov      w8, #0x20
0x100348878: str      x8, [x21, #8]
0x10034887c: bl       #0x10034eb1c
0x100348880: b        #0x1003488ac
0x100348884: adrp     x8, #0x1003b3000
0x100348888: add      x8, x8, #0x6e1  ; _CTOidSha384
0x10034888c: mov      w9, #9
0x100348890: stp      x8, x9, [x22]
0x100348894: ldr      x8, [x21, #8]
0x100348898: cmp      x8, #0x30
0x10034889c: b.lo     #0x1003488d0
0x1003488a0: mov      w8, #0x30
0x1003488a4: str      x8, [x21, #8]
0x1003488a8: bl       #0x10034eb2c
0x1003488ac: ldp      x2, x1, [x20]
0x1003488b0: mov      x3, x19
0x1003488b4: bl       #0x10034e9ac
0x1003488b8: mov      w0, #0
0x1003488bc: ldp      x29, x30, [sp, #0x30]
0x1003488c0: ldp      x20, x19, [sp, #0x20]
0x1003488c4: ldp      x22, x21, [sp, #0x10]
0x1003488c8: ldp      x24, x23, [sp], #0x40
0x1003488cc: retab    
0x1003488d0: brk      #0x5519
0x1003488d4: pacibsp  
0x1003488d8: sub      sp, sp, #0x170
0x1003488dc: stp      x28, x27, [sp, #0x120]
0x1003488e0: stp      x24, x23, [sp, #0x130]
0x1003488e4: stp      x22, x21, [sp, #0x140]
0x1003488e8: stp      x20, x19, [sp, #0x150]
0x1003488ec: stp      x29, x30, [sp, #0x160]
0x1003488f0: add      x29, sp, #0x160
0x1003488f4: mov      x22, x5
0x1003488f8: mov      x23, x4
0x1003488fc: mov      x8, x3
0x100348900: mov      x21, x2
0x100348904: mov      x24, x1
0x100348908: mov      x20, x0
0x10034890c: adrp     x9, #0x1003fb000
0x100348910: ldr      x9, [x9, #0x4a8]
0x100348914: ldr      x9, [x9]
0x100348918: stur     x9, [x29, #-0x48]
0x10034891c: movi     v0.16b, #0xaa
0x100348920: stp      q0, q0, [x29, #-0x70]
0x100348924: stp      q0, q0, [x29, #-0x90]
0x100348928: sub      x9, x29, #0x90
0x10034892c: mov      w10, #0x40
0x100348930: stp      x9, x10, [x29, #-0xa0]
0x100348934: stp      xzr, xzr, [sp, #0xb0]
0x100348938: sub      x2, x29, #0xa0
0x10034893c: add      x3, sp, #0xb0
0x100348940: sub      x4, x29, #0x90
0x100348944: mov      x0, x8
0x100348948: mov      x1, x23
0x10034894c: bl       #0x100348708  ; -> _X509MatchSignatureAlgorithm
0x100348950: mov      x19, x0
0x100348954: cbnz     w0, #0x100348a4c
0x100348958: mov      w19, #0x101
0x10034895c: movk     w19, #0xa, lsl #16
0x100348960: mov      x0, x24
0x100348964: bl       #0x100341c30
0x100348968: adrp     x16, #0x100341000
0x10034896c: add      x16, x16, #0xe34
0x100348970: paciza   x16
0x100348974: tbnz     w0, #0, #0x1003489b8
0x100348978: adrp     x1, #0x1003eb000
0x10034897c: add      x1, x1, #0xe18  ; c@" 7;"
0x100348980: mov      x0, x24
0x100348984: bl       #0x1000045d0
0x100348988: adrp     x16, #0x100342000
0x10034898c: add      x16, x16, #0x38
0x100348990: paciza   x16
0x100348994: cbz      w0, #0x1003489b8
0x100348998: adrp     x1, #0x1003eb000
0x10034899c: add      x1, x1, #0xe28  ; c@"H7;"
0x1003489a0: mov      x0, x24
0x1003489a4: bl       #0x1000045d0
0x1003489a8: adrp     x16, #0x100342000
0x1003489ac: add      x16, x16, #0x314
0x1003489b0: paciza   x16
0x1003489b4: cbnz     w0, #0x100348a4c
0x1003489b8: mov      x8, x16
0x1003489bc: mov      x9, sp
0x1003489c0: str      xzr, [sp, #0xa8]
0x1003489c4: movi     v0.2d, #0000000000000000
0x1003489c8: stur     q0, [x9, #0x98]
0x1003489cc: stur     q0, [x9, #0x88]
0x1003489d0: stur     q0, [sp, #0x78]
0x1003489d4: stur     q0, [sp, #0x68]
0x1003489d8: stur     q0, [sp, #0x48]
0x1003489dc: stur     q0, [sp, #0x28]
0x1003489e0: stur     q0, [sp, #8]
0x1003489e4: ldr      q0, [x23]
0x1003489e8: stur     q0, [sp, #0x38]
0x1003489ec: str      xzr, [sp]
0x1003489f0: ldr      q0, [x22]
0x1003489f4: stur     q0, [sp, #0x58]
0x1003489f8: ldr      q0, [sp, #0xb0]
0x1003489fc: mov      x9, sp
0x100348a00: stur     q0, [sp, #0x18]
0x100348a04: cbz      x21, #0x100348a10
0x100348a08: ldr      q0, [x21]
0x100348a0c: b        #0x100348a1c
0x100348a10: adrp     x10, #0x1003b3000
0x100348a14: add      x10, x10, #0x7f0  ; _null_octet
0x100348a18: ldr      q0, [x10]  ; _null_octet
0x100348a1c: stur     q0, [x9, #0x48]
0x100348a20: ldp      x0, x1, [x20]
0x100348a24: cbnz     x1, #0x100348a2c
0x100348a28: cbnz     x0, #0x100348a88
0x100348a2c: ldp      x2, x3, [x29, #-0xa0]
0x100348a30: cbnz     x3, #0x100348a38
0x100348a34: cbnz     x2, #0x100348a88
0x100348a38: mov      x4, sp
0x100348a3c: blraaz   x8
0x100348a40: add      w8, w19, #0x1f
0x100348a44: cmp      w0, #0
0x100348a48: csel     w19, wzr, w8, ne
0x100348a4c: ldur     x8, [x29, #-0x48]
0x100348a50: adrp     x9, #0x1003fb000
0x100348a54: ldr      x9, [x9, #0x4a8]
0x100348a58: ldr      x9, [x9]
0x100348a5c: cmp      x9, x8
0x100348a60: b.ne     #0x100348a84
0x100348a64: mov      x0, x19
0x100348a68: ldp      x29, x30, [sp, #0x160]
0x100348a6c: ldp      x20, x19, [sp, #0x150]
0x100348a70: ldp      x22, x21, [sp, #0x140]
0x100348a74: ldp      x24, x23, [sp, #0x130]
0x100348a78: ldp      x28, x27, [sp, #0x120]
0x100348a7c: add      sp, sp, #0x170
0x100348a80: retab    
0x100348a84: bl       #0x10034e80c
0x100348a88: brk      #0x5519
