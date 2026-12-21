// function: _store_activation_record @ 1002fec44
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 _store_activation_record(undefined8 param_1,undefined8 *param_2)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ulong uVar4;
  undefined8 uVar5;
  undefined8 in_x6;
  undefined8 in_x7;
  undefined8 uVar6;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined **ppuStack_60;
  long local_58;
  
  local_58 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  IVar1 = _copy_activation_records_directory_path();
  if (IVar1 == 0) {
    uVar5 = _createMobileActivationError
                      ("store_activation_record",0x142,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xffffffffffffffff,0,&cf_Failedtoretrieveactivationrecordspath_);
  }
  else {
    IVar2 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
    local_68 = *(undefined8 *)PTR__NSFilePosixPermissions_1003fb1d0;
    ppuStack_60 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9e08;
    IVar3 = NSDictionary::dictionaryWithObjects_forKeys_count_
                      ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&ppuStack_60,&local_68,1);
    local_70 = 0;
    IVar2 = NSFileManager::createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                      (IVar2,IVar1,1,IVar3,&local_70);
    uVar5 = local_70;
    if ((IVar2 & 1) == 0) {
      uVar5 = _createMobileActivationError
                        ("store_activation_record",0x148,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xffffffffffffffff,local_70,&cf_Failedtocreate___,in_x6,in_x7,IVar1);
    }
    else {
      IVar1 = objc_stub::stringByAppendingPathComponent_(IVar1,&cf_activation_record_plist);
      IVar2 = NSMutableDictionary::dictionaryWithDictionary_
                        ((ID)PTR__OBJC_CLASS___NSMutableDictionary_1003fb160,param_1);
      IVar3 = NSNumber::numberWithUnsignedChar_((ID)PTR__OBJC_CLASS___NSNumber_1003fb240,2);
      NSMutableDictionary::setObject_forKeyedSubscript_(IVar2,IVar3,&cf_LDActivationVersion);
      local_78 = uVar5;
      uVar4 = _store_dict(IVar1,IVar2,&local_78);
      if ((uVar4 & 1) != 0) {
        uVar6 = 1;
        goto LAB_1002fee70;
      }
      uVar5 = _createMobileActivationError
                        ("store_activation_record",0x152,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xffffffffffffffff,local_78,&cf_Failedtowriteactivationrecordto___,in_x6,
                         in_x7,IVar1);
    }
  }
  _objc_retainAutorelease(uVar5);
  uVar6 = 0;
  *param_2 = uVar5;
LAB_1002fee70:
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_58) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return uVar6;
}

