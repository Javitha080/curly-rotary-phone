// _getRecertInfoFromData @ 1003218d0


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

ID _getRecertInfoFromData(long param_1,undefined8 *param_2)

{
  code *pcVar1;
  ID IVar2;
  long lVar3;
  undefined8 uVar4;
  ulong unaff_x30;
  undefined8 local_70;
  cfstringStruct *local_68;
  ID IStack_60;
  long local_58;
  
  local_58 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  if (param_1 == 0) {
    uVar4 = _createMobileActivationError
                      ("getRecertInfoFromData",0xca,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xfffffffffffffffe,0,&cf_Invalidinput_);
    IVar2 = 0;
  }
  else {
    local_70 = 0;
    IVar2 = NSPropertyListSerialization::propertyListWithData_options_format_error_
                      ((ID)PTR__OBJC_CLASS___NSPropertyListSerialization_1003fb248,param_1,0,0,
                       &local_70);
    uVar4 = local_70;
    lVar3 = _isNSDictionary(IVar2);
    if (lVar3 == 0) {
      uVar4 = _createMobileActivationError
                        ("getRecertInfoFromData",0xd0,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xffffffffffffffff,uVar4,&cf_Failedtocreatedictionaryfromdata_);
    }
    else {
      IVar2 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar2,&cf_certify_me_info);
      lVar3 = _isNSDictionary();
      if (lVar3 != 0) {
        local_68 = &cf_certify_me;
        IStack_60 = IVar2;
        IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
                          ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&IStack_60,&local_68,1);
        goto joined_r0x000100321a18;
      }
      uVar4 = _createMobileActivationError
                        ("getRecertInfoFromData",0xd6,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xffffffffffffffff,0,&cf_XMLdataismissingcertify_me_info_);
    }
    IVar2 = 0;
  }
joined_r0x000100321a18:
  if ((param_2 != (undefined8 *)0x0) && (IVar2 == 0)) {
    _objc_retainAutorelease(uVar4);
    *param_2 = uVar4;
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_58) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100321b24);
    (*pcVar1)();
  }
  return IVar2;
}

