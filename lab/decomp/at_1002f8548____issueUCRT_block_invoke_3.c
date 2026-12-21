// function: ___issueUCRT_block_invoke_3 @ 1002f8548
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___issueUCRT_block_invoke_3(long param_1)

{
  ID IVar1;
  ID IVar2;
  ulong uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  cfstringStruct *pcVar7;
  undefined8 in_x7;
  long lVar8;
  undefined8 *puVar9;
  undefined8 local_60;
  undefined8 local_58;
  
  lVar8 = *(long *)(param_1 + 0x68);
  if (lVar8 == 200) {
    if (*(long *)(param_1 + 0x28) == 0) {
      uVar6 = *(undefined8 *)(param_1 + 0x20);
      pcVar7 = &cf_Invalidserverresponse_;
      uVar4 = 0xbc4;
      goto LAB_1002f888c;
    }
    IVar1 = objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x30),&cf_Date);
    if (IVar1 != 0) {
      IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_1003fb210);
      if (IVar2 == 0) {
        uVar4 = _createMobileActivationError
                          ("issueUCRT_block_invoke_3",0xbd0,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                           &cf_Failedtoallocatedateformatter_);
        *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28) = uVar4;
      }
      else {
        puVar9 = (undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28);
        local_58 = *puVar9;
        IVar1 = NSDateFormatter::dateFromServerString_withError_(IVar2,IVar1,&local_58);
        *puVar9 = local_58;
        if (IVar1 == 0) {
          uVar4 = _createMobileActivationError
                            ("issueUCRT_block_invoke_3",0xbd6,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                             *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28),
                             &cf_Failedtoconvertdatestring_);
          *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28) = uVar4;
        }
        else {
          IVar2 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
          IVar2 = GestaltHlpr::copyAnswer_(IVar2,(__CFString *)&cf_BuildVersion);
          lVar8 = _isNSString(IVar2);
          if (lVar8 == 0) {
            pcVar7 = &cf_FailedtoretrieveOSbuild_;
            uVar4 = 0xbdc;
            uVar6 = 0;
          }
          else {
            objc_stub::setObject_forKeyedSubscript_
                      (*(ID *)(param_1 + 0x38),IVar1,&cf_ServerResponseDate);
            puVar9 = (undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28);
            local_60 = *puVar9;
            uVar3 = _storeUCRT(*(undefined8 *)(param_1 + 0x40),*(undefined8 *)(param_1 + 0x28),
                               *(undefined8 *)(param_1 + 0x38),&local_60);
            *puVar9 = local_60;
            if ((uVar3 & 1) != 0) {
              _data_ark_set(*(undefined8 *)(param_1 + 0x40),0,&cf_UCRTOOBLastPerformed,IVar2,1);
              _data_ark_remove(*(undefined8 *)(param_1 + 0x40),0,&cf_UCRTOOBForbiddenCount);
              _data_ark_remove(*(undefined8 *)(param_1 + 0x40),0,&cf_UCRTOOBRetryAttempt);
              _data_ark_remove(*(undefined8 *)(param_1 + 0x40),0,&cf_UCRTUpgradeRequired);
              _data_ark_remove(*(undefined8 *)(param_1 + 0x40),0,&cf_UCRTHealingRequired);
              _data_ark_remove(*(undefined8 *)(param_1 + 0x40),0,&cf_UIKUpgradeRequired);
              goto LAB_1002f88b0;
            }
            uVar6 = *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28);
            pcVar7 = &cf_FailedtostoreUCRT_;
            uVar4 = 0xbe5;
          }
          uVar4 = _createMobileActivationError
                            ("issueUCRT_block_invoke_3",uVar4,
                             &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,uVar6,
                             pcVar7);
          *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28) = uVar4;
        }
      }
      goto LAB_1002f88b0;
    }
    pcVar7 = &cf_Failedtoretrieveserverresponsedate_;
    uVar4 = 0xbca;
    uVar5 = 0xffffffffffffffff;
    uVar6 = 0;
  }
  else {
    if (lVar8 == 0) {
      uVar6 = *(undefined8 *)(param_1 + 0x20);
      pcVar7 = &cf_Networkcommunicationerror_;
      uVar4 = 0xbbc;
    }
    else {
      if (lVar8 != -1) {
        uVar4 = *(undefined8 *)(param_1 + 0x20);
        NSHTTPURLResponse::localizedStringForStatusCode_
                  ((ID)PTR__OBJC_CLASS___NSHTTPURLResponse_1003fb058,lVar8);
        uVar4 = _createMobileActivationError
                          ("issueUCRT_block_invoke_3",0xbbf,
                           &cf_com_apple_MobileActivation_ServerErrorDomain,lVar8,uVar4,
                           &cf_Servererror__ld____);
        NSHTTPURLResponse::localizedStringForStatusCode_
                  ((ID)PTR__OBJC_CLASS___NSHTTPURLResponse_1003fb058,*(undefined8 *)(param_1 + 0x68)
                  );
        uVar4 = _createMobileActivationError
                          ("issueUCRT_block_invoke_3",0xbbf,
                           &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffa,uVar4,
                           &cf_Servererror__ld____);
        *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28) = uVar4;
        goto LAB_1002f88b0;
      }
      uVar6 = *(undefined8 *)(param_1 + 0x20);
      pcVar7 = &cf_Internalerror_;
      uVar4 = 0xbb9;
    }
LAB_1002f888c:
    uVar5 = 0xfffffffffffffffa;
  }
  uVar4 = _createMobileActivationError
                    ("issueUCRT_block_invoke_3",uVar4,&cf_com_apple_MobileActivation_ErrorDomain,
                     uVar5,uVar6,pcVar7);
  *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28) = uVar4;
LAB_1002f88b0:
  lVar8 = *(long *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28);
  if ((lVar8 != 0) && (*(long *)(param_1 + 0x68) != 0)) {
    _writeSplunkLog(*(undefined8 *)(param_1 + 0x40),0x20,*(long *)(param_1 + 0x68),
                    "issueUCRT_block_invoke_3",0xbf7,*(undefined8 *)(param_1 + 0x48),&cf___,in_x7,
                    lVar8);
  }
  _data_ark_set(*(undefined8 *)(param_1 + 0x40),0,&cf_UCRTIssuanceInFlight,
                PTR____kCFBooleanFalse_1003fb190,0);
  lVar8 = *(long *)(param_1 + 0x50);
  if (lVar8 != 0) {
    (**(code **)(lVar8 + 0x10))
              (lVar8,*(undefined8 *)(*(long *)(*(long *)(param_1 + 0x60) + 8) + 0x28),
               *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x28));
  }
  return;
}

