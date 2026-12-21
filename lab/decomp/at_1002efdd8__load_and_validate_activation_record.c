// function: _load_and_validate_activation_record @ 1002efdd8
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

uint _load_and_validate_activation_record
               (undefined8 param_1,long *param_2,undefined1 *param_3,undefined8 *param_4)

{
  uint uVar1;
  bool bVar2;
  int iVar3;
  long lVar4;
  ID self;
  ID IVar5;
  ID IVar6;
  long lVar7;
  undefined8 uVar8;
  uint uVar9;
  undefined8 local_68;
  
  lVar4 = _copy_activation_record();
  if (lVar4 == 0) {
    uVar8 = _createMobileActivationError
                      ("load_and_validate_activation_record",0x132,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                       &cf_Couldnotfindanactivationrecord_);
  }
  else {
    self = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
    if (self != 0) {
      NSMutableDictionary::setObject_forKeyedSubscript_
                (self,PTR____kCFBooleanTrue_1003fb198,&cf_UseCommittedUIK);
      iVar3 = _is_internal_build();
      if (iVar3 != 0) {
        IVar5 = _objc_alloc(PTR__OBJC_CLASS___NSUserDefaults_1003fb180);
        IVar5 = NSUserDefaults::persistentDomainForName_(IVar5,&cf_com_apple_mobileactivationd);
        IVar6 = NSUserDefaults::objectForKeyedSubscript_(IVar5,&cf_UseQACertificates);
        lVar7 = _isNSNumber(IVar6);
        if (lVar7 != 0) {
          IVar5 = NSUserDefaults::objectForKeyedSubscript_(IVar5,&cf_UseQACertificates);
          NSMutableDictionary::setObject_forKeyedSubscript_(self,IVar5,&cf_UseQACertificates);
        }
      }
      local_68 = 0;
      lVar7 = _verify_activation_record(param_1,lVar4,self,&local_68);
      uVar8 = local_68;
      if (lVar7 - 1U < 2) {
        bVar2 = lVar7 == 2;
      }
      else {
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (self,PTR____kCFBooleanTrue_1003fb198,&cf_UseFactoryCertificates);
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (self,PTR____kCFBooleanFalse_1003fb190,&cf_UseQACertificates);
        lVar7 = _verify_activation_record(param_1,lVar4,self,0);
        if (lVar7 != 2) {
          uVar8 = _createMobileActivationError
                            ("load_and_validate_activation_record",0x159,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,uVar8,
                             &cf_Failedtovalidateactivationrecord_);
          goto joined_r0x0001002eff50;
        }
        bVar2 = true;
      }
      uVar9 = 1;
      goto joined_r0x0001002effb8;
    }
    uVar8 = _createMobileActivationError
                      ("load_and_validate_activation_record",0x138,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                       &cf_Failedtoallocatedictionary_);
  }
joined_r0x0001002eff50:
  if (param_4 == (undefined8 *)0x0) {
    bVar2 = false;
    uVar9 = 0;
  }
  else {
    _objc_retainAutorelease(uVar8);
    bVar2 = false;
    uVar9 = 0;
    *param_4 = uVar8;
  }
joined_r0x0001002effb8:
  if (param_3 != (undefined1 *)0x0) {
    *param_3 = bVar2;
  }
  uVar1 = uVar9 ^ 1;
  if (param_2 == (long *)0x0) {
    uVar1 = 1;
  }
  if (uVar1 == 0) {
    _objc_retainAutorelease(lVar4);
    *param_2 = lVar4;
  }
  return uVar9;
}

