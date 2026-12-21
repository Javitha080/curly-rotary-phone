// function: _verify_activation_record @ 100325068
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

ulong _verify_activation_record
                (undefined8 param_1,undefined8 param_2,ID param_3,undefined8 *param_4)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  long lVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  ID IVar10;
  ID IVar11;
  ulong uVar12;
  undefined8 uVar13;
  cfstringStruct *pcVar14;
  int iVar15;
  ID local_98;
  undefined8 local_70;
  undefined8 local_68;
  
  lVar4 = _isNSDictionary(param_2);
  if (lVar4 == 0) {
    _maLog("verify_activation_record",0,&cf_activationrecordisinvalid);
    uVar13 = 0;
  }
  else {
    if (param_3 == 0) {
      iVar15 = 0;
LAB_1003251ec:
      uVar1 = 0;
    }
    else {
      IVar5 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseEnhancedValidation);
      lVar4 = _isNSNumber(IVar5);
      if (lVar4 == 0) {
        iVar15 = 0;
      }
      else {
        IVar5 = objc_stub::objectForKeyedSubscript_(param_3,&cf_UseEnhancedValidation);
        IVar5 = objc_stub::boolValue(IVar5);
        iVar15 = (int)IVar5;
      }
      IVar5 = objc_stub::objectForKeyedSubscript_(param_3,&cf_SkipActivationRandomnessCheck);
      lVar4 = _isNSNumber(IVar5);
      if (lVar4 == 0) goto LAB_1003251ec;
      IVar5 = objc_stub::objectForKeyedSubscript_(param_3,&cf_SkipActivationRandomnessCheck);
      IVar5 = objc_stub::boolValue(IVar5);
      uVar1 = (uint)IVar5;
    }
    local_68 = 0;
    IVar5 = _extract_account_token(param_2,&local_68);
    uVar13 = local_68;
    if (IVar5 != 0) {
      IVar6 = objc_stub::objectForKeyedSubscript_(param_3,&cf_ActivationRandomness);
      lVar4 = _isNSString(IVar6);
      if (lVar4 == 0) {
        local_98 = 0;
      }
      else {
        local_98 = objc_stub::objectForKeyedSubscript_(param_3,&cf_ActivationRandomness);
      }
      IVar6 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
      IVar6 = GestaltHlpr::copyAnswer_(IVar6,(__CFString *)&cf_SerialNumber);
      IVar7 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
      IVar7 = GestaltHlpr::copyAnswer_(IVar7,(__CFString *)&cf_UniqueDeviceID);
      IVar8 = objc_stub::objectForKeyedSubscript_(IVar5,&cf_ActivationRandomness);
      IVar9 = objc_stub::objectForKeyedSubscript_(IVar5,&cf_SerialNumber);
      IVar10 = objc_stub::objectForKeyedSubscript_(IVar5,&cf_UniqueDeviceID);
      IVar11 = objc_stub::objectForKeyedSubscript_(IVar5,&cf_MobileEquipmentIdentifier);
      IVar5 = objc_stub::objectForKeyedSubscript_(IVar5,&cf_InternationalMobileEquipmentIdentity);
      lVar4 = _isNSString(IVar6);
      uVar2 = 0;
      if (lVar4 != 0) {
        lVar4 = _isNSString(IVar9);
        if (lVar4 == 0) {
          uVar2 = 0;
        }
        else {
          IVar6 = objc_stub::isEqualToString_(IVar6,IVar9);
          uVar2 = (uint)IVar6;
        }
      }
      lVar4 = _isNSString(IVar7);
      if (((lVar4 == 0) || (lVar4 = _isNSString(IVar10), lVar4 == 0)) ||
         (IVar6 = objc_stub::isEqualToString_(IVar7,IVar10), (uVar2 & (uint)IVar6 & 1) == 0)) {
        uVar13 = _createMobileActivationError
                           ("verify_activation_record",0x1ba,
                            &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                            &cf_InvalidSerial_UDID_);
        uVar12 = 4;
        goto LAB_100325598;
      }
      if (iVar15 == 0) {
LAB_1003256e0:
        local_70 = uVar13;
        uVar12 = _verify_activation_record_certificates(param_1,param_2,param_3,&local_70);
        if (uVar12 < 3) {
          return uVar12;
        }
        uVar13 = _createMobileActivationError
                           ("verify_activation_record",0x1f2,
                            &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_70,
                            &cf_Failedtoverifyactivationrecordcertificate_);
      }
      else {
        IVar6 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
        IVar6 = GestaltHlpr::copyAnswer_(IVar6,(__CFString *)&cf_MobileEquipmentIdentifier);
        IVar7 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
        IVar7 = GestaltHlpr::copyAnswer_
                          (IVar7,(__CFString *)&cf_InternationalMobileEquipmentIdentity);
        if (IVar7 == 0 && IVar5 == 0) {
          uVar2 = 1;
        }
        else {
          lVar4 = _isNSString(IVar7);
          if ((lVar4 == 0) || (lVar4 = _isNSString(IVar5), lVar4 == 0)) {
            uVar2 = 0;
          }
          else {
            IVar5 = objc_stub::isEqualToString_(IVar7,IVar5);
            uVar2 = (uint)IVar5;
          }
        }
        if (IVar6 == 0 && IVar11 == 0) {
          uVar3 = 1;
        }
        else {
          lVar4 = _isNSString();
          uVar3 = 0;
          if (lVar4 != 0) {
            lVar4 = _isNSString(IVar11);
            if (lVar4 == 0) {
              uVar3 = 0;
            }
            else {
              IVar5 = objc_stub::isEqualToString_(IVar6,IVar11);
              uVar3 = (uint)IVar5;
            }
          }
        }
        if (((uVar1 & 1) == 0) &&
           (((local_98 == 0 || (lVar4 = _isNSString(IVar8), lVar4 == 0)) ||
            (IVar5 = objc_stub::isEqualToString_(local_98,IVar8), (IVar5 & 1) == 0)))) {
          pcVar14 = &cf_InvalidRandomness_actual_expected_______;
          uVar13 = 0x1e3;
        }
        else {
          if ((uVar2 & uVar3 & 1) != 0) goto LAB_1003256e0;
          pcVar14 = &cf_InvalidIMEI_MEID_;
          uVar13 = 0x1ea;
        }
        uVar13 = _createMobileActivationError
                           ("verify_activation_record",uVar13,
                            &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,pcVar14)
        ;
        uVar12 = 4;
      }
      goto LAB_100325598;
    }
    uVar13 = _createMobileActivationError
                       ("verify_activation_record",0x197,&cf_com_apple_MobileActivation_ErrorDomain,
                        0xffffffffffffffff,local_68,&cf_Failedtoretrieveaccounttoken_);
  }
  uVar12 = 3;
LAB_100325598:
  if (param_4 != (undefined8 *)0x0) {
    _objc_retainAutorelease(uVar13);
    *param_4 = uVar13;
  }
  return uVar12;
}

