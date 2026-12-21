// function: _shouldEnforceValidUCRT @ 1002f201c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

ID _shouldEnforceValidUCRT(undefined8 param_1)

{
  int iVar1;
  ID self;
  undefined8 uVar2;
  ID IVar3;
  ulong uVar4;
  
  self = _overrideEnforceValidActivationRecordValue();
  uVar2 = _data_ark_copy(param_1,0,&cf_EnforceValidActivationRecord);
  IVar3 = _isNSNumber(uVar2);
  IVar3 = objc_stub::boolValue(IVar3);
  uVar4 = _is_internal_build(0);
  if ((((uVar4 & 1) == 0) && ((IVar3 & 1) == 0)) &&
     (iVar1 = _device_supports_ucrt_enforcement(), iVar1 == 0)) {
    IVar3 = 0;
  }
  else {
    IVar3 = _platform_supports_automatic_deactivation();
  }
  if (self != 0) {
    IVar3 = objc_stub::boolValue(self);
  }
  return IVar3;
}

