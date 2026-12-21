// function: ____performUCRTOOB_block_invoke @ 10030a6f8
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 ____performUCRTOOB_block_invoke(long param_1)

{
  undefined *self;
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  ID IVar4;
  ID IVar5;
  ulong uVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  cfstringStruct *pcVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  double extraout_d0;
  ID local_a8;
  undefined8 local_98;
  undefined8 local_90;
  undefined8 local_88;
  ID local_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  
  local_68 = 0xffffffffffffffff;
  if (((*(long *)(param_1 + 0x20) == 0) || (*(long *)(param_1 + 0x28) == 0)) ||
     (*(long *)(param_1 + 0x38) == 0)) {
    uVar3 = _createMobileActivationError
                      ("_performUCRTOOB_block_invoke",0x2fc,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                       &cf_Invalidinput_s__);
LAB_10030a810:
    uVar12 = 0;
    uVar11 = 0;
    goto LAB_10030a828;
  }
  iVar1 = _is_product_cellular();
  if (iVar1 == 0) {
    uVar3 = 0;
  }
  else {
    local_70 = 0;
    lVar2 = _copy_baseband_request_info(*(undefined8 *)(param_1 + 0x20),0,&local_70);
    uVar3 = local_70;
    if (lVar2 == 0) {
      uVar3 = _createMobileActivationError
                        ("_performUCRTOOB_block_invoke",0x305,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffea,local_70,
                         &cf_Failedtocopybasebandinfo_);
      goto LAB_10030a810;
    }
  }
  IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSUserDefaults_1003fb180);
  IVar4 = NSUserDefaults::persistentDomainForName_(IVar4,&cf_com_apple_mobileactivationd);
  IVar5 = objc_stub::objectForKeyedSubscript_(*(ID *)(param_1 + 0x30),&cf_NetworkTimeoutInterval);
  lVar2 = _isNSNumber(IVar5);
  if (lVar2 == 0) {
    local_a8 = 0;
  }
  else {
    local_a8 = objc_stub::objectForKeyedSubscript_
                         (*(ID *)(param_1 + 0x30),&cf_NetworkTimeoutInterval);
    objc_stub::doubleValue(local_a8);
    if (extraout_d0 <= 0.0) {
      uVar3 = _createMobileActivationError
                        ("_performUCRTOOB_block_invoke",0x310,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                         &cf_Invalidnetworktimeoutrequested___);
      uVar12 = 0;
      uVar11 = 0;
      goto LAB_10030a828;
    }
  }
  local_78 = uVar3;
  lVar2 = _create_ucrt_info(*(undefined8 *)(param_1 + 0x20),*(undefined8 *)(param_1 + 0x30),
                            &local_78);
  if (lVar2 == 0) {
    uVar3 = _createMobileActivationError
                      ("_performUCRTOOB_block_invoke",0x317,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_78,
                       &cf_FailedtocreateUCRTinfo_);
  }
  else {
    local_88 = local_78;
    local_80 = 0;
    uVar6 = _createXMLRequest(lVar2,&local_80,&local_88);
    IVar5 = local_80;
    uVar3 = local_88;
    if ((uVar6 & 1) != 0) {
      IVar7 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
      IVar7 = GestaltHlpr::copyAnswer_(IVar7,(__CFString *)&cf_UniqueDeviceID);
      lVar2 = _isNSString(IVar7);
      if (lVar2 == 0) {
        pcVar10 = &cf_Failedtoquery___;
        uVar3 = 0x322;
      }
      else {
        IVar8 = _objc_alloc(PTR__OBJC_CLASS___NSString_1003fb258);
        IVar8 = NSString::initWithFormat_(IVar8,&cf______);
        if (IVar8 != 0) {
          IVar9 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_1003fb178,_UCRT_OOB_URL);
          objc_stub::setURL_(IVar5,IVar9);
          objc_stub::setValue_forHTTPHeaderField_(IVar5,IVar8,&cf_User_Agent);
          objc_stub::setValue_forHTTPHeaderField_(IVar5,IVar7,&cf_x_jmet_deviceid);
          if (local_a8 != 0) {
            objc_stub::doubleValue(local_a8);
            objc_stub::setTimeoutInterval_(IVar5);
          }
          iVar1 = _is_internal_build();
          if (iVar1 == 0) {
LAB_10030adb4:
            uVar12 = 0;
          }
          else {
            IVar7 = NSUserDefaults::objectForKeyedSubscript_(IVar4,&cf_UCRTOOBOverrideURL);
            lVar2 = _isNSString(IVar7);
            self = PTR__OBJC_CLASS___NSURL_1003fb178;
            if (lVar2 != 0) {
              IVar7 = NSUserDefaults::objectForKeyedSubscript_(IVar4,&cf_UCRTOOBOverrideURL);
              IVar7 = NSURL::URLWithString_((ID)self,IVar7);
              objc_stub::setURL_(IVar5,IVar7);
            }
            IVar7 = NSUserDefaults::objectForKeyedSubscript_(IVar4,&cf_UseReverseProxy);
            lVar2 = _isNSNumber(IVar7);
            if (lVar2 == 0) goto LAB_10030adb4;
            IVar4 = NSUserDefaults::objectForKeyedSubscript_(IVar4,&cf_UseReverseProxy);
            IVar4 = NSUserDefaults::boolValue(IVar4);
            if ((int)IVar4 == 0) goto LAB_10030adb4;
            uVar12 = _copyReverseProxyDictionary(0,0,0);
          }
          IVar4 = _formatURLRequest(IVar5);
          IVar7 = _copy_log_directory_path();
          IVar7 = objc_stub::stringByAppendingPathComponent_(IVar7,&cf_ucrt_oob_request_txt);
          objc_stub::writeToFile_atomically_encoding_error_(IVar4,IVar7,0,4,0);
          local_98 = uVar3;
          local_90 = 0;
          uVar11 = _talkToServerWithError(IVar5,0,0,uVar12,&local_90,&local_68,&local_98);
          uVar12 = local_90;
          uVar3 = local_98;
          IVar4 = _formatURLResponse(uVar11,local_68,local_90);
          IVar5 = _copy_log_directory_path();
          IVar5 = objc_stub::stringByAppendingPathComponent_(IVar5,&cf_ucrt_oob_response_txt);
          objc_stub::writeToFile_atomically_encoding_error_(IVar4,IVar5,0,4,0);
          goto LAB_10030a828;
        }
        pcVar10 = &cf_Failedtocreateuseragentstring_;
        uVar3 = 0x328;
      }
      uVar3 = _createMobileActivationError
                        ("_performUCRTOOB_block_invoke",uVar3,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,pcVar10);
      uVar12 = 0;
      uVar11 = 0;
      goto LAB_10030a828;
    }
    uVar3 = _createMobileActivationError
                      ("_performUCRTOOB_block_invoke",0x31c,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                       &cf_Failedtocreaterequest_);
  }
  uVar12 = 0;
  uVar11 = 0;
LAB_10030a828:
  lVar2 = *(long *)(param_1 + 0x38);
  if (lVar2 != 0) {
    (**(code **)(lVar2 + 0x10))(lVar2,uVar11,uVar12,local_68,uVar3);
  }
  return 0;
}

