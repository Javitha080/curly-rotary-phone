// function: _ewFHQ @ 10034112c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _ewFHQ(undefined8 param_1)

{
  uint uVar1;
  ulong uVar2;
  undefined *local_80;
  undefined8 uStack_78;
  undefined1 auStack_38 [8];
  uint local_30 [2];
  undefined1 *local_28;
  undefined4 local_20;
  long local_18;
  
  local_28 = (undefined1 *)&local_80;
  local_18 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  uVar2 = _DAT_100400ae0 + DAT_100400b60 ^ (ulong)auStack_38;
  DAT_100400b60 = uVar2 * 0xda48893d + 0xc9a8d9c5bfd365d;
  _DAT_100400ae0 = (uVar2 ^ 0xc9a8d9c5bfd365d) * 0xda48893d;
  local_80 = &DAT_1001f0010;
  uVar1 = (int)&stack0xfffffffffffffff0 - 0x20U ^ 0x80661080;
  local_30[0] = (((uVar1 << 1 | 0xb04734c8) - uVar1) + 0x27dc659c ^ 0xfbd80c08) * 0x45f39ddb ^
                0x3df71611;
  uVar1 = ((int)_DAT_100400ae0 - (int)DAT_100400b60 ^ 0x5bfd365dU) * -0x25b776c3;
  uStack_78 = param_1;
  (*(code *)(&PTR_LAB_1003e3fb0)
            [((uVar1 ^ (byte)(&DAT_1003a3780)[(byte)(&DAT_1003a3680)[(byte)uVar1] ^ 0x43]) & 0xff) +
             0x6ca])(local_30);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 == local_18) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(local_20);
}

