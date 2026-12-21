// function: _certificatePublicKeyMatchesSystemPublicKey @ 1002d7fe8
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8
_certificatePublicKeyMatchesSystemPublicKey
          (undefined8 param_1,undefined8 param_2,long param_3,undefined8 *param_4)

{
  long lVar1;
  long lVar2;
  long lVar3;
  ID IVar4;
  undefined8 uVar5;
  cfstringStruct *pcVar6;
  undefined8 uVar7;
  undefined8 local_70;
  undefined8 local_68;
  ID local_60;
  long local_58;
  
  local_58 = 0;
  if (param_3 == 0) {
    uVar5 = _createMobileActivationError
                      ("certificatePublicKeyMatchesSystemPublicKey",0xf5,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                       &cf_Invalidinput_);
    lVar1 = 0;
    lVar2 = 0;
  }
  else {
    if ((int)param_2 == 2) {
      local_68 = 0;
      local_60 = 0;
      lVar1 = _security_copy_system_key(param_1,&local_60,&local_68);
      if (lVar1 == 0) {
        pcVar6 = &cf_FailedtocopyUIK_;
        uVar7 = 0xfd;
        uVar5 = local_68;
        goto LAB_1002d81c0;
      }
      IVar4 = local_60;
      uVar5 = local_68;
      if (local_60 == 0) goto LAB_1002d80bc;
    }
    else {
      uVar5 = 0;
      lVar1 = 0;
LAB_1002d80bc:
      local_70 = uVar5;
      IVar4 = _libaks_system_key_get_public(param_2,param_1,&local_70);
      if (IVar4 == 0) {
        pcVar6 = &cf_FailedtoquerysystemKey__d__d_publickey_;
        uVar7 = 0x106;
        uVar5 = local_70;
LAB_1002d81c0:
        uVar5 = _createMobileActivationError
                          ("certificatePublicKeyMatchesSystemPublicKey",uVar7,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,uVar5,
                           pcVar6);
        lVar2 = 0;
        goto joined_r0x0001002d80a8;
      }
    }
    lVar2 = _SecCertificateCopyKey(param_3);
    if (lVar2 == 0) {
      uVar5 = _createMobileActivationError
                        ("certificatePublicKeyMatchesSystemPublicKey",0x10f,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Failedtoretrievecertificatepublickey_);
    }
    else {
      lVar3 = _SecKeyCopyExternalRepresentation(lVar2,&local_58);
      if (lVar3 == 0) {
        pcVar6 = &cf_Failedtoencodecertificatepublickeyasdata_;
        uVar5 = 0x115;
        lVar3 = local_58;
      }
      else {
        IVar4 = objc_stub::isEqualToData_(IVar4,lVar3);
        if ((IVar4 & 1) != 0) {
          uVar7 = 1;
          goto LAB_1002d8270;
        }
        pcVar6 = &cf_CertificatepublickeydoesnotmatchsystemKeypublickey_;
        uVar5 = 0x11c;
        lVar3 = 0;
      }
      uVar5 = _createMobileActivationError
                        ("certificatePublicKeyMatchesSystemPublicKey",uVar5,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,lVar3,pcVar6)
      ;
    }
  }
joined_r0x0001002d80a8:
  if (param_4 == (undefined8 *)0x0) {
    uVar7 = 0;
  }
  else {
    _objc_retainAutorelease(uVar5);
    uVar7 = 0;
    *param_4 = uVar5;
  }
LAB_1002d8270:
  if (lVar1 != 0) {
    _CFRelease(lVar1);
  }
  if (lVar2 != 0) {
    _CFRelease(lVar2);
  }
  if (local_58 != 0) {
    _CFRelease();
  }
  return uVar7;
}

