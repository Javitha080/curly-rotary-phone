# _copy_device_certificate  0x1002efd74..0x1002efdd8  (0x64 bytes, 25 insns)
0x1002efd74: pacibsp  
0x1002efd78: sub      sp, sp, #0x20
0x1002efd7c: stp      x29, x30, [sp, #0x10]
0x1002efd80: add      x29, sp, #0x10
0x1002efd84: mov      x6, x0
0x1002efd88: adrp     x8, #0x1003d1000
0x1002efd8c: add      x8, x8, #0x140
0x1002efd90: ldr      x0, [x8]
0x1002efd94: adrp     x8, #0x1003d1000
0x1002efd98: add      x8, x8, #0x148
0x1002efd9c: ldr      x1, [x8]
0x1002efda0: str      xzr, [sp, #8]
0x1002efda4: add      x4, sp, #8
0x1002efda8: mov      x2, #0
0x1002efdac: mov      x3, #0
0x1002efdb0: mov      x5, #0
0x1002efdb4: bl       #0x1002ef7a4  ; -> _copy_keys_and_certs
0x1002efdb8: ldr      x0, [sp, #8]
0x1002efdbc: ldp      x29, x30, [sp, #0x10]
0x1002efdc0: add      sp, sp, #0x20
0x1002efdc4: autibsp  
0x1002efdc8: eor      x16, x30, x30, lsl #1
0x1002efdcc: tbz      x16, #0x3e, #0x1002efdd4
0x1002efdd0: brk      #0xc471
0x1002efdd4: b        #0x10034f03c  ; -> IMPORT _objc_retainAutoreleaseReturnValue

# --- string refs ---

# --- calls ---
0x1002efdb4 bl _copy_keys_and_certs
0x1002efdd4 b IMPORT _objc_retainAutoreleaseReturnValue
