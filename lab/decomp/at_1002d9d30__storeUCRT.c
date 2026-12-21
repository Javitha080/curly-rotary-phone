// function: _storeUCRT @ 1002d9d30
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

long _storeUCRT(undefined8 param_1,long param_2,ID param_3,long *param_4,undefined8 param_5,
               undefined8 param_6,undefined8 param_7,undefined8 param_8)

{
  undefined *puVar1;
  int iVar2;
  undefined *self;
  long lVar3;
  undefined8 uVar4;
  ID IVar5;
  ID IVar6;
  ulong uVar7;
  long lVar8;
  ID IVar9;
  long lVar10;
  cfstringStruct *pcVar11;
  undefined4 uVar12;
  long local_e0;
  long local_c8;
  long local_c0;
  long local_b8;
  long local_b0;
  long local_a8;
  long local_a0;
  long local_98;
  undefined4 local_90;
  undefined8 local_8c;
  undefined8 local_78;
  undefined **ppuStack_70;
  long local_68;
  
  local_68 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  if (param_2 == 0) {
    local_e0 = _createMobileActivationError
                         ("storeUCRT",0x39c,&cf_com_apple_MobileActivation_ErrorDomain,
                          0xfffffffffffffffe,0,&cf_Invalidinput_);
    lVar10 = 0;
    lVar3 = 0;
    goto LAB_1002da2f0;
  }
  self = PTR____kCFBooleanFalse_1003fb190;
  if (((param_3 == 0) ||
      (self = (undefined *)objc_stub::objectForKeyedSubscript_(param_3,&cf_UseCommittedUIK),
      self == (undefined *)0x0)) || (lVar3 = _isNSNumber(self), lVar3 != 0)) {
    uVar4 = _copyLoggingHandle(0);
    iVar2 = _os_log_type_enabled(uVar4,0);
    if (iVar2 != 0) {
      local_8c = _formatURLResponse(param_2,200,0);
      local_90 = 0x8400102;
      __os_log_impl(0x100000000,uVar4,0,"Activation message:\n%@",&local_90,0xc);
    }
    IVar5 = objc_stub::mutableCopy(param_3);
    puVar1 = PTR____kCFBooleanTrue_1003fb198;
    objc_stub::setObject_forKeyedSubscript_
              (IVar5,PTR____kCFBooleanTrue_1003fb198,&cf_UseEnhancedValidation);
    objc_stub::setObject_forKeyedSubscript_(IVar5,puVar1,&cf_UseEnhancedValidationWithVersionCheck);
    local_98 = 0;
    IVar6 = _lockcrypto_decode_pems(param_2,"CERTIFICATE",&local_98);
    lVar10 = local_98;
    if (IVar6 != 0) {
      uVar4 = *(undefined8 *)PTR__kCFAllocatorDefault_1003fb1a0;
      IVar6 = objc_stub::objectAtIndexedSubscript_(IVar6,0);
      lVar3 = _SecCertificateCreateWithData(uVar4,IVar6);
      if (lVar3 == 0) {
        local_e0 = _createMobileActivationError
                             ("storeUCRT",0x3b6,&cf_com_apple_MobileActivation_ErrorDomain,
                              0xffffffffffffffff,lVar10,&cf_Failedtocreatecertificatefrompemdata_);
      }
      else {
        IVar6 = objc_stub::boolValue((ID)self);
        uVar12 = 2;
        if ((int)IVar6 == 0) {
          uVar12 = 3;
        }
        local_a0 = lVar10;
        uVar7 = _certificatePublicKeyMatchesSystemPublicKey(uVar12,2,lVar3,&local_a0);
        if ((uVar7 & 1) == 0) {
          local_e0 = _createMobileActivationError
                               ("storeUCRT",0x3bb,&cf_com_apple_MobileActivation_ErrorDomain,
                                0xffffffffffffffff,local_a0,
                                &cf_UCRTpublickeydoesnotmatchUIKpublickey_);
        }
        else {
          local_a8 = local_a0;
          lVar8 = _verify_ucrt(param_2,IVar5,&local_a8);
          lVar10 = local_a8;
          if (lVar8 == 1) {
            IVar6 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
            IVar5 = IVar6;
            uVar4 = _copy_ucrt_path();
            local_78 = *(undefined8 *)PTR__NSFilePosixPermissions_1003fb1d0;
            ppuStack_70 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9cd0;
            IVar9 = NSDictionary::dictionaryWithObjects_forKeys_count_
                              ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&ppuStack_70,&local_78,1
                              );
            local_b0 = lVar10;
            IVar6 = NSFileManager::
                    createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                              (IVar6,uVar4,1,IVar9,&local_b0);
            lVar10 = local_b0;
            if ((IVar6 & 1) != 0) {
              IVar5 = _copy_ucrt_path(0);
              IVar5 = objc_stub::stringByAppendingPathComponent_(IVar5,&cf_ucrt_pem);
              if (IVar5 == 0) {
                pcVar11 = &cf_FailedtocreateUCRTfilepath_;
                uVar4 = 0x400;
                lVar10 = 0;
              }
              else {
                local_b8 = lVar10;
                uVar7 = _store_data(IVar5,param_2,&local_b8);
                lVar10 = local_b8;
                if ((uVar7 & 1) != 0) {
                  IVar6 = objc_stub::boolValue((ID)self);
                  if ((IVar6 & 1) == 0) {
                    local_c0 = lVar10;
                    uVar7 = _libaks_system_key_operate(2,2,&local_c0);
                    lVar10 = local_c0;
                    if ((uVar7 & 1) != 0) {
                      _maLog("storeUCRT",0,&cf_UIKcommitted_);
                      goto LAB_1002da460;
                    }
                    local_e0 = _createMobileActivationError
                                         ("storeUCRT",0x40d,
                                          &cf_com_apple_MobileActivation_ErrorDomain,
                                          0xffffffffffffffff,local_c0,&cf_FailedtocommitUIK_);
                    lVar10 = 0;
                  }
                  else {
LAB_1002da460:
                    local_c8 = lVar10;
                    uVar7 = _security_delete_legacy_uik(&local_c8);
                    local_e0 = local_c8;
                    if ((uVar7 & 1) == 0) {
                      local_e0 = _createMobileActivationError
                                           ("storeUCRT",0x417,
                                            &cf_com_apple_MobileActivation_ErrorDomain,
                                            0xffffffffffffffff,local_c8,&cf_FailedtodeletelegacyUIK_
                                           );
                    }
                    else {
                      IVar6 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
                      IVar6 = GestaltHlpr::copyAnswer_(IVar6,(__CFString *)&cf_BuildVersion);
                      lVar10 = _isNSString(IVar6);
                      if (lVar10 != 0) {
                        lVar10 = 1;
                        _data_ark_set(param_1,0,&cf_LastActivated,IVar6,1);
                        _data_ark_set(param_1,0,&cf_ActivationState,&cf_Activated,1);
                        goto LAB_1002da600;
                      }
                      local_e0 = _createMobileActivationError
                                           ("storeUCRT",0x41e,
                                            &cf_com_apple_MobileActivation_ErrorDomain,
                                            0xffffffffffffffff,0,&cf_Failedtoretrievebuildversion_);
                    }
                    lVar10 = 0;
                  }
LAB_1002da600:
                  if (local_e0 != 0) {
                    IVar6 = NSFileManager::defaultManager
                                      ((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
                    NSFileManager::removeItemAtPath_error_(IVar6,IVar5,0);
                  }
                  goto LAB_1002da2f0;
                }
                pcVar11 = &cf_FailedtostoreUCRTat___;
                uVar4 = 0x405;
              }
              local_e0 = _createMobileActivationError
                                   ("storeUCRT",uVar4,&cf_com_apple_MobileActivation_ErrorDomain,
                                    0xffffffffffffffff,lVar10,pcVar11);
              lVar10 = 0;
              goto LAB_1002da2f0;
            }
            uVar4 = _copy_ucrt_path(0);
            local_e0 = _createMobileActivationError
                                 ("storeUCRT",0x3fa,&cf_com_apple_MobileActivation_ErrorDomain,
                                  0xffffffffffffffff,lVar10,&cf_Failedtocreate___,param_7,param_8,
                                  uVar4,IVar5);
          }
          else {
            local_e0 = _createMobileActivationError
                                 ("storeUCRT",0x3c1,&cf_com_apple_MobileActivation_ErrorDomain,
                                  0xffffffffffffffff,local_a8,&cf_FailedtoverifyUCRT_);
          }
        }
      }
      lVar10 = 0;
      goto LAB_1002da2f0;
    }
    local_e0 = _createMobileActivationError
                         ("storeUCRT",0x3b0,&cf_com_apple_MobileActivation_ErrorDomain,
                          0xffffffffffffffff,local_98,&cf_Failedtoquerycertificate_s_frompemdata_);
  }
  else {
    local_e0 = _createMobileActivationError
                         ("storeUCRT",0x3a3,&cf_com_apple_MobileActivation_ErrorDomain,
                          0xffffffffffffffff,0,&cf_Invalidoption_____,param_7,param_8,
                          &cf_UseCommittedUIK);
  }
  lVar10 = 0;
  lVar3 = 0;
LAB_1002da2f0:
  if ((param_4 != (long *)0x0) && (lVar10 == 0)) {
    _objc_retainAutorelease(local_e0);
    *param_4 = local_e0;
  }
  if (lVar3 != 0) {
    _CFRelease(lVar3);
  }
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_68) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return lVar10;
}

