// function: _NAAB @ 100341500
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _NAAB(undefined8 param_1,undefined4 param_2)

{
  ulong uVar1;
  uint uVar2;
  undefined1 *local_80;
  undefined8 uStack_78;
  undefined4 local_60;
  undefined1 auStack_38 [8];
  uint local_30 [2];
  undefined1 *local_28;
  undefined4 local_20;
  long local_18;
  
  local_28 = (undefined1 *)&local_80;
  local_18 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  uVar1 = _DAT_100400ae0 - DAT_100400b38 ^ (ulong)auStack_38;
  DAT_100400b38 = uVar1 * 0xda48893d + -0xc9a8d9c5bfd365d;
  _DAT_100400ae0 = (uVar1 ^ 0xc9a8d9c5bfd365d) * 0xda48893d;
  local_80 = &LAB_1001f02ec;
  uVar2 = (int)&stack0xfffffffffffffff0 - 0x20;
  local_30[0] = ((uVar2 | 0x8056a045) + (uVar2 ^ 0xffffffff | 0x7fa95fba) ^ 0x23cb26a8) * 0x45f39ddb
                ^ 0x3df71611;
  uVar2 = ((int)_DAT_100400ae0 + (int)DAT_100400b38 ^ 0x5bfd365dU) * -0x25b776c3;
  uStack_78 = param_1;
  local_60 = param_2;
  (*(code *)(&PTR_LAB_1003e3fb0)
            [((uVar2 ^ (byte)(&DAT_1003a3b80)[(byte)(&DAT_1003a3a80)[(byte)uVar2] ^ 0xcc]) & 0xff) +
             0x78d])(local_30);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 == local_18) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(local_20);
}

