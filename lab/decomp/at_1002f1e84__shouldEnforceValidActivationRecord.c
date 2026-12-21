// function: _shouldEnforceValidActivationRecord @ 1002f1e84
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

ID _shouldEnforceValidActivationRecord(undefined8 param_1)

{
  ID self;
  undefined8 uVar1;
  ID IVar2;
  ulong uVar3;
  
  self = _overrideEnforceValidActivationRecordValue();
  uVar1 = _data_ark_copy(param_1,0,&cf_EnforceValidActivationRecord);
  IVar2 = _isNSNumber(uVar1);
  IVar2 = objc_stub::boolValue(IVar2);
  uVar3 = _is_internal_build(0);
  if (((uVar3 & 1) == 0) && ((IVar2 & 1) == 0)) {
    uVar3 = _device_supports_ucrt_enforcement();
    if ((uVar3 & 1) != 0) {
LAB_1002f1f2c:
      IVar2 = _platform_supports_automatic_deactivation();
      goto joined_r0x0001002f1f20;
    }
  }
  else if ((uVar3 & 1) == 0) goto LAB_1002f1f2c;
  IVar2 = 0;
joined_r0x0001002f1f20:
  if (self != 0) {
    IVar2 = objc_stub::boolValue(self);
  }
  return IVar2;
}

