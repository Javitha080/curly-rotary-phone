
; ==== -[DeviceType init] @ 0x1002eb6c8  section=__TEXT,__text
0x01002eb6c8  7f2303d5   pacibsp  
0x01002eb6cc  ff8302d1   sub      sp, sp, #0xa0
0x01002eb6d0  fc6f04a9   stp      x28, x27, [sp, #0x40]
0x01002eb6d4  fa6705a9   stp      x26, x25, [sp, #0x50]
0x01002eb6d8  f85f06a9   stp      x24, x23, [sp, #0x60]
0x01002eb6dc  f65707a9   stp      x22, x21, [sp, #0x70]
0x01002eb6e0  f44f08a9   stp      x20, x19, [sp, #0x80]
0x01002eb6e4  fd7b09a9   stp      x29, x30, [sp, #0x90]
0x01002eb6e8  fd430291   add      x29, sp, #0x90
0x01002eb6ec  680800d0   adrp     x8, #0x1003f9000
0x01002eb6f0  085546f9   ldr      x8, [x8, #0xca8]
0x01002eb6f4  e02303a9   stp      x0, x8, [sp, #0x30]
0x01002eb6f8  880800d0   adrp     x8, #0x1003fd000
0x01002eb6fc  019944f9   ldr      x1, [x8, #0x930]
0x01002eb700  e0c30091   add      x0, sp, #0x30
0x01002eb704  328e0194   bl       #0x10034efcc   ; -> _objc_msgSendSuper2
0x01002eb708  f30300aa   mov      x19, x0
0x01002eb70c  c04100b4   cbz      x0, #0x1002ebf44
0x01002eb710  280700d0   adrp     x8, #0x1003d1000
0x01002eb714  08a13191   add      x8, x8, #0xc68
0x01002eb718  140140f9   ldr      x20, [x8]
0x01002eb71c  e00314aa   mov      x0, x20
0x01002eb720  a88f0194   bl       #0x10034f5c0   ; -> _objc_msgSend$UTF8String
0x01002eb724  928e0194   bl       #0x10034f16c   ; -> _os_variant_allows_internal_security_policies
0x01002eb728  605a0039   strb     w0, [x19, #0x16]
0x01002eb72c  e00314aa   mov      x0, x20
0x01002eb730  a48f0194   bl       #0x10034f5c0   ; -> _objc_msgSend$UTF8String
0x01002eb734  928e0194   bl       #0x10034f17c   ; -> _os_variant_has_internal_diagnostics
0x01002eb738  60620039   strb     w0, [x19, #0x18]
0x01002eb73c  98080090   adrp     x24, #0x1003fb000
0x01002eb740  002340f9   ldr      x0, [x24, #0x40]
0x01002eb744  57940194   bl       #0x1003508a0   ; -> _objc_msgSend$getSharedInstance
0x01002eb748  fd031daa   mov      x29, x29
0x01002eb74c  408e0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb750  f40300aa   mov      x20, x0
0x01002eb754  020800d0   adrp     x2, #0x1003ed000
0x01002eb758  42a03291   add      x2, x2, #0xca8
0x01002eb75c  99910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb760  f50300aa   mov      x21, x0
0x01002eb764  475bf497   bl       #0x100002480   ; -> _isNSString
0x01002eb768  fd031daa   mov      x29, x29
0x01002eb76c  388e0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb770  681240f9   ldr      x8, [x19, #0x20]
0x01002eb774  601200f9   str      x0, [x19, #0x20]
0x01002eb778  e00308aa   mov      x0, x8
0x01002eb77c  248e0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb780  e00315aa   mov      x0, x21
0x01002eb784  228e0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb788  020800f0   adrp     x2, #0x1003ee000
0x01002eb78c  42a02f91   add      x2, x2, #0xbe8
0x01002eb790  e00314aa   mov      x0, x20
0x01002eb794  8b910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb798  f50300aa   mov      x21, x0
0x01002eb79c  395bf497   bl       #0x100002480   ; -> _isNSString
0x01002eb7a0  fd031daa   mov      x29, x29
0x01002eb7a4  2a8e0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb7a8  681a40f9   ldr      x8, [x19, #0x30]
0x01002eb7ac  601a00f9   str      x0, [x19, #0x30]
0x01002eb7b0  e00308aa   mov      x0, x8
0x01002eb7b4  168e0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb7b8  e00315aa   mov      x0, x21
0x01002eb7bc  148e0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb7c0  601240f9   ldr      x0, [x19, #0x20]
0x01002eb7c4  020800d0   adrp     x2, #0x1003ed000
0x01002eb7c8  42a03a91   add      x2, x2, #0xea8
0x01002eb7cc  5d940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb7d0  603e0039   strb     w0, [x19, #0xf]
0x01002eb7d4  601240f9   ldr      x0, [x19, #0x20]
0x01002eb7d8  020800f0   adrp     x2, #0x1003ee000
0x01002eb7dc  42203091   add      x2, x2, #0xc08
0x01002eb7e0  58940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb7e4  60420039   strb     w0, [x19, #0x10]
0x01002eb7e8  601240f9   ldr      x0, [x19, #0x20]
0x01002eb7ec  020800f0   adrp     x2, #0x1003ee000
0x01002eb7f0  42a01b91   add      x2, x2, #0x6e8
0x01002eb7f4  53940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb7f8  60460039   strb     w0, [x19, #0x11]
0x01002eb7fc  601240f9   ldr      x0, [x19, #0x20]
0x01002eb800  020800f0   adrp     x2, #0x1003ee000
0x01002eb804  42a03091   add      x2, x2, #0xc28
0x01002eb808  4e940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb80c  604a0039   strb     w0, [x19, #0x12]
0x01002eb810  601240f9   ldr      x0, [x19, #0x20]
0x01002eb814  020800f0   adrp     x2, #0x1003ee000
0x01002eb818  42203191   add      x2, x2, #0xc48
0x01002eb81c  49940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb820  604e0039   strb     w0, [x19, #0x13]
0x01002eb824  601a40f9   ldr      x0, [x19, #0x30]
0x01002eb828  020800f0   adrp     x2, #0x1003ee000
0x01002eb82c  42a03191   add      x2, x2, #0xc68
0x01002eb830  4c940194   bl       #0x100350960   ; -> _objc_msgSend$hasSuffix:
0x01002eb834  60360039   strb     w0, [x19, #0xd]
0x01002eb838  020800d0   adrp     x2, #0x1003ed000
0x01002eb83c  42203a91   add      x2, x2, #0xe88
0x01002eb840  e00314aa   mov      x0, x20
0x01002eb844  5f910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb848  f50300aa   mov      x21, x0
0x01002eb84c  0d5bf497   bl       #0x100002480   ; -> _isNSString
0x01002eb850  fd031daa   mov      x29, x29
0x01002eb854  fe8d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb858  681640f9   ldr      x8, [x19, #0x28]
0x01002eb85c  601600f9   str      x0, [x19, #0x28]
0x01002eb860  e00308aa   mov      x0, x8
0x01002eb864  ea8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb868  e00315aa   mov      x0, x21
0x01002eb86c  e88d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb870  020800f0   adrp     x2, #0x1003ee000
0x01002eb874  42200091   add      x2, x2, #8
0x01002eb878  e00314aa   mov      x0, x20
0x01002eb87c  c9930194   bl       #0x1003507a0   ; -> _objc_msgSend$getBoolAnswer:
0x01002eb880  60520039   strb     w0, [x19, #0x14]
0x01002eb884  150800f0   adrp     x21, #0x1003ee000
0x01002eb888  b5223291   add      x21, x21, #0xc88
0x01002eb88c  020800f0   adrp     x2, #0x1003ee000
0x01002eb890  42a03291   add      x2, x2, #0xca8
0x01002eb894  e00315aa   mov      x0, x21
0x01002eb898  c29a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002eb89c  fd031daa   mov      x29, x29
0x01002eb8a0  eb8d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb8a4  f60300aa   mov      x22, x0
0x01002eb8a8  030800f0   adrp     x3, #0x1003ee000
0x01002eb8ac  63203391   add      x3, x3, #0xcc8
0x01002eb8b0  e00313aa   mov      x0, x19
0x01002eb8b4  e20316aa   mov      x2, x22
0x01002eb8b8  040080d2   mov      x4, #0
0x01002eb8bc  89910194   bl       #0x10034fee0   ; -> _objc_msgSend$copyDeviceTreeString:key:defaultValue:
0x01002eb8c0  f70300aa   mov      x23, x0
0x01002eb8c4  4f9b0194   bl       #0x100352600   ; -> _objc_msgSend$uppercaseString
0x01002eb8c8  fd031daa   mov      x29, x29
0x01002eb8cc  e08d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb8d0  681e40f9   ldr      x8, [x19, #0x38]
0x01002eb8d4  601e00f9   str      x0, [x19, #0x38]
0x01002eb8d8  e00308aa   mov      x0, x8
0x01002eb8dc  cc8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb8e0  e00317aa   mov      x0, x23
0x01002eb8e4  ca8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb8e8  e00316aa   mov      x0, x22
0x01002eb8ec  c88d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb8f0  020800f0   adrp     x2, #0x1003ee000
0x01002eb8f4  42a03391   add      x2, x2, #0xce8
0x01002eb8f8  e00315aa   mov      x0, x21
0x01002eb8fc  a99a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002eb900  fd031daa   mov      x29, x29
0x01002eb904  d28d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb908  f50300aa   mov      x21, x0
0x01002eb90c  030800f0   adrp     x3, #0x1003ee000
0x01002eb910  63203491   add      x3, x3, #0xd08
0x01002eb914  e00313aa   mov      x0, x19
0x01002eb918  e20315aa   mov      x2, x21
0x01002eb91c  04008052   mov      w4, #0
0x01002eb920  60910194   bl       #0x10034fea0   ; -> _objc_msgSend$copyDeviceTreeInt:key:defaultValue:
0x01002eb924  f60300aa   mov      x22, x0
0x01002eb928  66900194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002eb92c  60660039   strb     w0, [x19, #0x19]
0x01002eb930  e00316aa   mov      x0, x22
0x01002eb934  b68d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb938  e00315aa   mov      x0, x21
0x01002eb93c  b48d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb940  020800f0   adrp     x2, #0x1003ee000
0x01002eb944  42a03491   add      x2, x2, #0xd28
0x01002eb948  e00314aa   mov      x0, x20
0x01002eb94c  1d910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb950  f50300aa   mov      x21, x0
0x01002eb954  ae5af497   bl       #0x10000240c   ; -> _isNSNumber
0x01002eb958  fd031daa   mov      x29, x29
0x01002eb95c  bc8d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb960  f60300aa   mov      x22, x0
0x01002eb964  57900194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002eb968  605e0039   strb     w0, [x19, #0x17]
0x01002eb96c  e00316aa   mov      x0, x22
0x01002eb970  a78d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb974  e00315aa   mov      x0, x21
0x01002eb978  a58d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb97c  002340f9   ldr      x0, [x24, #0x40]
0x01002eb980  c8930194   bl       #0x1003508a0   ; -> _objc_msgSend$getSharedInstance
0x01002eb984  fd031daa   mov      x29, x29
0x01002eb988  b18d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb98c  f60300aa   mov      x22, x0
0x01002eb990  020800d0   adrp     x2, #0x1003ed000
0x01002eb994  42a00f91   add      x2, x2, #0x3e8
0x01002eb998  0a910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb99c  f70300aa   mov      x23, x0
0x01002eb9a0  9b5af497   bl       #0x10000240c   ; -> _isNSNumber
0x01002eb9a4  fd031daa   mov      x29, x29
0x01002eb9a8  a98d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb9ac  f50300aa   mov      x21, x0
0x01002eb9b0  e00317aa   mov      x0, x23
0x01002eb9b4  968d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb9b8  e00316aa   mov      x0, x22
0x01002eb9bc  948d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb9c0  620800d0   adrp     x2, #0x1003f9000
0x01002eb9c4  42c03491   add      x2, x2, #0xd30
0x01002eb9c8  e00315aa   mov      x0, x21
0x01002eb9cc  2d950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eb9d0  60010037   tbnz     w0, #0, #0x1002eb9fc
0x01002eb9d4  620800d0   adrp     x2, #0x1003f9000
0x01002eb9d8  42203591   add      x2, x2, #0xd48
0x01002eb9dc  e00315aa   mov      x0, x21
0x01002eb9e0  28950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eb9e4  c0000037   tbnz     w0, #0, #0x1002eb9fc
0x01002eb9e8  620800d0   adrp     x2, #0x1003f9000
0x01002eb9ec  42803591   add      x2, x2, #0xd60
0x01002eb9f0  e00315aa   mov      x0, x21
0x01002eb9f4  23950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eb9f8  802b0036   tbz      w0, #0, #0x1002ebf68
0x01002eb9fc  08008052   mov      w8, #0
0x01002eba00  68260039   strb     w8, [x19, #9]
0x01002eba04  620800d0   adrp     x2, #0x1003f9000
0x01002eba08  42e03591   add      x2, x2, #0xd78
0x01002eba0c  e00315aa   mov      x0, x21
0x01002eba10  1c950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eba14  c0000037   tbnz     w0, #0, #0x1002eba2c
0x01002eba18  620800d0   adrp     x2, #0x1003f9000
0x01002eba1c  42203591   add      x2, x2, #0xd48
0x01002eba20  e00315aa   mov      x0, x21
0x01002eba24  17950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eba28  60000036   tbz      w0, #0, #0x1002eba34
0x01002eba2c  08008052   mov      w8, #0
0x01002eba30  06000014   b        #0x1002eba48   ; -> -[DeviceType init]+0x380
0x01002eba34  620800d0   adrp     x2, #0x1003f9000
0x01002eba38  42803591   add      x2, x2, #0xd60
0x01002eba3c  e00315aa   mov      x0, x21
0x01002eba40  10950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eba44  08000052   eor      w8, w0, #1
0x01002eba48  682a0039   strb     w8, [x19, #0xa]
0x01002eba4c  020800f0   adrp     x2, #0x1003ee000
0x01002eba50  42203591   add      x2, x2, #0xd48
0x01002eba54  e00314aa   mov      x0, x20
0x01002eba58  52930194   bl       #0x1003507a0   ; -> _objc_msgSend$getBoolAnswer:
0x01002eba5c  60220039   strb     w0, [x19, #8]
0x01002eba60  1a0800f0   adrp     x26, #0x1003ee000
0x01002eba64  5a233291   add      x26, x26, #0xc88
0x01002eba68  020800f0   adrp     x2, #0x1003ee000
0x01002eba6c  42a03391   add      x2, x2, #0xce8
0x01002eba70  e0031aaa   mov      x0, x26
0x01002eba74  4b9a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002eba78  fd031daa   mov      x29, x29
0x01002eba7c  748d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eba80  f60300aa   mov      x22, x0
0x01002eba84  030800f0   adrp     x3, #0x1003ee000
0x01002eba88  63a03591   add      x3, x3, #0xd68
0x01002eba8c  e00313aa   mov      x0, x19
0x01002eba90  e20316aa   mov      x2, x22
0x01002eba94  04008052   mov      w4, #0
0x01002eba98  02910194   bl       #0x10034fea0   ; -> _objc_msgSend$copyDeviceTreeInt:key:defaultValue:
0x01002eba9c  fc0300aa   mov      x28, x0
0x01002ebaa0  e00316aa   mov      x0, x22
0x01002ebaa4  5a8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebaa8  1b0800f0   adrp     x27, #0x1003ee000
0x01002ebaac  7b233691   add      x27, x27, #0xd88
0x01002ebab0  e0031aaa   mov      x0, x26
0x01002ebab4  e2031baa   mov      x2, x27
0x01002ebab8  3a9a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebabc  fd031daa   mov      x29, x29
0x01002ebac0  638d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebac4  f60300aa   mov      x22, x0
0x01002ebac8  030800f0   adrp     x3, #0x1003ee000
0x01002ebacc  63a03691   add      x3, x3, #0xda8
0x01002ebad0  e00313aa   mov      x0, x19
0x01002ebad4  e20316aa   mov      x2, x22
0x01002ebad8  ea900194   bl       #0x10034fe80   ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x01002ebadc  f70300aa   mov      x23, x0
0x01002ebae0  e00316aa   mov      x0, x22
0x01002ebae4  4a8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebae8  e0031aaa   mov      x0, x26
0x01002ebaec  e2031baa   mov      x2, x27
0x01002ebaf0  2c9a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebaf4  fd031daa   mov      x29, x29
0x01002ebaf8  558d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebafc  f60300aa   mov      x22, x0
0x01002ebb00  030800f0   adrp     x3, #0x1003ee000
0x01002ebb04  63203791   add      x3, x3, #0xdc8
0x01002ebb08  e00313aa   mov      x0, x19
0x01002ebb0c  e20316aa   mov      x2, x22
0x01002ebb10  dc900194   bl       #0x10034fe80   ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x01002ebb14  f80300aa   mov      x24, x0
0x01002ebb18  e00316aa   mov      x0, x22
0x01002ebb1c  3c8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebb20  e0031aaa   mov      x0, x26
0x01002ebb24  e2031baa   mov      x2, x27
0x01002ebb28  1e9a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebb2c  fd031daa   mov      x29, x29
0x01002ebb30  478d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebb34  f60300aa   mov      x22, x0
0x01002ebb38  030800f0   adrp     x3, #0x1003ee000
0x01002ebb3c  63a03791   add      x3, x3, #0xde8
0x01002ebb40  e00313aa   mov      x0, x19
0x01002ebb44  e20316aa   mov      x2, x22
0x01002ebb48  ce900194   bl       #0x10034fe80   ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x01002ebb4c  f90300aa   mov      x25, x0
0x01002ebb50  e00316aa   mov      x0, x22
0x01002ebb54  2e8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebb58  e0031aaa   mov      x0, x26
0x01002ebb5c  e2031baa   mov      x2, x27
0x01002ebb60  109a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebb64  fd031daa   mov      x29, x29
0x01002ebb68  398d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebb6c  f60300aa   mov      x22, x0
0x01002ebb70  030800f0   adrp     x3, #0x1003ee000
0x01002ebb74  63203891   add      x3, x3, #0xe08
0x01002ebb78  e00313aa   mov      x0, x19
0x01002ebb7c  e20316aa   mov      x2, x22
0x01002ebb80  c0900194   bl       #0x10034fe80   ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x01002ebb84  fa0300aa   mov      x26, x0
0x01002ebb88  e00316aa   mov      x0, x22
0x01002ebb8c  208d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebb90  570600b4   cbz      x23, #0x1002ebc58
0x01002ebb94  380600b4   cbz      x24, #0x1002ebc58
0x01002ebb98  1a0600b4   cbz      x26, #0x1002ebc58
0x01002ebb9c  f90500b4   cbz      x25, #0x1002ebc58
0x01002ebba0  620800d0   adrp     x2, #0x1003f9000
0x01002ebba4  42403691   add      x2, x2, #0xd90
0x01002ebba8  e00317aa   mov      x0, x23
0x01002ebbac  b5940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebbb0  60020034   cbz      w0, #0x1002ebbfc
0x01002ebbb4  620800d0   adrp     x2, #0x1003f9000
0x01002ebbb8  42a03691   add      x2, x2, #0xda8
0x01002ebbbc  e00318aa   mov      x0, x24
0x01002ebbc0  b0940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebbc4  c0010034   cbz      w0, #0x1002ebbfc
0x01002ebbc8  620800d0   adrp     x2, #0x1003f9000
0x01002ebbcc  42403691   add      x2, x2, #0xd90
0x01002ebbd0  e00319aa   mov      x0, x25
0x01002ebbd4  ab940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebbd8  20010034   cbz      w0, #0x1002ebbfc
0x01002ebbdc  620800d0   adrp     x2, #0x1003f9000
0x01002ebbe0  42403691   add      x2, x2, #0xd90
0x01002ebbe4  e0031aaa   mov      x0, x26
0x01002ebbe8  a6940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebbec  80000034   cbz      w0, #0x1002ebbfc
0x01002ebbf0  28008052   mov      w8, #1
0x01002ebbf4  68560039   strb     w8, [x19, #0x15]
0x01002ebbf8  682e0039   strb     w8, [x19, #0xb]
0x01002ebbfc  620800d0   adrp     x2, #0x1003f9000
0x01002ebc00  42a03691   add      x2, x2, #0xda8
0x01002ebc04  e00317aa   mov      x0, x23
0x01002ebc08  9e940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebc0c  60020034   cbz      w0, #0x1002ebc58
0x01002ebc10  620800d0   adrp     x2, #0x1003f9000
0x01002ebc14  42a03691   add      x2, x2, #0xda8
0x01002ebc18  e00318aa   mov      x0, x24
0x01002ebc1c  99940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebc20  c0010034   cbz      w0, #0x1002ebc58
0x01002ebc24  620800d0   adrp     x2, #0x1003f9000
0x01002ebc28  42403691   add      x2, x2, #0xd90
0x01002ebc2c  e00319aa   mov      x0, x25
0x01002ebc30  94940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebc34  20010034   cbz      w0, #0x1002ebc58
0x01002ebc38  620800d0   adrp     x2, #0x1003f9000
0x01002ebc3c  42403691   add      x2, x2, #0xd90
0x01002ebc40  e0031aaa   mov      x0, x26
0x01002ebc44  8f940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebc48  80000034   cbz      w0, #0x1002ebc58
0x01002ebc4c  28008052   mov      w8, #1
0x01002ebc50  68560039   strb     w8, [x19, #0x15]
0x01002ebc54  68320039   strb     w8, [x19, #0xc]
0x01002ebc58  685a4039   ldrb     w8, [x19, #0x16]
0x01002ebc5c  1f050071   cmp      w8, #1
0x01002ebc60  61150054   b.ne     #0x1002ebf0c
0x01002ebc64  68564039   ldrb     w8, [x19, #0x15]
0x01002ebc68  c8000037   tbnz     w8, #0, #0x1002ebc80
0x01002ebc6c  020800f0   adrp     x2, #0x1003ee000
0x01002ebc70  42a03891   add      x2, x2, #0xe28
0x01002ebc74  e00314aa   mov      x0, x20
0x01002ebc78  ca920194   bl       #0x1003507a0   ; -> _objc_msgSend$getBoolAnswer:
0x01002ebc7c  60560039   strb     w0, [x19, #0x15]
0x01002ebc80  e00313aa   mov      x0, x19
0x01002ebc84  57900194   bl       #0x10034fde0   ; -> _objc_msgSend$copyBootArgs
0x01002ebc88  fb0300aa   mov      x27, x0
0x01002ebc8c  88080090   adrp     x8, #0x1003fb000
0x01002ebc90  000541f9   ldr      x0, [x8, #0x208]
0x01002ebc94  939a0194   bl       #0x1003526e0   ; -> _objc_msgSend$whitespaceCharacterSet
0x01002ebc98  fd031daa   mov      x29, x29
0x01002ebc9c  ec8c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebca0  f60300aa   mov      x22, x0
0x01002ebca4  fb0b00f9   str      x27, [sp, #0x10]
0x01002ebca8  e0031baa   mov      x0, x27
0x01002ebcac  e20316aa   mov      x2, x22
0x01002ebcb0  f48f0194   bl       #0x10034fc80   ; -> _objc_msgSend$componentsSeparatedByCharactersInSet:
0x01002ebcb4  fd031daa   mov      x29, x29
0x01002ebcb8  e58c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebcbc  fb0300aa   mov      x27, x0
0x01002ebcc0  e00316aa   mov      x0, x22
0x01002ebcc4  d28c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebcc8  601240f9   ldr      x0, [x19, #0x20]
0x01002ebccc  020800f0   adrp     x2, #0x1003ee000
0x01002ebcd0  42203991   add      x2, x2, #0xe48
0x01002ebcd4  13900194   bl       #0x10034fd20   ; -> _objc_msgSend$containsString:
0x01002ebcd8  80000034   cbz      w0, #0x1002ebce8
0x01002ebcdc  28008052   mov      w8, #1
0x01002ebce0  68560039   strb     w8, [x19, #0x15]
0x01002ebce4  683a0039   strb     w8, [x19, #0xe]
0x01002ebce8  f91700f9   str      x25, [sp, #0x28]
0x01002ebcec  68364039   ldrb     w8, [x19, #0xd]
0x01002ebcf0  1f050071   cmp      w8, #1
0x01002ebcf4  41000054   b.ne     #0x1002ebcfc
0x01002ebcf8  68560039   strb     w8, [x19, #0x15]
0x01002ebcfc  e0031caa   mov      x0, x28
0x01002ebd00  c359f497   bl       #0x10000240c   ; -> _isNSNumber
0x01002ebd04  fd031daa   mov      x29, x29
0x01002ebd08  d18c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebd0c  400100b4   cbz      x0, #0x1002ebd34
0x01002ebd10  f60300aa   mov      x22, x0
0x01002ebd14  e0031caa   mov      x0, x28
0x01002ebd18  6a8f0194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002ebd1c  f90300aa   mov      x25, x0
0x01002ebd20  e00316aa   mov      x0, x22
0x01002ebd24  ba8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebd28  79000034   cbz      w25, #0x1002ebd34
0x01002ebd2c  28008052   mov      w8, #1
0x01002ebd30  68560039   strb     w8, [x19, #0x15]
0x01002ebd34  f81300f9   str      x24, [sp, #0x20]
0x01002ebd38  020800f0   adrp     x2, #0x1003ee000
0x01002ebd3c  42202f91   add      x2, x2, #0xbc8
0x01002ebd40  e0031baa   mov      x0, x27
0x01002ebd44  ef8f0194   bl       #0x10034fd00   ; -> _objc_msgSend$containsObject:
0x01002ebd48  40000034   cbz      w0, #0x1002ebd50
0x01002ebd4c  7f560039   strb     wzr, [x19, #0x15]
0x01002ebd50  fb0700f9   str      x27, [sp, #8]
0x01002ebd54  f8031caa   mov      x24, x28
0x01002ebd58  88080090   adrp     x8, #0x1003fb000
0x01002ebd5c  001141f9   ldr      x0, [x8, #0x220]
0x01002ebd60  a0910194   bl       #0x1003503e0   ; -> _objc_msgSend$defaultManager
0x01002ebd64  fd031daa   mov      x29, x29
0x01002ebd68  b98c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebd6c  f60300aa   mov      x22, x0
0x01002ebd70  020800f0   adrp     x2, #0x1003ee000
0x01002ebd74  42a02e91   add      x2, x2, #0xba8
0x01002ebd78  42920194   bl       #0x100350680   ; -> _objc_msgSend$fileExistsAtPath:
0x01002ebd7c  f90300aa   mov      x25, x0
0x01002ebd80  e00316aa   mov      x0, x22
0x01002ebd84  a28c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebd88  59000034   cbz      w25, #0x1002ebd90
0x01002ebd8c  7f560039   strb     wzr, [x19, #0x15]
0x01002ebd90  fa0f00f9   str      x26, [sp, #0x18]
0x01002ebd94  88080090   adrp     x8, #0x1003fb000
0x01002ebd98  00c140f9   ldr      x0, [x8, #0x180]
0x01002ebd9c  5c8c0194   bl       #0x10034ef0c   ; -> _objc_alloc
0x01002ebda0  f60300aa   mov      x22, x0
0x01002ebda4  020800f0   adrp     x2, #0x1003ee000
0x01002ebda8  42a03991   add      x2, x2, #0xe68
0x01002ebdac  1d960194   bl       #0x100351620   ; -> _objc_msgSend$persistentDomainForName:
0x01002ebdb0  fd031daa   mov      x29, x29
0x01002ebdb4  a68c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebdb8  fb0300aa   mov      x27, x0
0x01002ebdbc  e00316aa   mov      x0, x22
0x01002ebdc0  938c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebdc4  280700d0   adrp     x8, #0x1003d1000
0x01002ebdc8  08412191   add      x8, x8, #0x850
0x01002ebdcc  190140f9   ldr      x25, [x8]
0x01002ebdd0  e0031baa   mov      x0, x27
0x01002ebdd4  e20319aa   mov      x2, x25
0x01002ebdd8  f2950194   bl       #0x1003515a0   ; -> _objc_msgSend$objectForKeyedSubscript:
0x01002ebddc  fd031daa   mov      x29, x29
0x01002ebde0  9b8c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebde4  f60300aa   mov      x22, x0
0x01002ebde8  8959f497   bl       #0x10000240c   ; -> _isNSNumber
0x01002ebdec  fd031daa   mov      x29, x29
0x01002ebdf0  978c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebdf4  800200b4   cbz      x0, #0x1002ebe44
0x01002ebdf8  fc0300aa   mov      x28, x0
0x01002ebdfc  e0031baa   mov      x0, x27
0x01002ebe00  e20319aa   mov      x2, x25
0x01002ebe04  e7950194   bl       #0x1003515a0   ; -> _objc_msgSend$objectForKeyedSubscript:
0x01002ebe08  fd031daa   mov      x29, x29
0x01002ebe0c  908c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebe10  f90300aa   mov      x25, x0
0x01002ebe14  2b8f0194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002ebe18  fa0300aa   mov      x26, x0
0x01002ebe1c  e00319aa   mov      x0, x25
0x01002ebe20  7b8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebe24  e0031caa   mov      x0, x28
0x01002ebe28  798c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebe2c  e00316aa   mov      x0, x22
0x01002ebe30  778c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebe34  f91740f9   ldr      x25, [sp, #0x28]
0x01002ebe38  da000034   cbz      w26, #0x1002ebe50
0x01002ebe3c  7f560039   strb     wzr, [x19, #0x15]
0x01002ebe40  04000014   b        #0x1002ebe50   ; -> -[DeviceType init]+0x788
0x01002ebe44  e00316aa   mov      x0, x22
0x01002ebe48  718c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebe4c  f91740f9   ldr      x25, [sp, #0x28]
0x01002ebe50  bcde0094   bl       #0x100323940   ; -> _is_virtual_machine
0x01002ebe54  fc0318aa   mov      x28, x24
0x01002ebe58  40040034   cbz      w0, #0x1002ebee0
0x01002ebe5c  000800f0   adrp     x0, #0x1003ee000
0x01002ebe60  00203291   add      x0, x0, #0xc88
0x01002ebe64  020800f0   adrp     x2, #0x1003ee000
0x01002ebe68  42203691   add      x2, x2, #0xd88
0x01002ebe6c  4d990194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebe70  fd031daa   mov      x29, x29
0x01002ebe74  768c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebe78  f90300aa   mov      x25, x0
0x01002ebe7c  030800f0   adrp     x3, #0x1003ee000
0x01002ebe80  63203a91   add      x3, x3, #0xe88
0x01002ebe84  e00313aa   mov      x0, x19
0x01002ebe88  e20319aa   mov      x2, x25
0x01002ebe8c  04008052   mov      w4, #0
0x01002ebe90  04900194   bl       #0x10034fea0   ; -> _objc_msgSend$copyDeviceTreeInt:key:defaultValue:
0x01002ebe94  f60300aa   mov      x22, x0
0x01002ebe98  e00319aa   mov      x0, x25
0x01002ebe9c  5c8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebea0  e00316aa   mov      x0, x22
0x01002ebea4  5a59f497   bl       #0x10000240c   ; -> _isNSNumber
0x01002ebea8  fd031daa   mov      x29, x29
0x01002ebeac  688c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebeb0  f81340f9   ldr      x24, [sp, #0x20]
0x01002ebeb4  200100b4   cbz      x0, #0x1002ebed8
0x01002ebeb8  f90300aa   mov      x25, x0
0x01002ebebc  e00316aa   mov      x0, x22
0x01002ebec0  008f0194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002ebec4  fa0300aa   mov      x26, x0
0x01002ebec8  e00319aa   mov      x0, x25
0x01002ebecc  508c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebed0  5a000034   cbz      w26, #0x1002ebed8
0x01002ebed4  7f560039   strb     wzr, [x19, #0x15]
0x01002ebed8  f91740f9   ldr      x25, [sp, #0x28]
0x01002ebedc  03000014   b        #0x1002ebee8   ; -> -[DeviceType init]+0x820
0x01002ebee0  160080d2   mov      x22, #0
0x01002ebee4  f81340f9   ldr      x24, [sp, #0x20]
0x01002ebee8  e00740f9   ldr      x0, [sp, #8]
0x01002ebeec  488c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebef0  e00b40f9   ldr      x0, [sp, #0x10]
0x01002ebef4  468c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebef8  e0031baa   mov      x0, x27
0x01002ebefc  448c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf00  e00316aa   mov      x0, x22
0x01002ebf04  428c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf08  fa0f40f9   ldr      x26, [sp, #0x18]
0x01002ebf0c  e00315aa   mov      x0, x21
0x01002ebf10  3f8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf14  e0031caa   mov      x0, x28
0x01002ebf18  3d8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf1c  e00319aa   mov      x0, x25
0x01002ebf20  3b8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf24  e0031aaa   mov      x0, x26
0x01002ebf28  398c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf2c  e00318aa   mov      x0, x24
0x01002ebf30  378c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf34  e00317aa   mov      x0, x23
0x01002ebf38  358c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf3c  e00314aa   mov      x0, x20
0x01002ebf40  338c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf44  e00313aa   mov      x0, x19
0x01002ebf48  fd7b49a9   ldp      x29, x30, [sp, #0x90]
0x01002ebf4c  f44f48a9   ldp      x20, x19, [sp, #0x80]
0x01002ebf50  f65747a9   ldp      x22, x21, [sp, #0x70]
0x01002ebf54  f85f46a9   ldp      x24, x23, [sp, #0x60]
0x01002ebf58  fa6745a9   ldp      x26, x25, [sp, #0x50]
0x01002ebf5c  fc6f44a9   ldp      x28, x27, [sp, #0x40]
0x01002ebf60  ff830291   add      sp, sp, #0xa0
0x01002ebf64  ff0f5fd6   retab    


; ==== -[DeviceType init] @ 0x1002eb6c8  section=__TEXT,__text
0x01002eb6c8  7f2303d5   pacibsp  
0x01002eb6cc  ff8302d1   sub      sp, sp, #0xa0
0x01002eb6d0  fc6f04a9   stp      x28, x27, [sp, #0x40]
0x01002eb6d4  fa6705a9   stp      x26, x25, [sp, #0x50]
0x01002eb6d8  f85f06a9   stp      x24, x23, [sp, #0x60]
0x01002eb6dc  f65707a9   stp      x22, x21, [sp, #0x70]
0x01002eb6e0  f44f08a9   stp      x20, x19, [sp, #0x80]
0x01002eb6e4  fd7b09a9   stp      x29, x30, [sp, #0x90]
0x01002eb6e8  fd430291   add      x29, sp, #0x90
0x01002eb6ec  680800d0   adrp     x8, #0x1003f9000
0x01002eb6f0  085546f9   ldr      x8, [x8, #0xca8]
0x01002eb6f4  e02303a9   stp      x0, x8, [sp, #0x30]
0x01002eb6f8  880800d0   adrp     x8, #0x1003fd000
0x01002eb6fc  019944f9   ldr      x1, [x8, #0x930]
0x01002eb700  e0c30091   add      x0, sp, #0x30
0x01002eb704  328e0194   bl       #0x10034efcc   ; -> _objc_msgSendSuper2
0x01002eb708  f30300aa   mov      x19, x0
0x01002eb70c  c04100b4   cbz      x0, #0x1002ebf44
0x01002eb710  280700d0   adrp     x8, #0x1003d1000
0x01002eb714  08a13191   add      x8, x8, #0xc68
0x01002eb718  140140f9   ldr      x20, [x8]
0x01002eb71c  e00314aa   mov      x0, x20
0x01002eb720  a88f0194   bl       #0x10034f5c0   ; -> _objc_msgSend$UTF8String
0x01002eb724  928e0194   bl       #0x10034f16c   ; -> _os_variant_allows_internal_security_policies
0x01002eb728  605a0039   strb     w0, [x19, #0x16]
0x01002eb72c  e00314aa   mov      x0, x20
0x01002eb730  a48f0194   bl       #0x10034f5c0   ; -> _objc_msgSend$UTF8String
0x01002eb734  928e0194   bl       #0x10034f17c   ; -> _os_variant_has_internal_diagnostics
0x01002eb738  60620039   strb     w0, [x19, #0x18]
0x01002eb73c  98080090   adrp     x24, #0x1003fb000
0x01002eb740  002340f9   ldr      x0, [x24, #0x40]
0x01002eb744  57940194   bl       #0x1003508a0   ; -> _objc_msgSend$getSharedInstance
0x01002eb748  fd031daa   mov      x29, x29
0x01002eb74c  408e0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb750  f40300aa   mov      x20, x0
0x01002eb754  020800d0   adrp     x2, #0x1003ed000
0x01002eb758  42a03291   add      x2, x2, #0xca8
0x01002eb75c  99910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb760  f50300aa   mov      x21, x0
0x01002eb764  475bf497   bl       #0x100002480   ; -> _isNSString
0x01002eb768  fd031daa   mov      x29, x29
0x01002eb76c  388e0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb770  681240f9   ldr      x8, [x19, #0x20]
0x01002eb774  601200f9   str      x0, [x19, #0x20]
0x01002eb778  e00308aa   mov      x0, x8
0x01002eb77c  248e0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb780  e00315aa   mov      x0, x21
0x01002eb784  228e0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb788  020800f0   adrp     x2, #0x1003ee000
0x01002eb78c  42a02f91   add      x2, x2, #0xbe8
0x01002eb790  e00314aa   mov      x0, x20
0x01002eb794  8b910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb798  f50300aa   mov      x21, x0
0x01002eb79c  395bf497   bl       #0x100002480   ; -> _isNSString
0x01002eb7a0  fd031daa   mov      x29, x29
0x01002eb7a4  2a8e0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb7a8  681a40f9   ldr      x8, [x19, #0x30]
0x01002eb7ac  601a00f9   str      x0, [x19, #0x30]
0x01002eb7b0  e00308aa   mov      x0, x8
0x01002eb7b4  168e0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb7b8  e00315aa   mov      x0, x21
0x01002eb7bc  148e0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb7c0  601240f9   ldr      x0, [x19, #0x20]
0x01002eb7c4  020800d0   adrp     x2, #0x1003ed000
0x01002eb7c8  42a03a91   add      x2, x2, #0xea8
0x01002eb7cc  5d940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb7d0  603e0039   strb     w0, [x19, #0xf]
0x01002eb7d4  601240f9   ldr      x0, [x19, #0x20]
0x01002eb7d8  020800f0   adrp     x2, #0x1003ee000
0x01002eb7dc  42203091   add      x2, x2, #0xc08
0x01002eb7e0  58940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb7e4  60420039   strb     w0, [x19, #0x10]
0x01002eb7e8  601240f9   ldr      x0, [x19, #0x20]
0x01002eb7ec  020800f0   adrp     x2, #0x1003ee000
0x01002eb7f0  42a01b91   add      x2, x2, #0x6e8
0x01002eb7f4  53940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb7f8  60460039   strb     w0, [x19, #0x11]
0x01002eb7fc  601240f9   ldr      x0, [x19, #0x20]
0x01002eb800  020800f0   adrp     x2, #0x1003ee000
0x01002eb804  42a03091   add      x2, x2, #0xc28
0x01002eb808  4e940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb80c  604a0039   strb     w0, [x19, #0x12]
0x01002eb810  601240f9   ldr      x0, [x19, #0x20]
0x01002eb814  020800f0   adrp     x2, #0x1003ee000
0x01002eb818  42203191   add      x2, x2, #0xc48
0x01002eb81c  49940194   bl       #0x100350940   ; -> _objc_msgSend$hasPrefix:
0x01002eb820  604e0039   strb     w0, [x19, #0x13]
0x01002eb824  601a40f9   ldr      x0, [x19, #0x30]
0x01002eb828  020800f0   adrp     x2, #0x1003ee000
0x01002eb82c  42a03191   add      x2, x2, #0xc68
0x01002eb830  4c940194   bl       #0x100350960   ; -> _objc_msgSend$hasSuffix:
0x01002eb834  60360039   strb     w0, [x19, #0xd]
0x01002eb838  020800d0   adrp     x2, #0x1003ed000
0x01002eb83c  42203a91   add      x2, x2, #0xe88
0x01002eb840  e00314aa   mov      x0, x20
0x01002eb844  5f910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb848  f50300aa   mov      x21, x0
0x01002eb84c  0d5bf497   bl       #0x100002480   ; -> _isNSString
0x01002eb850  fd031daa   mov      x29, x29
0x01002eb854  fe8d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb858  681640f9   ldr      x8, [x19, #0x28]
0x01002eb85c  601600f9   str      x0, [x19, #0x28]
0x01002eb860  e00308aa   mov      x0, x8
0x01002eb864  ea8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb868  e00315aa   mov      x0, x21
0x01002eb86c  e88d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb870  020800f0   adrp     x2, #0x1003ee000
0x01002eb874  42200091   add      x2, x2, #8
0x01002eb878  e00314aa   mov      x0, x20
0x01002eb87c  c9930194   bl       #0x1003507a0   ; -> _objc_msgSend$getBoolAnswer:
0x01002eb880  60520039   strb     w0, [x19, #0x14]
0x01002eb884  150800f0   adrp     x21, #0x1003ee000
0x01002eb888  b5223291   add      x21, x21, #0xc88
0x01002eb88c  020800f0   adrp     x2, #0x1003ee000
0x01002eb890  42a03291   add      x2, x2, #0xca8
0x01002eb894  e00315aa   mov      x0, x21
0x01002eb898  c29a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002eb89c  fd031daa   mov      x29, x29
0x01002eb8a0  eb8d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb8a4  f60300aa   mov      x22, x0
0x01002eb8a8  030800f0   adrp     x3, #0x1003ee000
0x01002eb8ac  63203391   add      x3, x3, #0xcc8
0x01002eb8b0  e00313aa   mov      x0, x19
0x01002eb8b4  e20316aa   mov      x2, x22
0x01002eb8b8  040080d2   mov      x4, #0
0x01002eb8bc  89910194   bl       #0x10034fee0   ; -> _objc_msgSend$copyDeviceTreeString:key:defaultValue:
0x01002eb8c0  f70300aa   mov      x23, x0
0x01002eb8c4  4f9b0194   bl       #0x100352600   ; -> _objc_msgSend$uppercaseString
0x01002eb8c8  fd031daa   mov      x29, x29
0x01002eb8cc  e08d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb8d0  681e40f9   ldr      x8, [x19, #0x38]
0x01002eb8d4  601e00f9   str      x0, [x19, #0x38]
0x01002eb8d8  e00308aa   mov      x0, x8
0x01002eb8dc  cc8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb8e0  e00317aa   mov      x0, x23
0x01002eb8e4  ca8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb8e8  e00316aa   mov      x0, x22
0x01002eb8ec  c88d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb8f0  020800f0   adrp     x2, #0x1003ee000
0x01002eb8f4  42a03391   add      x2, x2, #0xce8
0x01002eb8f8  e00315aa   mov      x0, x21
0x01002eb8fc  a99a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002eb900  fd031daa   mov      x29, x29
0x01002eb904  d28d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb908  f50300aa   mov      x21, x0
0x01002eb90c  030800f0   adrp     x3, #0x1003ee000
0x01002eb910  63203491   add      x3, x3, #0xd08
0x01002eb914  e00313aa   mov      x0, x19
0x01002eb918  e20315aa   mov      x2, x21
0x01002eb91c  04008052   mov      w4, #0
0x01002eb920  60910194   bl       #0x10034fea0   ; -> _objc_msgSend$copyDeviceTreeInt:key:defaultValue:
0x01002eb924  f60300aa   mov      x22, x0
0x01002eb928  66900194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002eb92c  60660039   strb     w0, [x19, #0x19]
0x01002eb930  e00316aa   mov      x0, x22
0x01002eb934  b68d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb938  e00315aa   mov      x0, x21
0x01002eb93c  b48d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb940  020800f0   adrp     x2, #0x1003ee000
0x01002eb944  42a03491   add      x2, x2, #0xd28
0x01002eb948  e00314aa   mov      x0, x20
0x01002eb94c  1d910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb950  f50300aa   mov      x21, x0
0x01002eb954  ae5af497   bl       #0x10000240c   ; -> _isNSNumber
0x01002eb958  fd031daa   mov      x29, x29
0x01002eb95c  bc8d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb960  f60300aa   mov      x22, x0
0x01002eb964  57900194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002eb968  605e0039   strb     w0, [x19, #0x17]
0x01002eb96c  e00316aa   mov      x0, x22
0x01002eb970  a78d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb974  e00315aa   mov      x0, x21
0x01002eb978  a58d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb97c  002340f9   ldr      x0, [x24, #0x40]
0x01002eb980  c8930194   bl       #0x1003508a0   ; -> _objc_msgSend$getSharedInstance
0x01002eb984  fd031daa   mov      x29, x29
0x01002eb988  b18d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb98c  f60300aa   mov      x22, x0
0x01002eb990  020800d0   adrp     x2, #0x1003ed000
0x01002eb994  42a00f91   add      x2, x2, #0x3e8
0x01002eb998  0a910194   bl       #0x10034fdc0   ; -> _objc_msgSend$copyAnswer:
0x01002eb99c  f70300aa   mov      x23, x0
0x01002eb9a0  9b5af497   bl       #0x10000240c   ; -> _isNSNumber
0x01002eb9a4  fd031daa   mov      x29, x29
0x01002eb9a8  a98d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eb9ac  f50300aa   mov      x21, x0
0x01002eb9b0  e00317aa   mov      x0, x23
0x01002eb9b4  968d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb9b8  e00316aa   mov      x0, x22
0x01002eb9bc  948d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002eb9c0  620800d0   adrp     x2, #0x1003f9000
0x01002eb9c4  42c03491   add      x2, x2, #0xd30
0x01002eb9c8  e00315aa   mov      x0, x21
0x01002eb9cc  2d950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eb9d0  60010037   tbnz     w0, #0, #0x1002eb9fc
0x01002eb9d4  620800d0   adrp     x2, #0x1003f9000
0x01002eb9d8  42203591   add      x2, x2, #0xd48
0x01002eb9dc  e00315aa   mov      x0, x21
0x01002eb9e0  28950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eb9e4  c0000037   tbnz     w0, #0, #0x1002eb9fc
0x01002eb9e8  620800d0   adrp     x2, #0x1003f9000
0x01002eb9ec  42803591   add      x2, x2, #0xd60
0x01002eb9f0  e00315aa   mov      x0, x21
0x01002eb9f4  23950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eb9f8  802b0036   tbz      w0, #0, #0x1002ebf68
0x01002eb9fc  08008052   mov      w8, #0
0x01002eba00  68260039   strb     w8, [x19, #9]
0x01002eba04  620800d0   adrp     x2, #0x1003f9000
0x01002eba08  42e03591   add      x2, x2, #0xd78
0x01002eba0c  e00315aa   mov      x0, x21
0x01002eba10  1c950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eba14  c0000037   tbnz     w0, #0, #0x1002eba2c
0x01002eba18  620800d0   adrp     x2, #0x1003f9000
0x01002eba1c  42203591   add      x2, x2, #0xd48
0x01002eba20  e00315aa   mov      x0, x21
0x01002eba24  17950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eba28  60000036   tbz      w0, #0, #0x1002eba34
0x01002eba2c  08008052   mov      w8, #0
0x01002eba30  06000014   b        #0x1002eba48   ; -> -[DeviceType init]+0x380
0x01002eba34  620800d0   adrp     x2, #0x1003f9000
0x01002eba38  42803591   add      x2, x2, #0xd60
0x01002eba3c  e00315aa   mov      x0, x21
0x01002eba40  10950194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002eba44  08000052   eor      w8, w0, #1
0x01002eba48  682a0039   strb     w8, [x19, #0xa]
0x01002eba4c  020800f0   adrp     x2, #0x1003ee000
0x01002eba50  42203591   add      x2, x2, #0xd48
0x01002eba54  e00314aa   mov      x0, x20
0x01002eba58  52930194   bl       #0x1003507a0   ; -> _objc_msgSend$getBoolAnswer:
0x01002eba5c  60220039   strb     w0, [x19, #8]
0x01002eba60  1a0800f0   adrp     x26, #0x1003ee000
0x01002eba64  5a233291   add      x26, x26, #0xc88
0x01002eba68  020800f0   adrp     x2, #0x1003ee000
0x01002eba6c  42a03391   add      x2, x2, #0xce8
0x01002eba70  e0031aaa   mov      x0, x26
0x01002eba74  4b9a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002eba78  fd031daa   mov      x29, x29
0x01002eba7c  748d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002eba80  f60300aa   mov      x22, x0
0x01002eba84  030800f0   adrp     x3, #0x1003ee000
0x01002eba88  63a03591   add      x3, x3, #0xd68
0x01002eba8c  e00313aa   mov      x0, x19
0x01002eba90  e20316aa   mov      x2, x22
0x01002eba94  04008052   mov      w4, #0
0x01002eba98  02910194   bl       #0x10034fea0   ; -> _objc_msgSend$copyDeviceTreeInt:key:defaultValue:
0x01002eba9c  fc0300aa   mov      x28, x0
0x01002ebaa0  e00316aa   mov      x0, x22
0x01002ebaa4  5a8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebaa8  1b0800f0   adrp     x27, #0x1003ee000
0x01002ebaac  7b233691   add      x27, x27, #0xd88
0x01002ebab0  e0031aaa   mov      x0, x26
0x01002ebab4  e2031baa   mov      x2, x27
0x01002ebab8  3a9a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebabc  fd031daa   mov      x29, x29
0x01002ebac0  638d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebac4  f60300aa   mov      x22, x0
0x01002ebac8  030800f0   adrp     x3, #0x1003ee000
0x01002ebacc  63a03691   add      x3, x3, #0xda8
0x01002ebad0  e00313aa   mov      x0, x19
0x01002ebad4  e20316aa   mov      x2, x22
0x01002ebad8  ea900194   bl       #0x10034fe80   ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x01002ebadc  f70300aa   mov      x23, x0
0x01002ebae0  e00316aa   mov      x0, x22
0x01002ebae4  4a8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebae8  e0031aaa   mov      x0, x26
0x01002ebaec  e2031baa   mov      x2, x27
0x01002ebaf0  2c9a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebaf4  fd031daa   mov      x29, x29
0x01002ebaf8  558d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebafc  f60300aa   mov      x22, x0
0x01002ebb00  030800f0   adrp     x3, #0x1003ee000
0x01002ebb04  63203791   add      x3, x3, #0xdc8
0x01002ebb08  e00313aa   mov      x0, x19
0x01002ebb0c  e20316aa   mov      x2, x22
0x01002ebb10  dc900194   bl       #0x10034fe80   ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x01002ebb14  f80300aa   mov      x24, x0
0x01002ebb18  e00316aa   mov      x0, x22
0x01002ebb1c  3c8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebb20  e0031aaa   mov      x0, x26
0x01002ebb24  e2031baa   mov      x2, x27
0x01002ebb28  1e9a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebb2c  fd031daa   mov      x29, x29
0x01002ebb30  478d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebb34  f60300aa   mov      x22, x0
0x01002ebb38  030800f0   adrp     x3, #0x1003ee000
0x01002ebb3c  63a03791   add      x3, x3, #0xde8
0x01002ebb40  e00313aa   mov      x0, x19
0x01002ebb44  e20316aa   mov      x2, x22
0x01002ebb48  ce900194   bl       #0x10034fe80   ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x01002ebb4c  f90300aa   mov      x25, x0
0x01002ebb50  e00316aa   mov      x0, x22
0x01002ebb54  2e8d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebb58  e0031aaa   mov      x0, x26
0x01002ebb5c  e2031baa   mov      x2, x27
0x01002ebb60  109a0194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebb64  fd031daa   mov      x29, x29
0x01002ebb68  398d0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebb6c  f60300aa   mov      x22, x0
0x01002ebb70  030800f0   adrp     x3, #0x1003ee000
0x01002ebb74  63203891   add      x3, x3, #0xe08
0x01002ebb78  e00313aa   mov      x0, x19
0x01002ebb7c  e20316aa   mov      x2, x22
0x01002ebb80  c0900194   bl       #0x10034fe80   ; -> _objc_msgSend$copyDeviceTreeInt:key:
0x01002ebb84  fa0300aa   mov      x26, x0
0x01002ebb88  e00316aa   mov      x0, x22
0x01002ebb8c  208d0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebb90  570600b4   cbz      x23, #0x1002ebc58
0x01002ebb94  380600b4   cbz      x24, #0x1002ebc58
0x01002ebb98  1a0600b4   cbz      x26, #0x1002ebc58
0x01002ebb9c  f90500b4   cbz      x25, #0x1002ebc58
0x01002ebba0  620800d0   adrp     x2, #0x1003f9000
0x01002ebba4  42403691   add      x2, x2, #0xd90
0x01002ebba8  e00317aa   mov      x0, x23
0x01002ebbac  b5940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebbb0  60020034   cbz      w0, #0x1002ebbfc
0x01002ebbb4  620800d0   adrp     x2, #0x1003f9000
0x01002ebbb8  42a03691   add      x2, x2, #0xda8
0x01002ebbbc  e00318aa   mov      x0, x24
0x01002ebbc0  b0940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebbc4  c0010034   cbz      w0, #0x1002ebbfc
0x01002ebbc8  620800d0   adrp     x2, #0x1003f9000
0x01002ebbcc  42403691   add      x2, x2, #0xd90
0x01002ebbd0  e00319aa   mov      x0, x25
0x01002ebbd4  ab940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebbd8  20010034   cbz      w0, #0x1002ebbfc
0x01002ebbdc  620800d0   adrp     x2, #0x1003f9000
0x01002ebbe0  42403691   add      x2, x2, #0xd90
0x01002ebbe4  e0031aaa   mov      x0, x26
0x01002ebbe8  a6940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebbec  80000034   cbz      w0, #0x1002ebbfc
0x01002ebbf0  28008052   mov      w8, #1
0x01002ebbf4  68560039   strb     w8, [x19, #0x15]
0x01002ebbf8  682e0039   strb     w8, [x19, #0xb]
0x01002ebbfc  620800d0   adrp     x2, #0x1003f9000
0x01002ebc00  42a03691   add      x2, x2, #0xda8
0x01002ebc04  e00317aa   mov      x0, x23
0x01002ebc08  9e940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebc0c  60020034   cbz      w0, #0x1002ebc58
0x01002ebc10  620800d0   adrp     x2, #0x1003f9000
0x01002ebc14  42a03691   add      x2, x2, #0xda8
0x01002ebc18  e00318aa   mov      x0, x24
0x01002ebc1c  99940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebc20  c0010034   cbz      w0, #0x1002ebc58
0x01002ebc24  620800d0   adrp     x2, #0x1003f9000
0x01002ebc28  42403691   add      x2, x2, #0xd90
0x01002ebc2c  e00319aa   mov      x0, x25
0x01002ebc30  94940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebc34  20010034   cbz      w0, #0x1002ebc58
0x01002ebc38  620800d0   adrp     x2, #0x1003f9000
0x01002ebc3c  42403691   add      x2, x2, #0xd90
0x01002ebc40  e0031aaa   mov      x0, x26
0x01002ebc44  8f940194   bl       #0x100350e80   ; -> _objc_msgSend$isEqualToNumber:
0x01002ebc48  80000034   cbz      w0, #0x1002ebc58
0x01002ebc4c  28008052   mov      w8, #1
0x01002ebc50  68560039   strb     w8, [x19, #0x15]
0x01002ebc54  68320039   strb     w8, [x19, #0xc]
0x01002ebc58  685a4039   ldrb     w8, [x19, #0x16]
0x01002ebc5c  1f050071   cmp      w8, #1
0x01002ebc60  61150054   b.ne     #0x1002ebf0c
0x01002ebc64  68564039   ldrb     w8, [x19, #0x15]
0x01002ebc68  c8000037   tbnz     w8, #0, #0x1002ebc80
0x01002ebc6c  020800f0   adrp     x2, #0x1003ee000
0x01002ebc70  42a03891   add      x2, x2, #0xe28
0x01002ebc74  e00314aa   mov      x0, x20
0x01002ebc78  ca920194   bl       #0x1003507a0   ; -> _objc_msgSend$getBoolAnswer:
0x01002ebc7c  60560039   strb     w0, [x19, #0x15]
0x01002ebc80  e00313aa   mov      x0, x19
0x01002ebc84  57900194   bl       #0x10034fde0   ; -> _objc_msgSend$copyBootArgs
0x01002ebc88  fb0300aa   mov      x27, x0
0x01002ebc8c  88080090   adrp     x8, #0x1003fb000
0x01002ebc90  000541f9   ldr      x0, [x8, #0x208]
0x01002ebc94  939a0194   bl       #0x1003526e0   ; -> _objc_msgSend$whitespaceCharacterSet
0x01002ebc98  fd031daa   mov      x29, x29
0x01002ebc9c  ec8c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebca0  f60300aa   mov      x22, x0
0x01002ebca4  fb0b00f9   str      x27, [sp, #0x10]
0x01002ebca8  e0031baa   mov      x0, x27
0x01002ebcac  e20316aa   mov      x2, x22
0x01002ebcb0  f48f0194   bl       #0x10034fc80   ; -> _objc_msgSend$componentsSeparatedByCharactersInSet:
0x01002ebcb4  fd031daa   mov      x29, x29
0x01002ebcb8  e58c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebcbc  fb0300aa   mov      x27, x0
0x01002ebcc0  e00316aa   mov      x0, x22
0x01002ebcc4  d28c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebcc8  601240f9   ldr      x0, [x19, #0x20]
0x01002ebccc  020800f0   adrp     x2, #0x1003ee000
0x01002ebcd0  42203991   add      x2, x2, #0xe48
0x01002ebcd4  13900194   bl       #0x10034fd20   ; -> _objc_msgSend$containsString:
0x01002ebcd8  80000034   cbz      w0, #0x1002ebce8
0x01002ebcdc  28008052   mov      w8, #1
0x01002ebce0  68560039   strb     w8, [x19, #0x15]
0x01002ebce4  683a0039   strb     w8, [x19, #0xe]
0x01002ebce8  f91700f9   str      x25, [sp, #0x28]
0x01002ebcec  68364039   ldrb     w8, [x19, #0xd]
0x01002ebcf0  1f050071   cmp      w8, #1
0x01002ebcf4  41000054   b.ne     #0x1002ebcfc
0x01002ebcf8  68560039   strb     w8, [x19, #0x15]
0x01002ebcfc  e0031caa   mov      x0, x28
0x01002ebd00  c359f497   bl       #0x10000240c   ; -> _isNSNumber
0x01002ebd04  fd031daa   mov      x29, x29
0x01002ebd08  d18c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebd0c  400100b4   cbz      x0, #0x1002ebd34
0x01002ebd10  f60300aa   mov      x22, x0
0x01002ebd14  e0031caa   mov      x0, x28
0x01002ebd18  6a8f0194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002ebd1c  f90300aa   mov      x25, x0
0x01002ebd20  e00316aa   mov      x0, x22
0x01002ebd24  ba8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebd28  79000034   cbz      w25, #0x1002ebd34
0x01002ebd2c  28008052   mov      w8, #1
0x01002ebd30  68560039   strb     w8, [x19, #0x15]
0x01002ebd34  f81300f9   str      x24, [sp, #0x20]
0x01002ebd38  020800f0   adrp     x2, #0x1003ee000
0x01002ebd3c  42202f91   add      x2, x2, #0xbc8
0x01002ebd40  e0031baa   mov      x0, x27
0x01002ebd44  ef8f0194   bl       #0x10034fd00   ; -> _objc_msgSend$containsObject:
0x01002ebd48  40000034   cbz      w0, #0x1002ebd50
0x01002ebd4c  7f560039   strb     wzr, [x19, #0x15]
0x01002ebd50  fb0700f9   str      x27, [sp, #8]
0x01002ebd54  f8031caa   mov      x24, x28
0x01002ebd58  88080090   adrp     x8, #0x1003fb000
0x01002ebd5c  001141f9   ldr      x0, [x8, #0x220]
0x01002ebd60  a0910194   bl       #0x1003503e0   ; -> _objc_msgSend$defaultManager
0x01002ebd64  fd031daa   mov      x29, x29
0x01002ebd68  b98c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebd6c  f60300aa   mov      x22, x0
0x01002ebd70  020800f0   adrp     x2, #0x1003ee000
0x01002ebd74  42a02e91   add      x2, x2, #0xba8
0x01002ebd78  42920194   bl       #0x100350680   ; -> _objc_msgSend$fileExistsAtPath:
0x01002ebd7c  f90300aa   mov      x25, x0
0x01002ebd80  e00316aa   mov      x0, x22
0x01002ebd84  a28c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebd88  59000034   cbz      w25, #0x1002ebd90
0x01002ebd8c  7f560039   strb     wzr, [x19, #0x15]
0x01002ebd90  fa0f00f9   str      x26, [sp, #0x18]
0x01002ebd94  88080090   adrp     x8, #0x1003fb000
0x01002ebd98  00c140f9   ldr      x0, [x8, #0x180]
0x01002ebd9c  5c8c0194   bl       #0x10034ef0c   ; -> _objc_alloc
0x01002ebda0  f60300aa   mov      x22, x0
0x01002ebda4  020800f0   adrp     x2, #0x1003ee000
0x01002ebda8  42a03991   add      x2, x2, #0xe68
0x01002ebdac  1d960194   bl       #0x100351620   ; -> _objc_msgSend$persistentDomainForName:
0x01002ebdb0  fd031daa   mov      x29, x29
0x01002ebdb4  a68c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebdb8  fb0300aa   mov      x27, x0
0x01002ebdbc  e00316aa   mov      x0, x22
0x01002ebdc0  938c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebdc4  280700d0   adrp     x8, #0x1003d1000
0x01002ebdc8  08412191   add      x8, x8, #0x850
0x01002ebdcc  190140f9   ldr      x25, [x8]
0x01002ebdd0  e0031baa   mov      x0, x27
0x01002ebdd4  e20319aa   mov      x2, x25
0x01002ebdd8  f2950194   bl       #0x1003515a0   ; -> _objc_msgSend$objectForKeyedSubscript:
0x01002ebddc  fd031daa   mov      x29, x29
0x01002ebde0  9b8c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebde4  f60300aa   mov      x22, x0
0x01002ebde8  8959f497   bl       #0x10000240c   ; -> _isNSNumber
0x01002ebdec  fd031daa   mov      x29, x29
0x01002ebdf0  978c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebdf4  800200b4   cbz      x0, #0x1002ebe44
0x01002ebdf8  fc0300aa   mov      x28, x0
0x01002ebdfc  e0031baa   mov      x0, x27
0x01002ebe00  e20319aa   mov      x2, x25
0x01002ebe04  e7950194   bl       #0x1003515a0   ; -> _objc_msgSend$objectForKeyedSubscript:
0x01002ebe08  fd031daa   mov      x29, x29
0x01002ebe0c  908c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebe10  f90300aa   mov      x25, x0
0x01002ebe14  2b8f0194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002ebe18  fa0300aa   mov      x26, x0
0x01002ebe1c  e00319aa   mov      x0, x25
0x01002ebe20  7b8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebe24  e0031caa   mov      x0, x28
0x01002ebe28  798c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebe2c  e00316aa   mov      x0, x22
0x01002ebe30  778c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebe34  f91740f9   ldr      x25, [sp, #0x28]
0x01002ebe38  da000034   cbz      w26, #0x1002ebe50
0x01002ebe3c  7f560039   strb     wzr, [x19, #0x15]
0x01002ebe40  04000014   b        #0x1002ebe50   ; -> -[DeviceType init]+0x788
0x01002ebe44  e00316aa   mov      x0, x22
0x01002ebe48  718c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebe4c  f91740f9   ldr      x25, [sp, #0x28]
0x01002ebe50  bcde0094   bl       #0x100323940   ; -> _is_virtual_machine
0x01002ebe54  fc0318aa   mov      x28, x24
0x01002ebe58  40040034   cbz      w0, #0x1002ebee0
0x01002ebe5c  000800f0   adrp     x0, #0x1003ee000
0x01002ebe60  00203291   add      x0, x0, #0xc88
0x01002ebe64  020800f0   adrp     x2, #0x1003ee000
0x01002ebe68  42203691   add      x2, x2, #0xd88
0x01002ebe6c  4d990194   bl       #0x1003523a0   ; -> _objc_msgSend$stringByAppendingString:
0x01002ebe70  fd031daa   mov      x29, x29
0x01002ebe74  768c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebe78  f90300aa   mov      x25, x0
0x01002ebe7c  030800f0   adrp     x3, #0x1003ee000
0x01002ebe80  63203a91   add      x3, x3, #0xe88
0x01002ebe84  e00313aa   mov      x0, x19
0x01002ebe88  e20319aa   mov      x2, x25
0x01002ebe8c  04008052   mov      w4, #0
0x01002ebe90  04900194   bl       #0x10034fea0   ; -> _objc_msgSend$copyDeviceTreeInt:key:defaultValue:
0x01002ebe94  f60300aa   mov      x22, x0
0x01002ebe98  e00319aa   mov      x0, x25
0x01002ebe9c  5c8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebea0  e00316aa   mov      x0, x22
0x01002ebea4  5a59f497   bl       #0x10000240c   ; -> _isNSNumber
0x01002ebea8  fd031daa   mov      x29, x29
0x01002ebeac  688c0194   bl       #0x10034f04c   ; -> _objc_retainAutoreleasedReturnValue
0x01002ebeb0  f81340f9   ldr      x24, [sp, #0x20]
0x01002ebeb4  200100b4   cbz      x0, #0x1002ebed8
0x01002ebeb8  f90300aa   mov      x25, x0
0x01002ebebc  e00316aa   mov      x0, x22
0x01002ebec0  008f0194   bl       #0x10034fac0   ; -> _objc_msgSend$boolValue
0x01002ebec4  fa0300aa   mov      x26, x0
0x01002ebec8  e00319aa   mov      x0, x25
0x01002ebecc  508c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebed0  5a000034   cbz      w26, #0x1002ebed8
0x01002ebed4  7f560039   strb     wzr, [x19, #0x15]
0x01002ebed8  f91740f9   ldr      x25, [sp, #0x28]
0x01002ebedc  03000014   b        #0x1002ebee8   ; -> -[DeviceType init]+0x820
0x01002ebee0  160080d2   mov      x22, #0
0x01002ebee4  f81340f9   ldr      x24, [sp, #0x20]
0x01002ebee8  e00740f9   ldr      x0, [sp, #8]
0x01002ebeec  488c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebef0  e00b40f9   ldr      x0, [sp, #0x10]
0x01002ebef4  468c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebef8  e0031baa   mov      x0, x27
0x01002ebefc  448c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf00  e00316aa   mov      x0, x22
0x01002ebf04  428c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf08  fa0f40f9   ldr      x26, [sp, #0x18]
0x01002ebf0c  e00315aa   mov      x0, x21
0x01002ebf10  3f8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf14  e0031caa   mov      x0, x28
0x01002ebf18  3d8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf1c  e00319aa   mov      x0, x25
0x01002ebf20  3b8c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf24  e0031aaa   mov      x0, x26
0x01002ebf28  398c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf2c  e00318aa   mov      x0, x24
0x01002ebf30  378c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf34  e00317aa   mov      x0, x23
0x01002ebf38  358c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf3c  e00314aa   mov      x0, x20
0x01002ebf40  338c0194   bl       #0x10034f00c   ; -> _objc_release
0x01002ebf44  e00313aa   mov      x0, x19
0x01002ebf48  fd7b49a9   ldp      x29, x30, [sp, #0x90]
0x01002ebf4c  f44f48a9   ldp      x20, x19, [sp, #0x80]
0x01002ebf50  f65747a9   ldp      x22, x21, [sp, #0x70]
0x01002ebf54  f85f46a9   ldp      x24, x23, [sp, #0x60]
0x01002ebf58  fa6745a9   ldp      x26, x25, [sp, #0x50]
0x01002ebf5c  fc6f44a9   ldp      x28, x27, [sp, #0x40]
0x01002ebf60  ff830291   add      sp, sp, #0xa0
0x01002ebf64  ff0f5fd6   retab    

