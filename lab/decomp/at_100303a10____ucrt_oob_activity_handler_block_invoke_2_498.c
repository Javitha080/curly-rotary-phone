// function: ___ucrt_oob_activity_handler_block_invoke_2.498 @ 100303a10
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */

undefined8 ___ucrt_oob_activity_handler_block_invoke_2_498(long param_1)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined8 uVar4;
  long lVar5;
  ID IVar6;
  ID IVar7;
  ID self;
  ID IVar8;
  ID IVar9;
  ulong uVar10;
  undefined **self_00;
  undefined8 uVar11;
  cfstringStruct *pcVar12;
  undefined8 in_x7;
  double dVar13;
  uint local_80;
  ID local_7c;
  ID local_70;
  ID local_68;
  
  uVar4 = _data_ark_copy(*(undefined8 *)(param_1 + 0x20),0,&cf_UIKUpgradeRequired);
  *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x28) = uVar4;
  lVar5 = _isNSNumber(*(undefined8 *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x28));
  puVar2 = PTR____kCFBooleanFalse_1003fb190;
  if (lVar5 == 0) {
    *(undefined **)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x28) =
         PTR____kCFBooleanFalse_1003fb190;
  }
  uVar4 = _data_ark_copy(*(undefined8 *)(param_1 + 0x20),0);
  *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x28) = uVar4;
  lVar5 = _isNSNumber(*(undefined8 *)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x28));
  if (lVar5 == 0) {
    *(undefined **)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x28) = puVar2;
  }
  uVar4 = _data_ark_copy(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTHealingRequired);
  *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x50) + 8) + 0x28) = uVar4;
  lVar5 = _isNSNumber(*(undefined8 *)(*(long *)(*(long *)(param_1 + 0x50) + 8) + 0x28));
  if (lVar5 == 0) {
    *(undefined **)(*(long *)(*(long *)(param_1 + 0x50) + 8) + 0x28) = puVar2;
  }
  iVar3 = _ucrtOOBAlreadyPerformed(*(undefined8 *)(param_1 + 0x20));
  if ((((iVar3 == 0) ||
       (IVar6 = objc_stub::boolValue(*(ID *)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x28)),
       (IVar6 & 1) != 0)) ||
      (IVar6 = objc_stub::boolValue(*(ID *)(*(long *)(*(long *)(param_1 + 0x50) + 8) + 0x28)),
      (IVar6 & 1) != 0)) ||
     (IVar6 = objc_stub::boolValue(*(ID *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x28)),
     (int)IVar6 != 0)) {
    uVar4 = _data_ark_copy(*(undefined8 *)(param_1 + 0x20),0,&cf_ActivationState);
    uVar4 = _isNSString(uVar4);
    *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28) = uVar4;
    IVar6 = objc_stub::isEqualToString_
                      (*(ID *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28),&cf_Activated);
    if ((int)IVar6 != 0) {
      lVar5 = *(long *)(param_1 + 0x80);
      if (lVar5 == 200) {
        if (*(long *)(param_1 + 0x30) == 0) {
          uVar11 = *(undefined8 *)(param_1 + 0x28);
          pcVar12 = &cf_Invalidserverresponse_;
          uVar4 = 0x14ec;
LAB_100304048:
          IVar9 = _createMobileActivationError
                            ("ucrt_oob_activity_handler_block_invoke_2",uVar4,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffa,uVar11,
                             pcVar12);
          IVar6 = IVar9;
          goto LAB_100304070;
        }
        IVar6 = objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x38),&cf_Date);
        if (IVar6 == 0) {
          IVar9 = _createMobileActivationError
                            ("ucrt_oob_activity_handler_block_invoke_2",0x14f2,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                             &cf_Failedtoretrieveserverresponsedate_);
          IVar6 = IVar9;
          goto LAB_100304070;
        }
        IVar9 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_1003fb210);
        if (IVar9 == 0) {
          IVar9 = _createMobileActivationError
                            ("ucrt_oob_activity_handler_block_invoke_2",0x14f8,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                             &cf_Failedtoallocatedateformatter_);
          IVar6 = IVar9;
          goto LAB_100304070;
        }
        local_68 = 0;
        IVar9 = NSDateFormatter::dateFromServerString_withError_(IVar9,IVar6,&local_68);
        IVar6 = local_68;
        if (IVar9 == 0) {
          IVar6 = _createMobileActivationError
                            ("ucrt_oob_activity_handler_block_invoke_2",0x14fe,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_68,
                             &cf_Failedtoconvertdatestring_);
          IVar9 = 0;
          goto LAB_100304070;
        }
        IVar7 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
        IVar7 = GestaltHlpr::copyAnswer_(IVar7,(__CFString *)&cf_BuildVersion);
        lVar5 = _isNSString(IVar7);
        if (lVar5 == 0) {
          IVar6 = _createMobileActivationError
                            ("ucrt_oob_activity_handler_block_invoke_2",0x1504,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                             &cf_FailedtoretrieveOSbuild_);
        }
        else {
          self = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableDictionary_1003fb160);
          if (self != 0) {
            IVar8 = NSNumber::numberWithInt_
                              ((ID)PTR__OBJC_CLASS___NSNumber_1003fb240,
                               (ulong)(*(byte *)(param_1 + 0x88) ^ 1));
            NSMutableDictionary::setObject_forKeyedSubscript_(self,IVar8,&cf_UseCommittedUIK);
            NSMutableDictionary::setObject_forKeyedSubscript_(self,IVar9,&cf_ServerResponseDate);
            local_70 = IVar6;
            uVar10 = _storeUCRT(*(undefined8 *)(param_1 + 0x20),*(undefined8 *)(param_1 + 0x30),self
                                ,&local_70);
            IVar6 = local_70;
            if ((uVar10 & 1) == 0) {
              IVar6 = _createMobileActivationError
                                ("ucrt_oob_activity_handler_block_invoke_2",0x1514,
                                 &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                                 local_70,&cf_FailedtostoreUCRT_);
              IVar9 = 0;
              bVar1 = false;
            }
            else {
              _data_ark_set(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTOOBLastPerformed,IVar7,1);
              _data_ark_remove(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTOOBForbiddenCount);
              _data_ark_remove(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTOOBRetryAttempt);
              uVar4 = _copyLoggingHandle();
              iVar3 = _os_log_type_enabled(uVar4,0);
              if (iVar3 != 0) {
                local_80 = local_80 & 0xffff0000;
                __os_log_impl(0x100000000,uVar4,0,"Successfully performed UCRT OOB.",&local_80,2);
              }
              IVar9 = 0;
              bVar1 = true;
            }
            goto LAB_100304078;
          }
          IVar6 = _createMobileActivationError
                            ("ucrt_oob_activity_handler_block_invoke_2",0x150a,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                             &cf_Failedtoallocatedictionary_);
        }
        IVar9 = 0;
        bVar1 = false;
      }
      else {
        if (lVar5 == 0) {
          IVar9 = _createMobileActivationError
                            ("ucrt_oob_activity_handler_block_invoke_2",0x14c2,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffa,
                             *(undefined8 *)(param_1 + 0x28),&cf_Networkcommunicationerror_);
          IVar6 = IVar9;
        }
        else {
          if (lVar5 == -1) {
            uVar11 = *(undefined8 *)(param_1 + 0x28);
            pcVar12 = &cf_Internalerror_;
            uVar4 = 0x14bf;
            goto LAB_100304048;
          }
          uVar4 = *(undefined8 *)(param_1 + 0x28);
          NSHTTPURLResponse::localizedStringForStatusCode_
                    ((ID)PTR__OBJC_CLASS___NSHTTPURLResponse_1003fb058,lVar5);
          uVar11 = _createMobileActivationError
                             ("ucrt_oob_activity_handler_block_invoke_2",0x14c5,
                              &cf_com_apple_MobileActivation_ServerErrorDomain,lVar5,uVar4,
                              &cf_Servererror__ld____);
          uVar4 = 0xfffffffffffffffa;
          if (*(long *)(param_1 + 0x80) == 0x193) {
            uVar4 = 0xfffffffffffffffb;
          }
          NSHTTPURLResponse::localizedStringForStatusCode_
                    ((ID)PTR__OBJC_CLASS___NSHTTPURLResponse_1003fb058,*(long *)(param_1 + 0x80));
          IVar6 = _createMobileActivationError
                            ("ucrt_oob_activity_handler_block_invoke_2",0x14c5,
                             &cf_com_apple_MobileActivation_ErrorDomain,uVar4,uVar11,
                             &cf_Servererror__ld____);
          IVar9 = 0;
          if (*(long *)(param_1 + 0x80) == 500) {
            if (*(char *)(param_1 + 0x88) == '\x01') {
              IVar9 = _data_ark_copy(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTOOBForbiddenCount);
              lVar5 = _isNSNumber();
              puVar2 = PTR__OBJC_CLASS___NSNumber_1003fb240;
              if (lVar5 == 0) {
                self_00 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9dd8;
              }
              else {
                IVar9 = objc_stub::unsignedLongLongValue(IVar9);
                self_00 = (undefined **)NSNumber::numberWithUnsignedLongLong_((ID)puVar2,IVar9 + 1);
              }
              _data_ark_set(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTOOBForbiddenCount,self_00,1);
              IVar9 = NSConstantIntegerNumber::unsignedLongLongValue((ID)self_00);
              if (10 < IVar9) {
                IVar9 = _data_ark_set(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTOOBForbidden,
                                      PTR____kCFBooleanTrue_1003fb198,1);
                goto LAB_100304550;
              }
            }
          }
          else if (*(long *)(param_1 + 0x80) == 0x193) {
            if (((*(byte *)(param_1 + 0x88) & 1) != 0) || (*(char *)(param_1 + 0x89) != '\x01')) {
              IVar9 = _data_ark_set(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTOOBForbidden,
                                    PTR____kCFBooleanTrue_1003fb198,1);
LAB_100304550:
              bVar1 = true;
              *(undefined1 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x18) = 1;
              goto LAB_100304078;
            }
            IVar9 = _data_ark_set(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTHealingRequired,
                                  PTR____kCFBooleanTrue_1003fb198,1);
          }
        }
LAB_100304070:
        bVar1 = false;
      }
LAB_100304078:
      if (IVar6 != 0) {
        uVar4 = _copyLoggingHandle(IVar9);
        iVar3 = _os_log_type_enabled(uVar4,0);
        if (iVar3 != 0) {
          local_80 = 0x8420102;
          local_7c = IVar6;
          __os_log_impl(0x100000000,uVar4,0,"Failed to perform UCRT OOB: %{public}@",&local_80,0xc);
        }
        if ((*(long *)(param_1 + 0x80) != 0) &&
           (uVar10 = _mobileactivationErrorHasDomainAndErrorCode
                               (IVar6,&cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffea)
           , (uVar10 & 1) == 0)) {
          uVar4 = 0x1f;
          if (*(char *)(param_1 + 0x88) == '\0') {
            uVar4 = 0xf;
          }
          _writeSplunkLog(*(undefined8 *)(param_1 + 0x20),uVar4,*(undefined8 *)(param_1 + 0x80),
                          "ucrt_oob_activity_handler_block_invoke",0x1528,0,&cf___,in_x7,IVar6);
        }
      }
      if (!bVar1) {
        uVar4 = _data_ark_copy(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTOOBRetryAttempt);
        *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x68) + 8) + 0x28) = uVar4;
        lVar5 = _isNSNumber(*(undefined8 *)(*(long *)(*(long *)(param_1 + 0x68) + 8) + 0x28));
        if (lVar5 == 0) {
          *(undefined ***)(*(long *)(*(long *)(param_1 + 0x68) + 8) + 0x28) =
               &PTR__OBJC_CLASS___NSConstantIntegerNumber_1003f9dd8;
        }
        objc_stub::doubleValue(*(ID *)(*(long *)(*(long *)(param_1 + 0x68) + 8) + 0x28));
        dVar13 = (double)_exp2();
        *(int *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x18) = (int)(dVar13 * 60.0);
        uVar4 = _copyLoggingHandle();
        iVar3 = _os_log_type_enabled(uVar4,0);
        if (iVar3 != 0) {
          local_80 = 0x4000100;
          local_7c = CONCAT44(local_7c._4_4_,
                              *(undefined4 *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x18));
          __os_log_impl(0x100000000,uVar4,0,"Rescheduling UCRT OOB for %d seconds.",&local_80,8);
        }
        uVar4 = *(undefined8 *)(param_1 + 0x20);
        IVar6 = objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd_UCRT_OOB);
        _scheduleXPCActivity
                  (uVar4,IVar6,*(undefined4 *)(*(long *)(*(long *)(param_1 + 0x70) + 8) + 0x18),1,
                   0x3000,0x1000,&___block_literal_global_501);
        goto LAB_1003042e0;
      }
    }
  }
  if ((*(byte *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x18) & 1) == 0) {
    _data_ark_remove(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTUpgradeRequired);
    _data_ark_remove(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTHealingRequired);
    _data_ark_remove(*(undefined8 *)(param_1 + 0x20),0,&cf_UIKUpgradeRequired);
  }
LAB_1003042e0:
  _data_ark_set(*(undefined8 *)(param_1 + 0x20),0,&cf_UCRTIssuanceInFlight,
                PTR____kCFBooleanFalse_1003fb190,0);
  *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x78) + 8) + 0x28) = 0;
  return 0;
}

