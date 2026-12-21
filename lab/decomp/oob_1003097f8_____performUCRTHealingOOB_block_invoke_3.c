// function: ____performUCRTHealingOOB_block_invoke_3 @ 1003097f8
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ____performUCRTHealingOOB_block_invoke_3(long param_1)

{
  undefined *self;
  uint uVar1;
  int iVar2;
  ID IVar3;
  ID IVar4;
  long lVar5;
  long lVar6;
  ID IVar7;
  ID IVar8;
  long lVar9;
  undefined8 uVar10;
  cfstringStruct *pcVar11;
  undefined8 *puVar12;
  undefined8 *puVar13;
  undefined8 local_f0;
  undefined8 local_e0;
  undefined8 local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  long local_a8;
  cfstringStruct *local_a0;
  cfstringStruct *pcStack_98;
  cfstringStruct *local_90;
  ID local_88;
  ID IStack_80;
  long local_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  local_a8 = 0;
  if (*(long *)(param_1 + 0x20) != 0) {
    *(long *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = *(long *)(param_1 + 0x20);
    goto LAB_100309e90;
  }
  IVar3 = objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x28),&cf_RKCertification);
  lVar9 = _isNSArray();
  if ((lVar9 != 0) && (IVar4 = objc_stub::count(IVar3), IVar4 == 2)) {
    IVar4 = objc_stub::objectAtIndexedSubscript_(IVar3,0);
    lVar9 = _isNSData(IVar4);
    if (lVar9 != 0) {
      IVar4 = objc_stub::objectAtIndexedSubscript_(IVar3,1);
      lVar9 = _isNSData(IVar4);
      if (lVar9 != 0) {
        IVar4 = objc_stub::objectAtIndexedSubscript_(IVar3,0);
        puVar13 = (undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28);
        local_b0 = *puVar13;
        lVar9 = _lockcrypto_create_pem(IVar4,"CERTIFICATE",&local_b0);
        *puVar13 = local_b0;
        if (lVar9 == 0) {
          uVar10 = _createMobileActivationError
                             ("_performUCRTHealingOOB_block_invoke_3",0x27c,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28),
                              &cf_FailedtocreatePEM_);
          *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = uVar10;
          goto LAB_100309e90;
        }
        IVar3 = objc_stub::objectAtIndexedSubscript_(IVar3,1);
        puVar13 = (undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28);
        local_b8 = *puVar13;
        lVar5 = _lockcrypto_create_pem(IVar3,"CERTIFICATE",&local_b8);
        *puVar13 = local_b8;
        if (lVar5 == 0) {
          uVar10 = _createMobileActivationError
                             ("_performUCRTHealingOOB_block_invoke_3",0x282,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28),
                              &cf_FailedtocreatePEM_);
          *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = uVar10;
          goto LAB_100309e90;
        }
        IVar3 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
        IVar3 = GestaltHlpr::copyAnswer_(IVar3,(__CFString *)&cf_UniqueDeviceID);
        lVar6 = _isNSString(IVar3);
        if (lVar6 == 0) {
          uVar10 = _createMobileActivationError
                             ("_performUCRTHealingOOB_block_invoke_3",0x288,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                              &cf_Failedtoquery___);
          *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = uVar10;
          goto LAB_100309e90;
        }
        IVar4 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
        if (IVar4 == 0) {
          uVar10 = _createMobileActivationError
                             ("_performUCRTHealingOOB_block_invoke_3",0x28e,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                              &cf_Failedtoallocatedictionary_);
          *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = uVar10;
          goto LAB_100309e90;
        }
        NSMutableDictionary::setObject_forKeyedSubscript_(IVar4,IVar3,&cf_UniqueDeviceID);
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (IVar4,*(undefined8 *)(param_1 + 0x30),&cf_ActivationLockToken);
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (IVar4,*(undefined8 *)(param_1 + 0x38),&cf_UCRTRequestInfo);
        lVar6 = *(long *)(*(long *)(param_1 + 0x60) + 8);
        local_c0 = 0;
        IVar4 = NSPropertyListSerialization::dataWithPropertyList_format_options_error_
                          ((ID)PTR__OBJC_CLASS___NSPropertyListSerialization_1003fb248,IVar4,100,0,
                           &local_c0);
        *(undefined8 *)(lVar6 + 0x28) = local_c0;
        if (IVar4 == 0) {
          uVar10 = _createMobileActivationError
                             ("_performUCRTHealingOOB_block_invoke_3",0x298,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                              *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28),
                              &cf_Couldnotconvertdictionarytoxmldata_);
          *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = uVar10;
          goto LAB_100309e90;
        }
        lVar6 = _SecKeyCreateSignature
                          (*(undefined8 *)(*(long *)(*(long *)(param_1 + 0x68) + 8) + 0x18),
                           *(undefined8 *)
                            PTR__kSecKeyAlgorithmECDSASignatureMessageX962SHA256_1003fb380,IVar4,
                           &local_a8);
        if (lVar6 == 0) {
          uVar10 = _createMobileActivationError
                             ("_performUCRTHealingOOB_block_invoke_3",0x29e,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_a8
                              ,&cf_Failedtosigndatawithrefkey_);
          *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = uVar10;
          goto LAB_100309e90;
        }
        IVar7 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableData_1003fb158);
        if (IVar7 == 0) {
          uVar10 = _createMobileActivationError
                             ("_performUCRTHealingOOB_block_invoke_3",0x2a4,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                              &cf_Failedtoallocatedata_);
          *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = uVar10;
          goto LAB_100309e90;
        }
        NSMutableData::appendData_(IVar7,lVar9);
        IVar8 = objc_stub::dataUsingEncoding_(0x1003ed228,4);
        NSMutableData::appendData_(IVar7,IVar8);
        NSMutableData::appendData_(IVar7,lVar5);
        local_a0 = &cf_UCRTRequestInfoXML;
        pcStack_98 = &cf_BAACertification;
        local_90 = &cf_BAASignature;
        local_88 = IVar4;
        IStack_80 = IVar7;
        local_78 = lVar6;
        IVar4 = NSDictionary::dictionaryWithObjects_forKeys_count_
                          ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&local_88,&local_a0,3);
        puVar13 = (undefined8 *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x28);
        local_c8 = *puVar13;
        puVar12 = (undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28);
        local_d0 = *puVar12;
        uVar1 = _createXMLRequest(IVar4,&local_c8,&local_d0);
        *puVar13 = local_c8;
        *puVar12 = local_d0;
        if ((uVar1 & 1) == 0) {
          pcVar11 = &cf_Failedtocreaterequest_;
          uVar10 = 0x2b1;
        }
        else {
          IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSString_1003fb258);
          IVar4 = NSString::initWithFormat_(IVar4,&cf______);
          if (IVar4 != 0) {
            IVar8 = *(ID *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x28);
            IVar7 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_1003fb178,_UCRT_OOB_HEAL_URL);
            objc_stub::setURL_(IVar8,IVar7);
            objc_stub::setValue_forHTTPHeaderField_
                      (*(ID *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x28),IVar4,&cf_User_Agent
                      );
            objc_stub::setValue_forHTTPHeaderField_
                      (*(ID *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x28),IVar3,
                       &cf_x_jmet_deviceid);
            if (*(ID *)(param_1 + 0x48) != 0) {
              IVar3 = *(ID *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x28);
              objc_stub::doubleValue(*(ID *)(param_1 + 0x48));
              objc_stub::setTimeoutInterval_(IVar3);
            }
            iVar2 = _is_internal_build();
            if (iVar2 == 0) {
LAB_10030a25c:
              local_f0 = 0;
            }
            else {
              objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x50));
              lVar9 = _isNSString();
              self = PTR__OBJC_CLASS___NSURL_1003fb178;
              if (lVar9 != 0) {
                IVar4 = *(ID *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x28);
                IVar3 = objc_stub::objectForKeyedSubscript_
                                  (*(ID *)(param_1 + 0x50),&cf_UCRTOOBHealOverrideURL);
                IVar3 = NSURL::URLWithString_((ID)self,IVar3);
                objc_stub::setURL_(IVar4,IVar3);
              }
              objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x50));
              lVar9 = _isNSNumber();
              if (lVar9 == 0) goto LAB_10030a25c;
              IVar3 = objc_stub::objectForKeyedSubscript_
                                (*(ID *)(param_1 + 0x50),&cf_UseReverseProxy);
              IVar3 = objc_stub::boolValue(IVar3);
              if ((int)IVar3 == 0) goto LAB_10030a25c;
              local_f0 = _copyReverseProxyDictionary(0,0,0);
            }
            IVar3 = _formatURLRequest(*(undefined8 *)
                                       (*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x28));
            IVar4 = _copy_log_directory_path();
            IVar4 = objc_stub::stringByAppendingPathComponent_(IVar4,&cf_ucrt_oob_request_txt);
            objc_stub::writeToFile_atomically_encoding_error_(IVar3,IVar4,0,4,0);
            puVar13 = (undefined8 *)(*(long *)(*(long *)(param_1 + 0x80) + 8) + 0x28);
            local_d8 = *puVar13;
            puVar12 = (undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28);
            local_e0 = *puVar12;
            uVar10 = _talkToServerWithError
                               (*(undefined8 *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x28),0,0
                                ,local_f0,&local_d8,*(long *)(*(long *)(param_1 + 0x88) + 8) + 0x18,
                                &local_e0);
            *puVar13 = local_d8;
            *puVar12 = local_e0;
            *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x78) + 8) + 0x28) = uVar10;
            IVar3 = _formatURLResponse(*(undefined8 *)
                                        (*(long *)(*(long *)(param_1 + 0x78) + 8) + 0x28),
                                       *(undefined8 *)
                                        (*(long *)(*(long *)(param_1 + 0x88) + 8) + 0x18),
                                       *(undefined8 *)
                                        (*(long *)(*(long *)(param_1 + 0x80) + 8) + 0x28));
            IVar4 = _copy_log_directory_path();
            IVar4 = objc_stub::stringByAppendingPathComponent_(IVar4,&cf_ucrt_oob_response_txt);
            objc_stub::writeToFile_atomically_encoding_error_(IVar3,IVar4,0,4,0);
            goto LAB_100309e90;
          }
          pcVar11 = &cf_Failedtocreateuseragentstring_;
          uVar10 = 0x2b7;
        }
        uVar10 = _createMobileActivationError
                           ("_performUCRTHealingOOB_block_invoke_3",uVar10,
                            &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,pcVar11)
        ;
        *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = uVar10;
        goto LAB_100309e90;
      }
    }
  }
  uVar10 = _createMobileActivationError
                     ("_performUCRTHealingOOB_block_invoke_3",0x276,
                      &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                      &cf_FailedtoretrieveBAAcertificates_);
  *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28) = uVar10;
LAB_100309e90:
  lVar9 = *(long *)(param_1 + 0x58);
  if (lVar9 != 0) {
    (**(code **)(lVar9 + 0x10))
              (lVar9,*(undefined8 *)(*(long *)(*(long *)(param_1 + 0x78) + 8) + 0x28),
               *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x80) + 8) + 0x28),
               *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x88) + 8) + 0x18),
               *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28));
  }
  if (local_a8 != 0) {
    _CFRelease();
  }
  local_a8 = 0;
  lVar9 = *(long *)(*(long *)(param_1 + 0x68) + 8);
  if (*(long *)(lVar9 + 0x18) != 0) {
    _CFRelease();
    lVar9 = *(long *)(*(long *)(param_1 + 0x68) + 8);
  }
  *(undefined8 *)(lVar9 + 0x18) = 0;
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return;
}

