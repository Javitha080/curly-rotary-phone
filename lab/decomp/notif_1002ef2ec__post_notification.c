// function: _post_notification @ 1002ef2ec
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 _post_notification(long param_1)

{
  code *pcVar1;
  undefined8 uVar2;
  ulong unaff_x30;
  
  if (param_1 == 0) {
    return 0;
  }
  uVar2 = _CFNotificationCenterGetDarwinNotifyCenter();
  _CFNotificationCenterPostNotification(uVar2,param_1,param_1,0,1);
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1002ef33c);
    (*pcVar1)();
  }
  return 0;
}

