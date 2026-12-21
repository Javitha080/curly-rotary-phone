0x1000020e0: pacibsp  
0x1000020e4: sub      sp, sp, #0xa0
0x1000020e8: stp      x22, x21, [sp, #0x70]
0x1000020ec: stp      x20, x19, [sp, #0x80]
0x1000020f0: stp      x29, x30, [sp, #0x90]
0x1000020f4: add      x29, sp, #0x90
0x1000020f8: mov      x21, x2
0x1000020fc: mov      x20, x1
0x100002100: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_copy+0x20
0x100002104: mov      x19, x0
0x100002108: mov      x0, x20
0x10000210c: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_copy+0x2c
0x100002110: mov      x20, x0
0x100002114: mov      x0, x21
0x100002118: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_copy+0x38
0x10000211c: mov      x21, x0
0x100002120: add      x8, sp, #0x40
0x100002124: stp      xzr, x8, [sp, #0x40]
0x100002128: adrp     x9, #0x100353000  ; page 0x100353000
0x10000212c: ldr      d0, [x9, #0x8c8]
0x100002130: str      d0, [sp, #0x50]
0x100002134: add      x9, x8, #0x18
0x100002138: adrp     x16, #0x1002e1000  ; page 0x1002e1000
0x10000213c: add      x16, x16, #0xcc0  ; ___Block_byref_object_copy_+0x0
0x100002140: pacia    x16, x9
0x100002144: str      x16, [sp, #0x58]
0x100002148: add      x8, x8, #0x20
0x10000214c: adrp     x16, #0x100006000  ; page 0x100006000
0x100002150: add      x16, x16, #0x528  ; ___Block_byref_object_dispose_+0x0
0x100002154: pacia    x16, x8
0x100002158: stp      x16, xzr, [sp, #0x60]
0x10000215c: cbz      x19, #0x100002220
0x100002160: mov      x0, x19
0x100002164: bl       #0x100351780  ; objc_msgSend$queue  ; _data_ark_copy+0x84
0x100002168: mov      x29, x29
0x10000216c: bl       #0x10034f04c  ; __merge_dict_cb.cold.1+0xe8c  ; _data_ark_copy+0x8c
0x100002170: mov      x22, x0
0x100002174: mov      x8, sp
0x100002178: adrp     x16, #0x1003fb000  ; page 0x1003fb000
0x10000217c: ldr      x16, [x16, #0x498]  ; -> __mh_execute_header+0x1fa
0x100002180: mov      x17, x8
0x100002184: movk     x17, #0x6ae1, lsl #48
0x100002188: pacda    x16, x17
0x10000218c: str      x16, [sp]
0x100002190: adrp     x9, #0x100353000  ; page 0x100353000
0x100002194: ldr      d0, [x9, #0x8a0]
0x100002198: str      d0, [sp, #8]
0x10000219c: add      x8, x8, #0x10
0x1000021a0: adrp     x16, #0x100001000  ; page 0x100001000
0x1000021a4: add      x16, x16, #0x948  ; ___data_ark_copy_block_invoke+0x0
0x1000021a8: pacia    x16, x8
0x1000021ac: adrp     x8, #0x1003d0000  ; page 0x1003d0000
0x1000021b0: add      x8, x8, #0x210  ; ___block_descriptor_64_e8_32s40s48s56r_e5_v8?0l+0x0
0x1000021b4: stp      x16, x8, [sp, #0x10]
0x1000021b8: mov      x0, x19
0x1000021bc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_copy+0xdc
0x1000021c0: str      x0, [sp, #0x20]
0x1000021c4: mov      x0, x21
0x1000021c8: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_copy+0xe8
0x1000021cc: str      x0, [sp, #0x28]
0x1000021d0: mov      x0, x20
0x1000021d4: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_copy+0xf4
0x1000021d8: add      x8, sp, #0x40
0x1000021dc: stp      x0, x8, [sp, #0x30]
0x1000021e0: mov      x1, sp
0x1000021e4: mov      x0, x22
0x1000021e8: bl       #0x10034ed4c  ; __merge_dict_cb.cold.1+0xb8c  ; _data_ark_copy+0x108
0x1000021ec: mov      x0, x22
0x1000021f0: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_copy+0x110
0x1000021f4: ldr      x8, [sp, #0x48]
0x1000021f8: ldr      x0, [x8, #0x28]
0x1000021fc: bl       #0x10034f01c  ; __merge_dict_cb.cold.1+0xe5c  ; _data_ark_copy+0x11c
0x100002200: mov      x22, x0
0x100002204: ldr      x0, [sp, #0x30]
0x100002208: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_copy+0x128
0x10000220c: ldr      x0, [sp, #0x28]
0x100002210: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_copy+0x130
0x100002214: ldr      x0, [sp, #0x20]
0x100002218: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_copy+0x138
0x10000221c: b        #0x100002224
0x100002220: mov      x22, #0
0x100002224: add      x0, sp, #0x40
0x100002228: mov      w1, #8
0x10000222c: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _data_ark_copy+0x14c
0x100002230: ldr      x0, [sp, #0x68]
0x100002234: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_copy+0x154
0x100002238: mov      x0, x21
0x10000223c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_copy+0x15c
0x100002240: mov      x0, x20
0x100002244: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_copy+0x164
0x100002248: mov      x0, x19
0x10000224c: bl       #0x10034f00c  ; __merge_dict_cb.cold.1+0xe4c  ; _data_ark_copy+0x16c
0x100002250: mov      x0, x22
0x100002254: ldp      x29, x30, [sp, #0x90]
0x100002258: ldp      x20, x19, [sp, #0x80]
0x10000225c: ldp      x22, x21, [sp, #0x70]
0x100002260: add      sp, sp, #0xa0
0x100002264: autibsp  
0x100002268: eor      x16, x30, x30, lsl #1
0x10000226c: tbz      x16, #0x3e, #0x100002274
0x100002270: brk      #0xc471
0x100002274: b        #0x10034ef5c
0x100002278: mov      x19, x0
0x10000227c: add      x0, sp, #0x40
0x100002280: mov      w1, #8
0x100002284: bl       #0x10034e75c  ; __merge_dict_cb.cold.1+0x59c  ; _data_ark_copy+0x1a4
0x100002288: mov      x0, x19
0x10000228c: bl       #0x10034e7cc  ; __merge_dict_cb.cold.1+0x60c  ; _data_ark_copy+0x1ac