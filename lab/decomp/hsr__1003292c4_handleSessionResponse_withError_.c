// function: handleSessionResponse:withError: @ 1003292c4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x20 bytes */

bool MobileActivationDaemon::handleSessionResponse_withError_
               (ID param_1,SEL param_2,ID param_3,ID *param_4)

{
  undefined8 *puVar1;
  int iVar2;
  ID IVar3;
  ID IVar4;
  long lVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  undefined8 in_x6;
  undefined8 in_x7;
  undefined8 uVar10;
  bool bVar11;
  undefined *local_1d8;
  undefined8 local_1d0;
  code *local_1c8;
  undefined *puStack_1c0;
  ID local_1b8;
  ID local_1b0;
  ID local_1a8;
  undefined8 *local_1a0;
  undefined8 *local_198;
  undefined *local_190;
  undefined8 local_188;
  code *local_180;
  undefined *puStack_178;
  ID local_170;
  ID local_168;
  ID IStack_160;
  ID local_158;
  undefined8 *local_150;
  undefined8 *puStack_148;
  undefined8 *local_140;
  undefined8 *local_138;
  undefined8 local_130;
  undefined8 local_128;
  undefined8 *puStack_120;
  undefined8 local_118;
  undefined4 local_110;
  undefined8 local_108;
  undefined8 *puStack_100;
  undefined8 local_f8;
  code *local_f0;
  code *local_e8;
  undefined8 local_e0;
  undefined8 local_d8;
  undefined8 *local_d0;
  undefined8 local_c8;
  code *local_c0;
  code *local_b8;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 *local_a0;
  undefined8 local_98;
  code *local_90;
  code *local_88;
  undefined8 local_80;
  
  local_a0 = &local_a8;
  local_a8 = 0;
  local_98 = 0x3032000000;
  local_90 = ___Block_byref_object_copy_;
  local_88 = ___Block_byref_object_dispose_;
  local_80 = 0;
  local_d0 = &local_d8;
  local_d8 = 0;
  local_c8 = 0x3032000000;
  local_c0 = ___Block_byref_object_copy_;
  local_b8 = ___Block_byref_object_dispose_;
  local_b0 = 0;
  puStack_100 = &local_108;
  local_108 = 0;
  local_f8 = 0x3032000000;
  local_f0 = ___Block_byref_object_copy_;
  local_e8 = ___Block_byref_object_dispose_;
  local_e0 = 0;
  puStack_120 = &local_128;
  local_128 = 0;
  local_118 = 0x2020000000;
  local_110 = 0;
  IVar3 = xpcQueue(param_1);
  _dispatch_assert_queue_not_V2(IVar3);
  if (param_3 == 0) {
    uVar10 = _createMobileActivationError
                       ("-[MobileActivationDaemon handleSessionResponse:withError:]",0x15b,
                        &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                        &cf_Invalidinput_);
LAB_100329820:
    local_a0[5] = uVar10;
  }
  else {
    IVar3 = _objc_alloc(&objc::class_t::MACollectionInterface);
    IVar4 = dark(param_1);
    IVar3 = MACollectionInterface::initWithContext_(IVar3,IVar4);
    if (IVar3 == 0) {
      uVar10 = _createMobileActivationError
                         ("-[MobileActivationDaemon handleSessionResponse:withError:]",0x161,
                          &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                          &cf_Failedtocreatecollectioninterface_);
      goto LAB_100329820;
    }
    IVar4 = GestaltHlpr::getSharedInstance((ID)PTR_GestaltHlpr_1003fb040);
    IVar4 = GestaltHlpr::copyAnswer_(IVar4,(__CFString *)&cf_BuildVersion);
    lVar5 = _isNSString(IVar4);
    puVar1 = local_a0;
    if (lVar5 != 0) {
      local_130 = 0;
      IVar6 = NSPropertyListSerialization::propertyListWithData_options_format_error_
                        ((ID)PTR__OBJC_CLASS___NSPropertyListSerialization_1003fb248,param_3,0,0,
                         &local_130);
      puVar1[5] = local_130;
      lVar5 = _isNSDictionary(IVar6);
      if (lVar5 == 0) {
        uVar10 = _createMobileActivationError
                           ("-[MobileActivationDaemon handleSessionResponse:withError:]",0x170,
                            &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                            local_a0[5],&cf_Failedtodecodesessiondata_);
        local_a0[5] = uVar10;
        bVar11 = 0;
      }
      else {
        iVar2 = _is_internal_build(0);
        if (iVar2 != 0) {
          _dictionary_to_xml(IVar6);
          _maLog("-[MobileActivationDaemon handleSessionResponse:withError:]",0,
                 &cf_Sessionmessage___);
        }
        IVar7 = NSPropertyListSerialization::objectForKeyedSubscript_
                          (IVar6,&cf_HandshakeResponseMessage);
        IVar8 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar6,&cf_serverKP);
        IVar9 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar6,&cf_SUInfo);
        IVar6 = NSPropertyListSerialization::objectForKeyedSubscript_(IVar6,&cf_FDRBlob);
        uVar10 = local_d0[5];
        local_d0[5] = IVar6;
        lVar5 = _isNSData(uVar10,IVar7);
        if ((((lVar5 == 0) || (lVar5 = _isNSData(IVar8), lVar5 == 0)) ||
            (lVar5 = _isNSData(IVar9), lVar5 == 0)) || (lVar5 = _isNSData(local_d0[5]), lVar5 == 0))
        {
          uVar10 = _createMobileActivationError
                             ("-[MobileActivationDaemon handleSessionResponse:withError:]",0x17e,
                              &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                              &cf_Invalidsessionresponse_);
          local_a0[5] = uVar10;
        }
        else {
          IVar6 = xpcQueue(param_1);
          local_190 = PTR___NSConcreteStackBlock_1003fb498;
          local_188 = 0xc2000000;
          local_180 = ___58__MobileActivationDaemon_handleSessionResponse_withError___block_invoke;
          puStack_178 = &___block_descriptor_96_e8_32s40s48s56s64r72r80r88r_e5_v8__0l;
          local_150 = &local_108;
          puStack_148 = &local_d8;
          local_140 = &local_a8;
          local_138 = &local_128;
          local_170 = IVar3;
          local_168 = IVar9;
          IStack_160 = param_1;
          local_158 = IVar4;
          _dispatch_sync(IVar6,&local_190);
          if (local_a0[5] == 0) {
            IVar3 = sessionQueue(param_1);
            local_1d8 = PTR___NSConcreteStackBlock_1003fb498;
            local_1d0 = 0xc2000000;
            local_1c8 = 
            ___58__MobileActivationDaemon_handleSessionResponse_withError___block_invoke_153;
            puStack_1c0 = &___block_descriptor_72_e8_32s40s48s56r64r_e5_v8__0l;
            local_1a0 = &local_a8;
            local_198 = &local_128;
            local_1b8 = param_1;
            local_1b0 = IVar7;
            local_1a8 = IVar8;
            _dispatch_sync(IVar3,&local_1d8);
            bVar11 = (bool)(local_a0[5] == 0);
            goto LAB_100329850;
          }
        }
        bVar11 = 0;
      }
      goto LAB_100329850;
    }
    uVar10 = _createMobileActivationError
                       ("-[MobileActivationDaemon handleSessionResponse:withError:]",0x167,
                        &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                        &cf_Failedtoretrieve___,in_x6,in_x7,&cf_BuildVersion);
    local_a0[5] = uVar10;
  }
  bVar11 = 0;
LAB_100329850:
  if ((param_4 != (ID *)0x0) && (bVar11 == 0)) {
    IVar3 = _objc_retainAutorelease(local_a0[5]);
    *param_4 = IVar3;
  }
  __Block_object_dispose(&local_128,8);
  __Block_object_dispose(&local_108,8);
  __Block_object_dispose(&local_d8,8);
  __Block_object_dispose(&local_a8,8);
  return bVar11;
}

