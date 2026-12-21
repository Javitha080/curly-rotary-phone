// function: _extract_account_token @ 100323e34
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

ID _extract_account_token(ID param_1,undefined8 *param_2)

{
  code *pcVar1;
  long lVar2;
  ID IVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  cfstringStruct *pcVar6;
  ulong unaff_x30;
  undefined8 local_48;
  
  lVar2 = _isNSDictionary();
  if (lVar2 == 0) {
    pcVar6 = &cf_Invalidinput_;
    uVar4 = 0x25;
    uVar5 = 0xfffffffffffffffe;
  }
  else {
    IVar3 = objc_stub::objectForKeyedSubscript_(param_1,&cf_AccountToken);
    lVar2 = _isNSData(IVar3);
    if (lVar2 != 0) {
      local_48 = 0;
      IVar3 = NSPropertyListSerialization::propertyListWithData_options_format_error_
                        ((ID)PTR__OBJC_CLASS___NSPropertyListSerialization_1003fb248,lVar2,0,0,
                         &local_48);
      uVar4 = local_48;
      lVar2 = _isNSDictionary(IVar3);
      if (lVar2 == 0) {
        uVar4 = _createMobileActivationError
                          ("extract_account_token",0x31,&cf_com_apple_MobileActivation_ErrorDomain,
                           0xffffffffffffffff,uVar4,&cf_Failedtoserializedata_);
        IVar3 = 0;
      }
      goto LAB_100323fbc;
    }
    pcVar6 = &cf_ActivationrecordismissingtheaccounttokenXML_;
    uVar4 = 0x2b;
    uVar5 = 0xffffffffffffffff;
  }
  uVar4 = _createMobileActivationError
                    ("extract_account_token",uVar4,&cf_com_apple_MobileActivation_ErrorDomain,uVar5,
                     0,pcVar6);
  IVar3 = 0;
LAB_100323fbc:
  if ((param_2 != (undefined8 *)0x0) && (IVar3 == 0)) {
    _objc_retainAutorelease(uVar4);
    *param_2 = uVar4;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100324010);
    (*pcVar1)();
  }
  return IVar3;
}

