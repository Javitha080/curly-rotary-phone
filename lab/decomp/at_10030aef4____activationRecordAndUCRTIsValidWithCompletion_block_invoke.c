// function: ___activationRecordAndUCRTIsValidWithCompletion_block_invoke @ 10030aef4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

void ___activationRecordAndUCRTIsValidWithCompletion_block_invoke(long param_1)

{
  ID self;
  ID IVar1;
  long lVar2;
  ulong uVar3;
  cfstringStruct *pcVar4;
  undefined8 uVar5;
  bool bVar6;
  undefined8 uVar7;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 local_a0;
  cfstringStruct *local_98;
  cfstringStruct *pcStack_90;
  cfstringStruct *local_88;
  undefined *local_80;
  undefined *puStack_78;
  undefined *local_70;
  long local_68;
  
  local_68 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  uVar7 = *(undefined8 *)(param_1 + 0x20);
  self = *(ID *)(param_1 + 0x28);
  local_98 = &cf_UseEnhancedValidation;
  pcStack_90 = &cf_SkipUCRTValidation;
  local_80 = PTR____kCFBooleanTrue_1003fb198;
  puStack_78 = PTR____kCFBooleanTrue_1003fb198;
  local_88 = &cf_SkipActivationRandomnessCheck;
  local_70 = PTR____kCFBooleanTrue_1003fb198;
  IVar1 = NSDictionary::dictionaryWithObjects_forKeys_count_
                    ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_80,&local_98,3);
  local_a8 = 0;
  lVar2 = _verify_activation_record(uVar7,self,IVar1,&local_a8);
  uVar7 = local_a8;
  if (lVar2 - 1U < 2) {
    IVar1 = objc_stub::objectForKey_(self,&cf_UniqueDeviceCertificate);
    if (IVar1 == 0) {
      pcVar4 = &cf_ActivationrecordmissingUCRT_;
      uVar5 = 0x890;
      uVar7 = 0;
      goto LAB_10030b09c;
    }
    local_a0 = 0;
    lVar2 = _extract_account_token(self,&local_a0);
    if (lVar2 == 0) {
      pcVar4 = &cf_Failedtoextractaccounttoken_;
      uVar5 = 0x867;
      uVar7 = local_a0;
LAB_10030b2a0:
      uVar7 = _createMobileActivationError
                        ("activationRecordProductTypeIsValid",uVar5,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,uVar7,pcVar4)
      ;
      _objc_retainAutorelease(uVar7);
      bVar6 = false;
    }
    else {
      uVar3 = _account_token_product_type_valid(lVar2);
      if ((uVar3 & 1) == 0) {
        pcVar4 = &cf_Accounttokenproducttypeinconsistencydetected_;
        uVar5 = 0x86d;
        uVar7 = 0;
        goto LAB_10030b2a0;
      }
      bVar6 = true;
    }
    if (bVar6) {
      uVar7 = 0;
      bVar6 = true;
      goto LAB_10030b0c4;
    }
    uVar7 = _createMobileActivationError
                      ("activationRecordIsValid",0x896,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xffffffffffffffff,uVar7,&cf_Activationrecordproducttypeinvalid_);
  }
  else {
    pcVar4 = &cf_Failedverifyactivationrecord_;
    uVar5 = 0x88a;
LAB_10030b09c:
    uVar7 = _createMobileActivationError
                      ("activationRecordIsValid",uVar5,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xffffffffffffffff,uVar7,pcVar4);
  }
  _objc_retainAutorelease(uVar7);
  bVar6 = false;
LAB_10030b0c4:
  if (bVar6) {
    uVar5 = 0;
  }
  else {
    uVar5 = _createMobileActivationError
                      ("activationRecordAndUCRTIsValidWithCompletion_block_invoke",0x8be,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,uVar7,
                       &cf_Failedtovalidateactivationrecord_);
  }
  lVar2 = *(long *)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x18);
  if ((lVar2 == 0) || (*(long *)(param_1 + 0x30) == 0)) {
    uVar7 = _createMobileActivationError
                      ("activationRecordAndUCRTIsValidWithCompletion_block_invoke",0x8c2,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,
                       *(undefined8 *)(param_1 + 0x38),&cf_UCRTand_orUIKunavailable_);
  }
  else {
    local_b0 = uVar7;
    uVar3 = _validate_ucrt_with_uik_pub_key_data(lVar2,*(long *)(param_1 + 0x30),&local_b0);
    if ((uVar3 & 1) == 0) {
      uVar7 = _createMobileActivationError
                        ("activationRecordAndUCRTIsValidWithCompletion_block_invoke",0x8c4,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_b0,
                         &cf_FailedtovalidateUCRTwithUIK_);
    }
    else {
      uVar7 = 0;
    }
  }
  lVar2 = *(long *)(*(long *)(param_1 + 0x48) + 8);
  if (*(long *)(lVar2 + 0x18) != 0) {
    _CFRelease();
    lVar2 = *(long *)(*(long *)(param_1 + 0x48) + 8);
  }
  *(undefined8 *)(lVar2 + 0x18) = 0;
  (**(code **)(*(long *)(param_1 + 0x40) + 0x10))(*(long *)(param_1 + 0x40),uVar5,uVar7);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_68) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return;
}

