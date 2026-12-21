// function: _validate_ucrt_with_uik_pub_key_data @ 1002e081c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8 _validate_ucrt_with_uik_pub_key_data(long param_1,ID param_2,undefined8 *param_3)

{
  long lVar1;
  long lVar2;
  ID IVar3;
  cfstringStruct *pcVar4;
  undefined8 uVar5;
  
  if ((param_1 == 0) || (param_2 == 0)) {
    uVar5 = _createMobileActivationError
                      ("validate_ucrt_with_uik_pub_key_data",0xc5a,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                       &cf_InvalidUCRT_UIKdata_);
    lVar1 = 0;
  }
  else {
    lVar1 = _SecCertificateCopyKey(param_1);
    if (lVar1 == 0) {
      uVar5 = _createMobileActivationError
                        ("validate_ucrt_with_uik_pub_key_data",0xc62,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_FailedtoretrieveUCRTpublickey_);
    }
    else {
      lVar2 = _SecKeyCopyExternalRepresentation(lVar1,0);
      if (lVar2 == 0) {
        pcVar4 = &cf_FailedtoencodeUCRTpublickeyasdata_;
        uVar5 = 0xc68;
      }
      else {
        IVar3 = objc_stub::isEqualToData_(param_2,lVar2);
        if ((IVar3 & 1) != 0) {
          uVar5 = 1;
          goto LAB_1002e0928;
        }
        pcVar4 = &cf_UCRTpublickeydoesnotmatchUIKpublickey_;
        uVar5 = 0xc6f;
      }
      uVar5 = _createMobileActivationError
                        ("validate_ucrt_with_uik_pub_key_data",uVar5,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,pcVar4);
    }
  }
  if (param_3 != (undefined8 *)0x0) {
    _objc_retainAutorelease(uVar5);
    *param_3 = uVar5;
  }
  uVar5 = 0;
  if (lVar1 == 0) {
    return 0;
  }
LAB_1002e0928:
  _CFRelease(lVar1);
  return uVar5;
}

