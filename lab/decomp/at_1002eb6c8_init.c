// function: init @ 1002eb6c8
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* Function Stack Size: 0x10 bytes */

ID DeviceType::init(ID param_1,SEL param_2)

{
  undefined1 uVar1;
  bool bVar2;
  int iVar3;
  ID self;
  ID IVar4;
  undefined8 uVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  ID IVar10;
  ID IVar11;
  long lVar12;
  byte bVar13;
  undefined8 uVar14;
  ID local_70;
  class_t *pcStack_68;
  
  pcStack_68 = &objc::class_t::DeviceType;
  local_70 = param_1;
  self = NSObject::init((ID)&local_70,"init");
  if (self != 0) {
    objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd);
    uVar1 = _os_variant_allows_internal_security_policies();
    *(undefined1 *)(self + 0x16) = uVar1;
    objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd);
    uVar1 = _os_variant_has_internal_diagnostics();
    *(undefined1 *)(self + 0x18) = uVar1;
    IVar4 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
    GestaltHlpr::copyAnswer_(IVar4,(__CFString *)&cf_ProductType);
    uVar5 = _isNSString();
    *(undefined8 *)(self + 0x20) = uVar5;
    GestaltHlpr::copyAnswer_(IVar4,(__CFString *)&cf_HWModelStr);
    uVar5 = _isNSString();
    uVar14 = *(undefined8 *)(self + 0x30);
    *(undefined8 *)(self + 0x30) = uVar5;
    IVar6 = objc_stub::hasPrefix_(*(ID *)(self + 0x20),uVar14,&cf_iPod);
    *(char *)(self + 0xf) = (char)IVar6;
    IVar6 = objc_stub::hasPrefix_(*(ID *)(self + 0x20),&cf_iPad);
    *(char *)(self + 0x10) = (char)IVar6;
    IVar6 = objc_stub::hasPrefix_(*(ID *)(self + 0x20),&cf_iPhone);
    *(char *)(self + 0x11) = (char)IVar6;
    IVar6 = objc_stub::hasPrefix_(*(ID *)(self + 0x20),&cf_AudioAccessory);
    *(char *)(self + 0x12) = (char)IVar6;
    IVar6 = objc_stub::hasPrefix_(*(ID *)(self + 0x20),&cf_HomeAccessory);
    *(char *)(self + 0x13) = (char)IVar6;
    IVar6 = objc_stub::hasSuffix_(*(ID *)(self + 0x30),&cf_DEV);
    *(char *)(self + 0xd) = (char)IVar6;
    GestaltHlpr::copyAnswer_(IVar4,(__CFString *)&cf_DeviceClass);
    uVar5 = _isNSString();
    *(undefined8 *)(self + 0x28) = uVar5;
    bVar2 = GestaltHlpr::getBoolAnswer_(IVar4,(__CFString *)&cf_HasBaseband);
    *(char *)(self + 0x14) = (char)bVar2;
    IVar6 = objc_stub::stringByAppendingString_(0x1003eec88,&cf___arm_io);
    IVar6 = NSObject::copyDeviceTreeString_key_defaultValue_(self,IVar6,&cf_soc_generation,0);
    IVar6 = NSObject::uppercaseString(IVar6);
    uVar5 = *(undefined8 *)(self + 0x38);
    *(ID *)(self + 0x38) = IVar6;
    IVar6 = objc_stub::stringByAppendingString_(0x1003eec88,uVar5,&cf___product);
    IVar6 = NSObject::copyDeviceTreeInt_key_defaultValue_(self,IVar6,&cf_ucrt_enforced,0);
    IVar6 = NSObject::boolValue(IVar6);
    *(char *)(self + 0x19) = (char)IVar6;
    GestaltHlpr::copyAnswer_(IVar4,(__CFString *)&cf_IsFactorySignedRestore);
    IVar6 = _isNSNumber();
    IVar6 = objc_stub::boolValue(IVar6);
    *(char *)(self + 0x17) = (char)IVar6;
    IVar6 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
    GestaltHlpr::copyAnswer_(IVar6,(__CFString *)&cf_ChipID);
    IVar6 = _isNSNumber();
    IVar7 = objc_stub::isEqualToNumber_(IVar6,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d30);
    if ((((IVar7 & 1) == 0) &&
        (IVar7 = objc_stub::isEqualToNumber_
                           (IVar6,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d48),
        (IVar7 & 1) == 0)) &&
       (IVar7 = objc_stub::isEqualToNumber_
                          (IVar6,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d60),
       (IVar7 & 1) == 0)) {
      IVar7 = objc_stub::isEqualToNumber_
                        (IVar6,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d78);
      bVar13 = (byte)IVar7 ^ 1;
    }
    else {
      bVar13 = 0;
    }
    *(byte *)(self + 9) = bVar13;
    IVar7 = objc_stub::isEqualToNumber_(IVar6,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d78);
    if (((IVar7 & 1) == 0) &&
       (IVar7 = objc_stub::isEqualToNumber_
                          (IVar6,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d48),
       (IVar7 & 1) == 0)) {
      IVar6 = objc_stub::isEqualToNumber_
                        (IVar6,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d60);
      bVar13 = (byte)IVar6 ^ 1;
    }
    else {
      bVar13 = 0;
    }
    *(byte *)(self + 10) = bVar13;
    bVar2 = GestaltHlpr::getBoolAnswer_
                      (IVar4,(__CFString *)&cf_DeviceSupportsFairPlaySecureVideoPath);
    *(char *)(self + 8) = (char)bVar2;
    IVar6 = objc_stub::stringByAppendingString_(0x1003eec88,&cf___product);
    IVar6 = NSObject::copyDeviceTreeInt_key_defaultValue_(self,IVar6,&cf_allow_hactivation,0);
    IVar7 = objc_stub::stringByAppendingString_(0x1003eec88,&cf___chosen);
    IVar7 = NSObject::copyDeviceTreeInt_key_(self,IVar7,&cf_certificate_production_status);
    IVar8 = objc_stub::stringByAppendingString_(0x1003eec88,&cf___chosen);
    IVar8 = NSObject::copyDeviceTreeInt_key_(self,IVar8,&cf_effective_production_status_ap);
    IVar9 = objc_stub::stringByAppendingString_(0x1003eec88,&cf___chosen);
    IVar9 = NSObject::copyDeviceTreeInt_key_(self,IVar9,&cf_certificate_security_mode);
    IVar10 = objc_stub::stringByAppendingString_(0x1003eec88,&cf___chosen);
    IVar10 = NSObject::copyDeviceTreeInt_key_(self,IVar10,&cf_effective_security_mode_sep);
    if (((IVar7 != 0) && (IVar8 != 0)) && ((IVar10 != 0 && (IVar9 != 0)))) {
      IVar11 = NSObject::isEqualToNumber_
                         (IVar7,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d90);
      if (((((int)IVar11 != 0) &&
           (IVar11 = NSObject::isEqualToNumber_
                               (IVar8,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9da8),
           (int)IVar11 != 0)) &&
          (IVar11 = NSObject::isEqualToNumber_
                              (IVar9,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d90),
          (int)IVar11 != 0)) &&
         (IVar11 = NSObject::isEqualToNumber_
                             (IVar10,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d90),
         (int)IVar11 != 0)) {
        *(undefined1 *)(self + 0x15) = 1;
        *(undefined1 *)(self + 0xb) = 1;
      }
      IVar7 = NSObject::isEqualToNumber_(IVar7,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9da8)
      ;
      if ((((int)IVar7 != 0) &&
          (IVar7 = NSObject::isEqualToNumber_
                             (IVar8,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9da8),
          (int)IVar7 != 0)) &&
         ((IVar7 = NSObject::isEqualToNumber_
                             (IVar9,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d90),
          (int)IVar7 != 0 &&
          (IVar7 = NSObject::isEqualToNumber_
                             (IVar10,&PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9d90),
          (int)IVar7 != 0)))) {
        *(undefined1 *)(self + 0x15) = 1;
        *(undefined1 *)(self + 0xc) = 1;
      }
    }
    if (*(char *)(self + 0x16) == '\x01') {
      if ((*(byte *)(self + 0x15) & 1) == 0) {
        bVar2 = GestaltHlpr::getBoolAnswer_(IVar4,(__CFString *)&cf_ShouldHactivate);
        *(char *)(self + 0x15) = (char)bVar2;
      }
      IVar4 = NSObject::copyBootArgs(self);
      IVar7 = NSCharacterSet::whitespaceCharacterSet((ID)PTR__OBJC_CLASS___NSCharacterSet_1003fb208)
      ;
      IVar4 = NSObject::componentsSeparatedByCharactersInSet_(IVar4,IVar7);
      IVar7 = objc_stub::containsString_(*(ID *)(self + 0x20),&cf_iFPGA);
      if ((int)IVar7 != 0) {
        *(undefined1 *)(self + 0x15) = 1;
        *(undefined1 *)(self + 0xe) = 1;
      }
      if (*(char *)(self + 0xd) == '\x01') {
        *(undefined1 *)(self + 0x15) = 1;
      }
      lVar12 = _isNSNumber(IVar6);
      if ((lVar12 != 0) && (IVar6 = NSObject::boolValue(IVar6), (int)IVar6 != 0)) {
        *(undefined1 *)(self + 0x15) = 1;
      }
      IVar4 = NSObject::containsObject_(IVar4,&cf_disable_hactivation_ma_1);
      if ((int)IVar4 != 0) {
        *(undefined1 *)(self + 0x15) = 0;
      }
      IVar4 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
      IVar4 = NSFileManager::fileExistsAtPath_(IVar4,&cf__AppleInternal_Lockdown__hactivateoff);
      if ((int)IVar4 != 0) {
        *(undefined1 *)(self + 0x15) = 0;
      }
      IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSUserDefaults_1003fb180);
      IVar4 = NSUserDefaults::persistentDomainForName_(IVar4,&cf_com_apple_mobileactivationd);
      IVar6 = NSUserDefaults::objectForKeyedSubscript_(IVar4,&cf_DisableHactivation);
      lVar12 = _isNSNumber(IVar6);
      if (lVar12 != 0) {
        IVar4 = NSUserDefaults::objectForKeyedSubscript_(IVar4,&cf_DisableHactivation);
        IVar4 = NSUserDefaults::boolValue(IVar4);
        if ((int)IVar4 != 0) {
          *(undefined1 *)(self + 0x15) = 0;
        }
      }
      iVar3 = _is_virtual_machine(0);
      if (iVar3 != 0) {
        IVar4 = objc_stub::stringByAppendingString_(0x1003eec88,&cf___chosen);
        IVar4 = NSObject::copyDeviceTreeInt_key_defaultValue_(self,IVar4,&cf_enable_avp_fairplay,0);
        lVar12 = _isNSNumber(IVar4);
        if ((lVar12 != 0) && (IVar4 = NSObject::boolValue(IVar4), (int)IVar4 != 0)) {
          *(undefined1 *)(self + 0x15) = 0;
        }
      }
    }
  }
  return self;
}

