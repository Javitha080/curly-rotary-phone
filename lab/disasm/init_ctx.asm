0x100328af0: pacibsp  
0x100328af4: sub      sp, sp, #0x50
0x100328af8: stp      x24, x23, [sp, #0x10]
0x100328afc: stp      x22, x21, [sp, #0x20]
0x100328b00: stp      x20, x19, [sp, #0x30]
0x100328b04: stp      x29, x30, [sp, #0x40]
0x100328b08: add      x29, sp, #0x40
0x100328b0c: mov      x22, x3
0x100328b10: mov      x23, x2
0x100328b14: mov      x21, x0
0x100328b18: mov      x0, x2
0x100328b1c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x2c
0x100328b20: mov      x19, x0
0x100328b24: mov      x0, x22
0x100328b28: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x38
0x100328b2c: mov      x20, x0
0x100328b30: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x100328b34: ldr      x8, [x8, #0xcc8]  ; -> _OBJC_CLASS_$_MobileActivationDaemon+0x0
0x100328b38: stp      x21, x8, [sp]
0x100328b3c: adrp     x8, #0x1003fd000  ; page 0x1003fd000
0x100328b40: ldr      x1, [x8, #0x930]  ; -> c@"init"
0x100328b44: mov      x0, sp
0x100328b48: bl       #0x10034efcc  ; __merge_dict_cb.cold.1+0xe0c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x58
0x100328b4c: mov      x21, x0
0x100328b50: cbz      x0, #0x100328c14
0x100328b54: cbz      x19, #0x100328c08
0x100328b58: cbz      x20, #0x100328c08
0x100328b5c: add      x0, x21, #0x18
0x100328b60: mov      x1, x23
0x100328b64: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; -[MobileActivationDaemon initWithContext:Queue:]+0x74
0x100328b68: add      x0, x21, #0x30
0x100328b6c: mov      x1, x22
0x100328b70: bl       #0x10034f07c  ; __merge_dict_cb.cold.1+0xebc  ; -[MobileActivationDaemon initWithContext:Queue:]+0x80
0x100328b74: adrp     x0, #0x1003fb000  ; page 0x1003fb000
0x100328b78: ldr      x0, [x0, #0x4b8]  ; -> __mh_execute_header+0x1fe
0x100328b7c: mov      w1, #1
0x100328b80: bl       #0x10034ecec  ; __merge_dict_cb.cold.1+0xb2c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x90
0x100328b84: mov      x29, x29
0x100328b88: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x98
0x100328b8c: mov      x22, x0
0x100328b90: adrp     x0, #0x1003bf000  ; page 0x1003bf000
0x100328b94: add      x0, x0, #0xfd1  ; c@"com.apple.mobileactivationd.xpc.create"
0x100328b98: mov      x1, x22
0x100328b9c: bl       #0x10034ecfc  ; __merge_dict_cb.cold.1+0xb3c  ; -[MobileActivationDaemon initWithContext:Queue:]+0xac
0x100328ba0: ldr      x8, [x21, #0x38]
0x100328ba4: str      x0, [x21, #0x38]
0x100328ba8: mov      x0, x8
0x100328bac: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon initWithContext:Queue:]+0xbc
0x100328bb0: mov      x0, x22
0x100328bb4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon initWithContext:Queue:]+0xc4
0x100328bb8: ldr      x8, [x21, #0x38]
0x100328bbc: cbz      x8, #0x100328c08
0x100328bc0: mov      x0, #0
0x100328bc4: mov      w1, #1
0x100328bc8: bl       #0x10034ecec  ; __merge_dict_cb.cold.1+0xb2c  ; -[MobileActivationDaemon initWithContext:Queue:]+0xd8
0x100328bcc: mov      x29, x29
0x100328bd0: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; -[MobileActivationDaemon initWithContext:Queue:]+0xe0
0x100328bd4: mov      x22, x0
0x100328bd8: adrp     x0, #0x1003bf000  ; page 0x1003bf000
0x100328bdc: add      x0, x0, #0xff8  ; c@"com.apple.mobileactivationd.xpc.session"
0x100328be0: mov      x1, x22
0x100328be4: bl       #0x10034ecfc  ; __merge_dict_cb.cold.1+0xb3c  ; -[MobileActivationDaemon initWithContext:Queue:]+0xf4
0x100328be8: ldr      x8, [x21, #0x28]
0x100328bec: str      x0, [x21, #0x28]
0x100328bf0: mov      x0, x8
0x100328bf4: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x104
0x100328bf8: mov      x0, x22
0x100328bfc: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x10c
0x100328c00: ldr      x8, [x21, #0x28]
0x100328c04: cbnz     x8, #0x100328c14
0x100328c08: mov      x0, x21
0x100328c0c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x11c
0x100328c10: mov      x21, #0
0x100328c14: mov      x0, x20
0x100328c18: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x128
0x100328c1c: mov      x0, x19
0x100328c20: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; -[MobileActivationDaemon initWithContext:Queue:]+0x130
0x100328c24: mov      x0, x21
0x100328c28: ldp      x29, x30, [sp, #0x40]
0x100328c2c: ldp      x20, x19, [sp, #0x30]
0x100328c30: ldp      x22, x21, [sp, #0x20]
0x100328c34: ldp      x24, x23, [sp, #0x10]
0x100328c38: add      sp, sp, #0x50
0x100328c3c: retab    
0x100328c40: pacibsp  
0x100328c44: sub      sp, sp, #0x30
0x100328c48: stp      x20, x19, [sp, #0x10]
0x100328c4c: stp      x29, x30, [sp, #0x20]
0x100328c50: add      x29, sp, #0x20
0x100328c54: mov      x19, x0
0x100328c58: ldr      x0, [x0, #8]
0x100328c5c: cbz      x0, #0x100328c64
0x100328c60: bl       #0x100341278  ; _ZyNF2D9+0x0  ; -[MobileActivationDaemon dealloc]+0x20
0x100328c64: adrp     x8, #0x1003f9000  ; page 0x1003f9000
0x100328c68: ldr      x8, [x8, #0xcc8]  ; -> _OBJC_CLASS_$_MobileActivationDaemon+0x0
0x100328c6c: stp      x19, x8, [sp]
0x100328c70: adrp     x8, #0x1003fd000  ; page 0x1003fd000
0x100328c74: ldr      x1, [x8, #0x938]  ; -> c@"dealloc"
0x100328c78: mov      x0, sp
0x100328c7c: bl       #0x10034efcc  ; __merge_dict_cb.cold.1+0xe0c  ; -[MobileActivationDaemon dealloc]+0x3c
0x100328c80: ldp      x29, x30, [sp, #0x20]
0x100328c84: ldp      x20, x19, [sp, #0x10]
0x100328c88: add      sp, sp, #0x30
0x100328c8c: retab    