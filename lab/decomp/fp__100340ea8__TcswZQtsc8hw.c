// function: _TcswZQtsc8hw @ 100340ea8
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void _TcswZQtsc8hw(undefined8 param_1,undefined8 param_2,undefined8 param_3)

{
  uint uVar1;
  undefined1 *local_80;
  undefined8 uStack_78;
  undefined8 local_70;
  undefined8 uStack_68;
  undefined1 auStack_38 [8];
  uint local_30 [2];
  undefined1 *local_28;
  undefined4 local_20;
  long local_18;
  
  local_28 = (undefined1 *)&local_80;
  local_18 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  _DAT_100400ae0 = DAT_100400b28 ^ (ulong)auStack_38 ^ _DAT_100400ae0;
  DAT_100400b28 = _DAT_100400ae0 * 0xda48893d ^ 0xc9a8d9c5bfd365d;
  _DAT_100400ae0 = (_DAT_100400ae0 ^ 0xc9a8d9c5bfd365d) * 0xda48893d;
  local_80 = &LAB_1001ef998;
  local_30[0] = ((int)&stack0xfffffffffffffff0 - 0x20U ^ 0xa39d86ec) * 0x45f39ddb ^ 0x3df71611;
  uVar1 = ((int)_DAT_100400ae0 - (int)DAT_100400b28 ^ 0x5bfd365dU) * -0x25b776c3;
  uStack_78 = param_1;
  local_70 = param_2;
  uStack_68 = param_3;
  (*(code *)(&PTR_LAB_1003e3fb0)
            [((uVar1 ^ (byte)(&DAT_1003a3580)[(byte)(&DAT_1003a3480)[(byte)uVar1] ^ 0x72]) & 0xff) +
             0x718])(local_30);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 == local_18) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(local_20);
}

