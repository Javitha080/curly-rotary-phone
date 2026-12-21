; section=__TEXT,__text
0x010032aa5c  7f2303d5   pacibsp  
0x010032aa60  ffc304d1   sub      sp, sp, #0x130
0x010032aa64  fc6f0da9   stp      x28, x27, [sp, #0xd0]
0x010032aa68  fa670ea9   stp      x26, x25, [sp, #0xe0]
0x010032aa6c  f85f0fa9   stp      x24, x23, [sp, #0xf0]
0x010032aa70  f65710a9   stp      x22, x21, [sp, #0x100]
0x010032aa74  f44f11a9   stp      x20, x19, [sp, #0x110]
0x010032aa78  fd7b12a9   stp      x29, x30, [sp, #0x120]
0x010032aa7c  fd830491   add      x29, sp, #0x120
0x010032aa80  f30304aa   mov      x19, x4
0x010032aa84  f40303aa   mov      x20, x3
0x010032aa88  f60300aa   mov      x22, x0
0x010032aa8c  e00302aa   mov      x0, x2
0x010032aa90  63910094   bl       #0x10034f01c   ; -> _objc_retain
0x010032aa94  f50300aa   mov      x21, x0
0x010032aa98  e00314aa   mov      x0, x20
0x010032aa9c  60910094   bl       #0x10034f01c   ; -> _objc_retain
0x010032aaa0  f40300aa   mov      x20, x0
0x010032aaa4  e00313aa   mov      x0, x19
0x010032aaa8  5d910094   bl       #0x10034f01c   ; -> _objc_retain
0x010032aaac  f70300aa   mov      x23, x0
0x010032aab0  e00316aa   mov      x0, x22
0x010032aab4  13940094   bl       #0x10034fb00   ; -> _objc_msgSend$callingProcessName
0x010032aab8  fd031daa   mov      x29, x29
0x010032aabc  64910094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032aac0  f30300aa   mov      x19, x0
0x010032aac4  a80302d1   sub      x8, x29, #0x80
0x010032aac8  bf2338a9   stp      xzr, x8, [x29, #-0x80]
0x010032aacc  490100b0   adrp     x9, #0x100353000
0x010032aad0  206544fd   ldr      d0, [x9, #0x8c8]
0x010032aad4  a00319fc   stur     d0, [x29, #-0x70]
0x010032aad8  09610091   add      x9, x8, #0x18
0x010032aadc  f0fffff0   adrp     x16, #0x100329000
0x010032aae0  10b22991   add      x16, x16, #0xa6c
0x010032aae4  3001c1da   pacia    x16, x9
0x010032aae8  b08319f8   stur     x16, [x29, #-0x68]
0x010032aaec  08810091   add      x8, x8, #0x20
0x010032aaf0  f0e6ff90   adrp     x16, #0x100006000
0x010032aaf4  10e21591   add      x16, x16, #0x578
0x010032aaf8  1001c1da   pacia    x16, x8
0x010032aafc  b07f3aa9   stp      x16, xzr, [x29, #-0x60]
0x010032ab00  7b380094   bl       #0x100338cec   ; -> _copySignpostLoggingHandle
0x010032ab04  fd031daa   mov      x29, x29
0x010032ab08  51910094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032ab0c  f80300aa   mov      x24, x0
0x010032ab10  83910094   bl       #0x10034f11c   ; -> _os_signpost_enabled
0x010032ab14  f90300aa   mov      x25, x0
0x010032ab18  e00318aa   mov      x0, x24
0x010032ab1c  3c910094   bl       #0x10034f00c   ; -> _objc_release
0x010032ab20  5b0100b0   adrp     x27, #0x100353000
0x010032ab24  d9070034   cbz      w25, #0x10032ac1c
0x010032ab28  f8eb03b2   mov      x24, #-0x1111111111111112
0x010032ab2c  5856b6f2   movk     x24, #0xb2b2, lsl #16
0x010032ab30  b816d6f2   movk     x24, #0xb0b5, lsl #32
0x010032ab34  bf0218eb   cmp      x21, x24
0x010032ab38  40010054   b.eq     #0x10032ab60
0x010032ab3c  6c380094   bl       #0x100338cec   ; -> _copySignpostLoggingHandle
0x010032ab40  fd031daa   mov      x29, x29
0x010032ab44  42910094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032ab48  f90300aa   mov      x25, x0
0x010032ab4c  e10315aa   mov      x1, x21
0x010032ab50  77910094   bl       #0x10034f12c   ; -> _os_signpost_id_make_with_pointer
0x010032ab54  f80300aa   mov      x24, x0
0x010032ab58  e00319aa   mov      x0, x25
0x010032ab5c  2c910094   bl       #0x10034f00c   ; -> _objc_release
0x010032ab60  63380094   bl       #0x100338cec   ; -> _copySignpostLoggingHandle
0x010032ab64  fd031daa   mov      x29, x29
0x010032ab68  39910094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032ab6c  f90300aa   mov      x25, x0
0x010032ab70  080700d1   sub      x8, x24, #1
0x010032ab74  1f0d00b1   cmn      x8, #3
0x010032ab78  28020054   b.hi     #0x10032abbc
0x010032ab7c  e00319aa   mov      x0, x25
0x010032ab80  67910094   bl       #0x10034f11c   ; -> _os_signpost_enabled
0x010032ab84  c0010034   cbz      w0, #0x10032abbc
0x010032ab88  ff230179   strh     wzr, [sp, #0x90]
0x010032ab8c  a0e6ffd0   adrp     x0, #0x100000000
0x010032ab90  00000091   add      x0, x0, #0
0x010032ab94  e40400d0   adrp     x4, #0x1003c8000
0x010032ab98  84580891   add      x4, x4, #0x216
0x010032ab9c  e50400d0   adrp     x5, #0x1003c8000
0x010032aba0  a5b00791   add      x5, x5, #0x1ec
0x010032aba4  e6430291   add      x6, sp, #0x90
0x010032aba8  e10319aa   mov      x1, x25
0x010032abac  22008052   mov      w2, #1
0x010032abb0  e30318aa   mov      x3, x24
0x010032abb4  47008052   mov      w7, #2
0x010032abb8  318f0094   bl       #0x10034e87c   ; -> __os_signpost_emit_with_name_impl
0x010032abbc  e00319aa   mov      x0, x25
0x010032abc0  13910094   bl       #0x10034f00c   ; -> _objc_release
0x010032abc4  e8830191   add      x8, sp, #0x60
0x010032abc8  900600b0   adrp     x16, #0x1003fb000
0x010032abcc  104e42f9   ldr      x16, [x16, #0x498]
0x010032abd0  f10308aa   mov      x17, x8
0x010032abd4  315cedf2   movk     x17, #0x6ae1, lsl #48
0x010032abd8  300ac1da   pacda    x16, x17
0x010032abdc  f03300f9   str      x16, [sp, #0x60]
0x010032abe0  605344fd   ldr      d0, [x27, #0x8a0]
0x010032abe4  e03700fd   str      d0, [sp, #0x68]
0x010032abe8  08410091   add      x8, x8, #0x10
0x010032abec  49050090   adrp     x9, #0x1003d2000
0x010032abf0  29e10991   add      x9, x9, #0x278
0x010032abf4  10000090   adrp     x16, #0x10032a000
0x010032abf8  10023891   add      x16, x16, #0xe00
0x010032abfc  1001c1da   pacia    x16, x8
0x010032ac00  f02707a9   stp      x16, x9, [sp, #0x70]
0x010032ac04  f76308a9   stp      x23, x24, [sp, #0x80]
0x010032ac08  e0830191   add      x0, sp, #0x60
0x010032ac0c  14910094   bl       #0x10034f05c   ; -> _objc_retainBlock
0x010032ac10  f70300aa   mov      x23, x0
0x010032ac14  e04340f9   ldr      x0, [sp, #0x80]
0x010032ac18  fd900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ac1c  a00400d0   adrp     x0, #0x1003c0000
0x010032ac20  00f01491   add      x0, x0, #0x53c
0x010032ac24  f30300f9   str      x19, [sp]
0x010032ac28  620600b0   adrp     x2, #0x1003f7000
0x010032ac2c  42a01491   add      x2, x2, #0x528
0x010032ac30  21008052   mov      w1, #1
0x010032ac34  aeb3fe97   bl       #0x1002d7aec   ; -> _maLog
0x010032ac38  880600b0   adrp     x8, #0x1003fb000
0x010032ac3c  003141f9   ldr      x0, [x8, #0x260]
0x010032ac40  68920094   bl       #0x10034f5e0   ; -> _objc_msgSend$UUID
0x010032ac44  fd031daa   mov      x29, x29
0x010032ac48  01910094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032ac4c  f90300aa   mov      x25, x0
0x010032ac50  6c920094   bl       #0x10034f600   ; -> _objc_msgSend$UUIDString
0x010032ac54  fd031daa   mov      x29, x29
0x010032ac58  fd900094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032ac5c  f80300aa   mov      x24, x0
0x010032ac60  e00319aa   mov      x0, x25
0x010032ac64  ea900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ac68  e00316aa   mov      x0, x22
0x010032ac6c  e20318aa   mov      x2, x24
0x010032ac70  8c9b0094   bl       #0x100351aa0   ; -> _objc_msgSend$setActivationNonce:
0x010032ac74  e00316aa   mov      x0, x22
0x010032ac78  e20313aa   mov      x2, x19
0x010032ac7c  919b0094   bl       #0x100351ac0   ; -> _objc_msgSend$setActivationSessionClientName:
0x010032ac80  e00316aa   mov      x0, x22
0x010032ac84  4f950094   bl       #0x1003501c0   ; -> _objc_msgSend$dark
0x010032ac88  fd031daa   mov      x29, x29
0x010032ac8c  f0900094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032ac90  f90300aa   mov      x25, x0
0x010032ac94  9c5ff397   bl       #0x100002b04   ; -> _copy_activation_record
0x010032ac98  fd031daa   mov      x29, x29
0x010032ac9c  ec900094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032aca0  fa0300aa   mov      x26, x0
0x010032aca4  da900094   bl       #0x10034f00c   ; -> _objc_release
0x010032aca8  e00319aa   mov      x0, x25
0x010032acac  d8900094   bl       #0x10034f00c   ; -> _objc_release
0x010032acb0  e00316aa   mov      x0, x22
0x010032acb4  13950094   bl       #0x100350100   ; -> _objc_msgSend$creationQueue
0x010032acb8  fd031daa   mov      x29, x29
0x010032acbc  e4900094   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x010032acc0  f90300aa   mov      x25, x0
0x010032acc4  5f0300f1   cmp      x26, #0
0x010032acc8  e8079f1a   cset     w8, ne
0x010032accc  e9230091   add      x9, sp, #8
0x010032acd0  900600b0   adrp     x16, #0x1003fb000
0x010032acd4  104e42f9   ldr      x16, [x16, #0x498]
0x010032acd8  f10309aa   mov      x17, x9
0x010032acdc  315cedf2   movk     x17, #0x6ae1, lsl #48
0x010032ace0  300ac1da   pacda    x16, x17
0x010032ace4  f00700f9   str      x16, [sp, #8]
0x010032ace8  605344fd   ldr      d0, [x27, #0x8a0]
0x010032acec  e00b00fd   str      d0, [sp, #0x10]
0x010032acf0  29410091   add      x9, x9, #0x10
0x010032acf4  4a050090   adrp     x10, #0x1003d2000
0x010032acf8  4ae10c91   add      x10, x10, #0x338
0x010032acfc  10000090   adrp     x16, #0x10032a000
0x010032ad00  10823b91   add      x16, x16, #0xee0
0x010032ad04  3001c1da   pacia    x16, x9
0x010032ad08  f0ab01a9   stp      x16, x10, [sp, #0x18]
0x010032ad0c  a90302d1   sub      x9, x29, #0x80
0x010032ad10  f6d302a9   stp      x22, x20, [sp, #0x28]
0x010032ad14  e8630139   strb     w8, [sp, #0x58]
0x010032ad18  f8d703a9   stp      x24, x21, [sp, #0x38]
0x010032ad1c  f7a704a9   stp      x23, x9, [sp, #0x48]
0x010032ad20  e00317aa   mov      x0, x23
0x010032ad24  be900094   bl       #0x10034f01c   ; -> _objc_retain
0x010032ad28  f60300aa   mov      x22, x0
0x010032ad2c  e00315aa   mov      x0, x21
0x010032ad30  bb900094   bl       #0x10034f01c   ; -> _objc_retain
0x010032ad34  f50300aa   mov      x21, x0
0x010032ad38  e00318aa   mov      x0, x24
0x010032ad3c  b8900094   bl       #0x10034f01c   ; -> _objc_retain
0x010032ad40  f70300aa   mov      x23, x0
0x010032ad44  e00314aa   mov      x0, x20
0x010032ad48  b5900094   bl       #0x10034f01c   ; -> _objc_retain
0x010032ad4c  f40300aa   mov      x20, x0
0x010032ad50  e1230091   add      x1, sp, #8
0x010032ad54  e00319aa   mov      x0, x25
0x010032ad58  cd8f0094   bl       #0x10034ec8c   ; -> _dispatch_async
0x010032ad5c  e00319aa   mov      x0, x25
0x010032ad60  ab900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ad64  e02740f9   ldr      x0, [sp, #0x48]
0x010032ad68  a9900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ad6c  e02340f9   ldr      x0, [sp, #0x40]
0x010032ad70  a7900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ad74  e01f40f9   ldr      x0, [sp, #0x38]
0x010032ad78  a5900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ad7c  e01b40f9   ldr      x0, [sp, #0x30]
0x010032ad80  a3900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ad84  a00302d1   sub      x0, x29, #0x80
0x010032ad88  01018052   mov      w1, #8
0x010032ad8c  748e0094   bl       #0x10034e75c   ; -> __Block_object_dispose
0x010032ad90  a0835af8   ldur     x0, [x29, #-0x58]
0x010032ad94  9e900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ad98  e00316aa   mov      x0, x22
0x010032ad9c  9c900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ada0  e00315aa   mov      x0, x21
0x010032ada4  9a900094   bl       #0x10034f00c   ; -> _objc_release
0x010032ada8  e00317aa   mov      x0, x23
0x010032adac  98900094   bl       #0x10034f00c   ; -> _objc_release
0x010032adb0  e00314aa   mov      x0, x20
0x010032adb4  96900094   bl       #0x10034f00c   ; -> _objc_release
0x010032adb8  e00313aa   mov      x0, x19
0x010032adbc  94900094   bl       #0x10034f00c   ; -> _objc_release
0x010032adc0  fd7b52a9   ldp      x29, x30, [sp, #0x120]
0x010032adc4  f44f51a9   ldp      x20, x19, [sp, #0x110]
0x010032adc8  f65750a9   ldp      x22, x21, [sp, #0x100]
0x010032adcc  f85f4fa9   ldp      x24, x23, [sp, #0xf0]
0x010032add0  fa674ea9   ldp      x26, x25, [sp, #0xe0]
0x010032add4  fc6f4da9   ldp      x28, x27, [sp, #0xd0]
0x010032add8  ffc30491   add      sp, sp, #0x130
0x010032addc  ff0f5fd6   retab    

