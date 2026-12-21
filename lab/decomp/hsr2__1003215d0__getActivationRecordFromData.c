// function: _getActivationRecordFromData @ 1003215d0
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

ID _getActivationRecordFromData(undefined8 param_1,undefined8 *param_2)

{
  ID IVar1;
  long lVar2;
  ID IVar3;
  undefined8 uVar4;
  cfstringStruct *pcVar5;
  undefined8 local_48;
  
  local_48 = 0;
  IVar1 = NSPropertyListSerialization::propertyListWithData_options_format_error_
                    ((ID)PTR__OBJC_CLASS___NSPropertyListSerialization_1003fb248,param_1,0,0,
                     &local_48);
  uVar4 = local_48;
  lVar2 = _isNSDictionary(IVar1);
  if (lVar2 == 0) {
    IVar1 = 0;
    goto joined_r0x00010032181c;
  }
  IVar3 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar1,&cf_AccountToken);
  if (((IVar3 != 0) &&
      (IVar3 = NSPropertyListSerialization::objectForKeyedSubscript_
                         (IVar1,&cf_AccountTokenSignature), IVar3 != 0)) &&
     (IVar3 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar1,&cf_DeviceCertificate),
     IVar3 != 0)) goto joined_r0x00010032181c;
  pcVar5 = &cf_device_activation;
  IVar3 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar1,&cf_device_activation);
  if (IVar3 == 0) {
    pcVar5 = &cf_iphone_activation;
    IVar3 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar1,&cf_iphone_activation);
    if (IVar3 != 0) goto LAB_100321748;
    IVar1 = 0;
  }
  else {
LAB_100321748:
    IVar1 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar1,pcVar5);
  }
  lVar2 = _isNSDictionary(IVar1);
  if (lVar2 == 0) {
    uVar4 = _createMobileActivationError
                      ("getActivationRecordFromData",0xac,&cf_com_apple_MobileActivation_ErrorDomain
                       ,0xffffffffffffffff,0,&cf_Inputdataismissingactivationticket_);
    IVar1 = 0;
  }
  else {
    IVar1 = objc_stub::objectForKeyedSubscript_(IVar1,&cf_activation_record);
    lVar2 = _isNSDictionary(IVar1);
    if (lVar2 == 0) {
      uVar4 = _createMobileActivationError
                        ("getActivationRecordFromData",0xb2,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Inputdataismissingactivationrecord_);
      IVar1 = 0;
    }
  }
joined_r0x00010032181c:
  if ((param_2 != (undefined8 *)0x0) && (IVar1 == 0)) {
    _objc_retainAutorelease(uVar4);
    *param_2 = uVar4;
  }
  return IVar1;
}

