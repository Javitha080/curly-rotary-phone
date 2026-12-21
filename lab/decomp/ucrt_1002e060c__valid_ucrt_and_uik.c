// function: _valid_ucrt_and_uik @ 1002e060c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8 _valid_ucrt_and_uik(long param_1,long param_2,undefined8 *param_3)

{
  long lVar1;
  long lVar2;
  ulong uVar3;
  undefined8 uVar4;
  cfstringStruct *pcVar5;
  undefined8 uVar6;
  undefined8 local_50;
  long local_48;
  
  local_48 = 0;
  if (param_1 == 0) {
    pcVar5 = &cf_Invaliducrt_;
    uVar4 = 0xc19;
LAB_1002e06d4:
    uVar4 = _createMobileActivationError
                      ("valid_ucrt_and_uik",uVar4,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xfffffffffffffffe,0,pcVar5);
    lVar1 = 0;
  }
  else {
    if (param_2 == 0) {
      pcVar5 = &cf_InvalidUIK_;
      uVar4 = 0xc25;
      goto LAB_1002e06d4;
    }
    lVar1 = _SecKeyCopyPublicKey(param_2);
    if (lVar1 == 0) {
      uVar4 = _createMobileActivationError
                        ("valid_ucrt_and_uik",0xc2d,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xffffffffffffffff,0,&cf_FailedtocopyUIKpublickey_);
    }
    else {
      lVar2 = _SecKeyCopyExternalRepresentation(lVar1,&local_48);
      if (lVar2 == 0) {
        uVar4 = _createMobileActivationError
                          ("valid_ucrt_and_uik",0xc33,&cf_com_apple_MobileActivation_ErrorDomain,
                           0xffffffffffffffff,local_48,&cf_FailedtocopyUIKpublickeybuffer_);
      }
      else {
        local_50 = 0;
        uVar3 = _validate_ucrt_with_uik_pub_key_data(param_1,lVar2,&local_50);
        if ((uVar3 & 1) != 0) {
          uVar6 = 1;
          goto LAB_1002e0710;
        }
        uVar4 = _createMobileActivationError
                          ("valid_ucrt_and_uik",0xc3a,&cf_com_apple_MobileActivation_ErrorDomain,
                           0xffffffffffffffff,local_50,&cf_FailedtoverifyUCRTwithUIKpubkey_);
      }
    }
  }
  if (param_3 == (undefined8 *)0x0) {
    uVar6 = 0;
  }
  else {
    _objc_retainAutorelease(uVar4);
    uVar6 = 0;
    *param_3 = uVar4;
  }
LAB_1002e0710:
  if (local_48 != 0) {
    _CFRelease();
  }
  local_48 = 0;
  if (lVar1 != 0) {
    _CFRelease(lVar1);
  }
  return uVar6;
}

