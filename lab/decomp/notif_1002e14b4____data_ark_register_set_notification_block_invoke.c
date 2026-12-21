// function: ___data_ark_register_set_notification_block_invoke @ 1002e14b4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

long ___data_ark_register_set_notification_block_invoke(long param_1)

{
  code *pcVar1;
  undefined1 uVar2;
  ID IVar3;
  long lVar4;
  ulong unaff_x30;
  
  lVar4 = param_1;
  if ((*(byte *)(param_1 + 0x48) >> 3 & 1) != 0) {
    IVar3 = objc_stub::change_notifications(*(ID *)(param_1 + 0x20));
    uVar2 = __register_notification
                      (IVar3,*(undefined8 *)(param_1 + 0x28),*(undefined8 *)(param_1 + 0x30),
                       *(undefined8 *)(param_1 + 0x38));
    *(undefined1 *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18) = uVar2;
    lVar4 = 0;
  }
  if ((*(byte *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18) & 1) == 0) {
    if ((*(byte *)(param_1 + 0x48) >> 1 & 1) != 0) {
      IVar3 = objc_stub::set_notifications(*(ID *)(param_1 + 0x20));
      uVar2 = __register_notification
                        (IVar3,*(undefined8 *)(param_1 + 0x28),*(undefined8 *)(param_1 + 0x30),
                         *(undefined8 *)(param_1 + 0x38));
      *(undefined1 *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18) = uVar2;
      lVar4 = 0;
      if ((*(byte *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18) & 1) != 0) {
        return 0;
      }
    }
    if ((*(byte *)(param_1 + 0x48) >> 2 & 1) != 0) {
      IVar3 = objc_stub::remove_notifications(*(ID *)(param_1 + 0x20));
      uVar2 = __register_notification
                        (IVar3,*(undefined8 *)(param_1 + 0x28),*(undefined8 *)(param_1 + 0x30),
                         *(undefined8 *)(param_1 + 0x38));
      *(undefined1 *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18) = uVar2;
      if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) == 0) {
        return 0;
      }
                    /* WARNING: Does not return */
      pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1002e15bc);
      (*pcVar1)();
    }
  }
  return lVar4;
}

