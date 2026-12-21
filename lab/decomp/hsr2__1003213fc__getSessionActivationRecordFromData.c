// function: _getSessionActivationRecordFromData @ 1003213fc
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

ID _getSessionActivationRecordFromData(long param_1,undefined8 *param_2)

{
  ID IVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 local_58;
  
  if (param_1 == 0) {
    uVar3 = _createMobileActivationError
                      ("getSessionActivationRecordFromData",0x76,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                       &cf_Invalidinput_);
    IVar1 = 0;
  }
  else {
    local_58 = 0;
    IVar1 = NSPropertyListSerialization::propertyListWithData_options_format_error_
                      ((ID)PTR__OBJC_CLASS___NSPropertyListSerialization_1003fb248,param_1,0,0,
                       &local_58);
    uVar3 = local_58;
    lVar2 = _isNSDictionary(IVar1);
    if (lVar2 != 0) {
      IVar1 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar1,&cf_ActivationRecord);
      lVar2 = _isNSDictionary();
      if (lVar2 != 0) goto joined_r0x000100321520;
      uVar3 = _createMobileActivationError
                        ("getSessionActivationRecordFromData",0x81,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Inputdataismissingactivationrecord_);
    }
    IVar1 = 0;
  }
joined_r0x000100321520:
  if ((param_2 != (undefined8 *)0x0) && (IVar1 == 0)) {
    _objc_retainAutorelease(uVar3);
    *param_2 = uVar3;
  }
  return IVar1;
}

