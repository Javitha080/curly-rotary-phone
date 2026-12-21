// function: _mbdz5ztWyQD @ 100340d54
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _mbdz5ztWyQD(undefined8 param_1,undefined8 param_2,undefined4 param_3,undefined8 param_4,
                 undefined4 param_5)

{
  uint uVar1;
  undefined1 *local_80;
  undefined8 uStack_78;
  undefined8 local_70;
  undefined8 uStack_68;
  undefined4 local_60;
  undefined4 uStack_5c;
  undefined1 auStack_38 [8];
  uint local_30 [2];
  undefined1 *local_28;
  undefined4 local_20;
  long local_18;
  
  local_28 = (undefined1 *)&local_80;
  local_18 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  _DAT_100400ae0 = DAT_100400b00 ^ (ulong)auStack_38 ^ _DAT_100400ae0;
  DAT_100400b00 = _DAT_100400ae0 * 0xda48893d + 0xc9a8d9c5bfd365d;
  _DAT_100400ae0 = (_DAT_100400ae0 ^ 0xc9a8d9c5bfd365d) * 0xda48893d;
  local_80 = &LAB_1001efe74;
  uVar1 = (int)&stack0xfffffffffffffff0 - 0x20;
  local_30[0] = ((0x682fdc09 - (uVar1 | 0x682fdc09)) + (uVar1 | 0x97d023f6) ^ 0x344da51a) *
                0x45f39ddb ^ 0x3df71611;
  uVar1 = ((int)_DAT_100400ae0 - (int)DAT_100400b00 ^ 0x5bfd365dU) * -0x25b776c3;
  uStack_78 = param_1;
  local_70 = param_2;
  uStack_68 = param_4;
  local_60 = param_3;
  uStack_5c = param_5;
  (*(code *)(&PTR_LAB_1003e3fb0)
            [((uVar1 ^ (byte)(&DAT_1003a3980)[(byte)(&DAT_1003a3880)[(byte)uVar1] ^ 0x11]) & 0xff) +
             0x70b])(local_30);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 == local_18) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(local_20);
}

