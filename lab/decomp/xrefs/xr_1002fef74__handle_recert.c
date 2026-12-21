// _handle_recert @ 1002fef74


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8
_handle_recert(undefined8 param_1,ID param_2,ID param_3,undefined8 *param_4,undefined8 param_5,
              undefined8 param_6,undefined8 param_7,undefined8 param_8)

{
  undefined *puVar1;
  uint uVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID self;
  long lVar6;
  cfstringStruct *self_00;
  ulong uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 local_d0;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  cfstringStruct *local_90;
  undefined *puStack_88;
  cfstringStruct *local_80;
  undefined *puStack_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  if (param_2 == 0) {
    uVar9 = _createMobileActivationError
                      ("handle_recert",0x111f,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xfffffffffffffffe,0,&cf_Inputinvalid_);
  }
  else {
    IVar3 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
    if (IVar3 == 0) {
      uVar9 = _createMobileActivationError
                        ("handle_recert",0x1125,&cf_com_apple_MobileActivation_ErrorDomain,
                         0xffffffffffffffff,0,&cf_Failedtoallocatedictionary_);
    }
    else {
      if (param_3 != 0) {
        NSMutableDictionary::addEntriesFromDictionary_(IVar3,param_3);
      }
      puVar1 = PTR____kCFBooleanTrue_1003fb198;
      NSMutableDictionary::setObject_forKeyedSubscript_
                (IVar3,PTR____kCFBooleanTrue_1003fb198,&cf_UseEnhancedValidation);
      NSMutableDictionary::setObject_forKeyedSubscript_
                (IVar3,puVar1,&cf_UseEnhancedValidationWithVersionCheck);
      IVar4 = objc_stub::objectForKeyedSubscript_(param_2,&cf_certify_me);
      IVar4 = _isNSDictionary(IVar4);
      if (IVar4 == 0) {
        uVar9 = _createMobileActivationError
                          ("handle_recert",0x1132,&cf_com_apple_MobileActivation_ErrorDomain,
                           0xffffffffffffffff,0,&cf_Messagedidnotcontainacertificationrecord_);
      }
      else {
        local_98 = 0;
        IVar5 = _extract_account_token(IVar4,&local_98);
        uVar9 = local_98;
        if (IVar5 == 0) {
          uVar9 = _createMobileActivationError
                            ("handle_recert",0x1138,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,local_98,&cf_Failedtoretrieveaccounttoken_);
        }
        else {
          self = objc_stub::objectForKeyedSubscript_(param_3,&cf_ReCertRandomness);
          lVar6 = _isNSString();
          if (lVar6 == 0) {
            uVar9 = _createMobileActivationError
                              ("handle_recert",0x113e,&cf_com_apple_MobileActivation_ErrorDomain,
                               0xffffffffffffffff,0,&cf_Invalidnonce_);
          }
          else {
            IVar5 = objc_stub::objectForKeyedSubscript_(IVar5,&cf_ActivationRandomness);
            lVar6 = _isNSString();
            if (lVar6 == 0) {
              uVar9 = _createMobileActivationError
                                ("handle_recert",0x1144,&cf_com_apple_MobileActivation_ErrorDomain,
                                 0xffffffffffffffff,0,&cf_Noactivationrandomnessintherecord_);
            }
            else {
              IVar5 = objc_stub::isEqualToString_(self,IVar5);
              if ((IVar5 & 1) == 0) {
                uVar9 = _createMobileActivationError
                                  ("handle_recert",0x1149,&cf_com_apple_MobileActivation_ErrorDomain
                                   ,0xffffffffffffffff,0,&cf_Therandomnessdoesnotmatch_);
              }
              else {
                _data_ark_remove(param_1,0,&cf_ReCertRandomness);
                local_a0 = uVar9;
                lVar6 = _verify_activation_record_certificates(param_1,IVar4,IVar3,&local_a0);
                uVar9 = local_a0;
                if (lVar6 == 1) {
                  IVar3 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_DeviceCertificate);
                  lVar6 = _isNSData();
                  if (lVar6 == 0) {
                    uVar9 = _createMobileActivationError
                                      ("handle_recert",0x115a,
                                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff
                                       ,0,&cf_Activationrecorddoesnotcontaindevicecertificate_);
                  }
                  else {
                    self_00 = (cfstringStruct *)_data_ark_copy(param_1,0,&cf_ActivationState);
                    lVar6 = _isNSString();
                    if (lVar6 == 0) {
                      self_00 = &cf_Unactivated;
                    }
                    IVar4 = objc_stub::isEqualToString_((ID)self_00,&cf_Activated);
                    if ((IVar4 & 1) == 0) {
                      uVar9 = _createMobileActivationError
                                        ("handle_recert",0x1164,
                                         &cf_com_apple_MobileActivation_ErrorDomain,
                                         0xfffffffffffffff8,0,&cf_Deviceisnotactivated___,param_7,
                                         param_8,self_00);
                    }
                    else {
                      local_80 = &cf_UseSystemKeychainSharediPadOnly;
                      puStack_78 = puVar1;
                      NSDictionary::dictionaryWithObjects_forKeys_count_
                                ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&puStack_78,&local_80,
                                 1);
                      local_a8 = uVar9;
                      uVar7 = _delete_identity();
                      uVar9 = local_a8;
                      if ((uVar7 & 1) == 0) {
                        uVar9 = _createMobileActivationError
                                          ("handle_recert",0x116e,
                                           &cf_com_apple_MobileActivation_ErrorDomain,
                                           0xffffffffffffffff,local_a8,
                                           &cf_Failedtodeleteexistingidentity_);
                      }
                      else {
                        local_90 = &cf_UseSystemKeychainSharediPadOnly;
                        puStack_88 = puVar1;
                        IVar4 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                          ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&puStack_88,
                                           &local_90,1);
                        _data_ark_copy(param_1,0,&cf_PrivateKey);
                        uVar8 = _isNSData();
                        local_b0 = uVar9;
                        uVar2 = _store_pem_as_identity
                                          (uVar8,IVar3,&cf_lockdown_identities,
                                           &cf_com_apple_lockdown_identity_activation,IVar4,
                                           &local_b0);
                        if ((uVar2 & 1) != 0) {
                          _post_notification(&
                                             cf_com_apple_mobile_lockdown_activation_identity_changed
                                            );
                          local_d0 = 1;
                          goto LAB_1002ff520;
                        }
                        uVar9 = _createMobileActivationError
                                          ("handle_recert",0x1178,
                                           &cf_com_apple_MobileActivation_ErrorDomain,
                                           0xffffffffffffffff,local_b0,
                                           &cf_Failedtostoreactivationidentity_);
                      }
                    }
                  }
                }
                else {
                  uVar9 = _createMobileActivationError
                                    ("handle_recert",0x1154,
                                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                     local_a0,&cf_Couldnotverifyrecordwithproductioncertificates_);
                }
              }
            }
          }
        }
      }
    }
  }
  if (param_4 == (undefined8 *)0x0) {
    local_d0 = 0;
  }
  else {
    uVar9 = _objc_retainAutorelease(uVar9);
    local_d0 = 0;
    *param_4 = uVar9;
  }
LAB_1002ff520:
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return local_d0;
}

