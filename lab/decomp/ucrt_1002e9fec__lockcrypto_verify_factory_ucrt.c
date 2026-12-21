// function: _lockcrypto_verify_factory_ucrt @ 1002e9fec
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8
_lockcrypto_verify_factory_ucrt
          (long param_1,long param_2,long param_3,undefined8 *param_4,undefined8 param_5,
          undefined8 param_6,undefined8 param_7,undefined8 param_8)

{
  int iVar1;
  int iVar2;
  ID IVar3;
  ID IVar4;
  long lVar5;
  undefined8 uVar6;
  cfstringStruct *pcVar7;
  undefined8 uVar8;
  undefined8 local_98;
  long local_90;
  long local_88;
  int local_7c;
  long local_78;
  long local_70;
  long local_68;
  
  local_68 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  local_7c = 0;
  local_90 = 0;
  local_88 = 0;
  if (((param_1 == 0) || (param_2 == 0)) || (param_3 == 0)) {
    uVar6 = _createMobileActivationError
                      ("lockcrypto_verify_factory_ucrt",0x4f6,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                       &cf_Invalidinput_s__);
    lVar5 = 0;
    goto joined_r0x0001002ea124;
  }
  local_70 = param_1;
  IVar3 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_1003fb118,&local_70,1);
  local_78 = param_2;
  IVar4 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_1003fb118,&local_78,1);
  lVar5 = _SecPolicyCreateAppleFDRProvisioning();
  if (lVar5 == 0) {
    pcVar7 = &cf_Failedtocreatepolicy_;
    uVar6 = 0x4ff;
LAB_1002ea180:
    uVar6 = _createMobileActivationError
                      ("lockcrypto_verify_factory_ucrt",uVar6,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,pcVar7);
joined_r0x0001002ea124:
    if (param_4 != (undefined8 *)0x0) {
      _objc_retainAutorelease(uVar6);
      *param_4 = uVar6;
    }
    uVar8 = 0;
    uVar6 = 0;
    if (lVar5 == 0) goto LAB_1002ea1cc;
  }
  else {
    iVar1 = _SecTrustCreateWithCertificates(IVar3,lVar5,&local_88);
    if (iVar1 != 0) {
      pcVar7 = &cf_Failedtocreatetrust_;
      uVar6 = 0x504;
      goto LAB_1002ea180;
    }
    iVar1 = _SecTrustSetAnchorCertificates(local_88,IVar4);
    if (iVar1 != 0) {
      pcVar7 = &cf_Failedtosetanchors_;
      uVar6 = 0x509;
      goto LAB_1002ea180;
    }
    iVar2 = _SecTrustEvaluate(local_88,&local_7c);
    iVar1 = local_7c;
    if ((iVar2 != 0) || ((local_7c != 1 && (local_7c != 4)))) {
      uVar6 = _SecTrustCopyFailureDescription(local_88);
      uVar6 = _createMobileActivationError
                        ("lockcrypto_verify_factory_ucrt",0x511,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Failedtoevaluatetrust__d____,param_7,param_8,iVar1,uVar6);
      goto joined_r0x0001002ea124;
    }
    iVar1 = _SecCertificateCopyCommonName(param_1,&local_90);
    if (iVar1 != 0) {
      pcVar7 = &cf_Failedtocopycommonname__d;
      uVar6 = 0x517;
      goto LAB_1002ea180;
    }
    local_98 = 0;
    IVar3 = _libaks_system_key_get_public(1,1,&local_98);
    if (IVar3 == 0) {
      uVar6 = _createMobileActivationError
                        ("lockcrypto_verify_factory_ucrt",0x51d,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_98,
                         &cf_FailedtoquerySIKpublickey_);
      goto joined_r0x0001002ea124;
    }
    IVar3 = objc_stub::hexString(IVar3);
    if (IVar3 == 0) {
      uVar6 = _createMobileActivationError
                        ("lockcrypto_verify_factory_ucrt",0x523,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Failedtoallocatestringfromdata_);
      goto joined_r0x0001002ea124;
    }
    IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSString_1003fb258);
    IVar4 = NSString::initWithFormat_(IVar4,&cf_sik______);
    if (IVar4 == 0) {
      pcVar7 = &cf_Failedtocreatestring_;
      uVar6 = 0x529;
LAB_1002ea470:
      uVar6 = _createMobileActivationError
                        ("lockcrypto_verify_factory_ucrt",uVar6,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,pcVar7,
                         param_7,param_8,param_3,IVar3);
      goto joined_r0x0001002ea124;
    }
    IVar3 = NSString::isEqualToString_(IVar4,local_90);
    if ((IVar3 & 1) == 0) {
      pcVar7 = &cf_InvalidfactoryUCRTcommonname_actual_expected_______;
      uVar6 = 0x52e;
      param_3 = local_90;
      IVar3 = IVar4;
      goto LAB_1002ea470;
    }
    uVar6 = 1;
  }
  uVar8 = uVar6;
  _CFRelease(lVar5);
LAB_1002ea1cc:
  if (local_88 != 0) {
    _CFRelease();
  }
  local_88 = 0;
  if (local_90 != 0) {
    _CFRelease();
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 == local_68) {
    return uVar8;
  }
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(0);
}

