// function: _overrideEnforceValidActivationRecordValue @ 1002f1f60
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _overrideEnforceValidActivationRecordValue(void)

{
  code *pcVar1;
  int iVar2;
  ID IVar3;
  undefined8 uVar4;
  ulong unaff_x30;
  
  iVar2 = _is_internal_build();
  if (iVar2 == 0) {
    uVar4 = 0;
  }
  else {
    IVar3 = _objc_alloc(PTR__OBJC_CLASS___NSUserDefaults_1003fb180);
    IVar3 = NSUserDefaults::persistentDomainForName_(IVar3,&cf_com_apple_mobileactivationd);
    IVar3 = NSUserDefaults::objectForKeyedSubscript_
                      (IVar3,&cf_EnforceValidActivationRecordOverrideValue);
    uVar4 = _isNSNumber(IVar3);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1002f2018);
    (*pcVar1)();
  }
  return uVar4;
}

