// function: ___init_lockdown_server_block_invoke @ 1002e55c0
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */

void ___init_lockdown_server_block_invoke(long param_1,undefined8 param_2,ID param_3)

{
  undefined4 uVar1;
  int iVar2;
  ID IVar3;
  long lVar4;
  cfstringStruct *pcVar5;
  undefined8 uVar6;
  cfstringStruct *self;
  ID IVar7;
  ID IVar8;
  undefined8 in_x6;
  undefined8 in_x7;
  cfstringStruct *pcVar9;
  cfstringStruct *pcVar10;
  char *pcVar11;
  undefined *local_308;
  undefined8 local_300;
  code *local_2f8;
  undefined *puStack_2f0;
  cfstringStruct *local_2e8;
  undefined8 *local_2e0;
  undefined8 *puStack_2d8;
  undefined8 local_2d0;
  undefined *local_2c8;
  undefined8 local_2c0;
  code *local_2b8;
  undefined *puStack_2b0;
  cfstringStruct *local_2a8;
  undefined8 *local_2a0;
  undefined8 *puStack_298;
  undefined8 local_290;
  undefined *local_288;
  undefined8 local_280;
  code *local_278;
  undefined *puStack_270;
  cfstringStruct *local_268;
  undefined8 *local_260;
  undefined8 *puStack_258;
  undefined8 local_250;
  undefined *local_248;
  undefined8 local_240;
  code *local_238;
  undefined *puStack_230;
  cfstringStruct *local_228;
  undefined8 *local_220;
  undefined8 *puStack_218;
  undefined8 local_210;
  undefined *local_208;
  undefined8 local_200;
  code *local_1f8;
  undefined *puStack_1f0;
  cfstringStruct *local_1e8;
  undefined8 *local_1e0;
  undefined8 *puStack_1d8;
  undefined8 local_1d0;
  undefined *local_1c8;
  undefined8 local_1c0;
  code *local_1b8;
  undefined *puStack_1b0;
  cfstringStruct *local_1a8;
  undefined8 *local_1a0;
  undefined8 *puStack_198;
  undefined8 local_190;
  undefined8 local_188;
  undefined8 local_180;
  undefined *local_178;
  undefined8 local_170;
  code *local_168;
  undefined *puStack_160;
  cfstringStruct *local_158;
  undefined8 *local_150;
  undefined8 *puStack_148;
  undefined8 local_140;
  undefined *local_138;
  undefined8 local_130;
  code *local_128;
  undefined *local_120;
  cfstringStruct *local_118;
  undefined8 *local_110;
  undefined8 *local_108;
  undefined8 local_100;
  undefined8 local_f8;
  undefined8 *local_f0;
  undefined8 local_e8;
  code *local_e0;
  code *local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  undefined8 *local_c0;
  undefined8 local_b8;
  code *local_b0;
  code *local_a8;
  undefined8 local_a0;
  ID local_98;
  cfstringStruct *local_90;
  ID IStack_88;
  cfstringStruct *local_80;
  long lStack_78;
  long local_70;
  
  local_70 = *(long *)PTR____stack_chk_guard_1003fb4a8;
  local_a0 = 0;
  local_98 = 0;
  local_c0 = &local_c8;
  local_c8 = 0;
  local_b8 = 0x3032000000;
  local_b0 = ___Block_byref_object_copy_;
  local_a8 = ___Block_byref_object_dispose_;
  local_f0 = &local_f8;
  local_f8 = 0;
  local_e8 = 0x3032000000;
  local_e0 = ___Block_byref_object_copy_;
  local_d8 = ___Block_byref_object_dispose_;
  local_d0 = 0;
  if (param_3 == 0) {
LAB_1002e56d8:
    pcVar5 = &cf_unknown;
  }
  else {
    IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&local_d8,&cf_ClientName);
    lVar4 = _isNSString(IVar3);
    if (lVar4 == 0) goto LAB_1002e56d8;
    pcVar5 = (cfstringStruct *)_CFDictionaryGetValue(param_3,&cf_ClientName);
  }
  IVar3 = objc_stub::dark(*(ID *)(param_1 + 0x20));
  _data_ark_set(IVar3,0,&cf_HostProcessName,pcVar5,0);
  uVar1 = _lockdown_receive_message(param_2,&local_98);
  IVar3 = local_98;
  *(undefined4 *)(*(long *)(*(long *)(param_1 + 0x28) + 8) + 0x18) = uVar1;
  if (*(int *)(*(long *)(*(long *)(param_1 + 0x28) + 8) + 0x18) == 0) {
    lVar4 = _isNSDictionary();
    if (lVar4 == 0) {
      local_f0[5] = &cf_Error;
      uVar6 = _createMobileActivationError
                        ("init_lockdown_server_block_invoke",0x73,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                         &cf_Invalidrequest_);
      goto LAB_1002e57bc;
    }
    self = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar3,&cf_Command);
    lVar4 = _isNSString(self);
    if (lVar4 == 0) {
      local_f0[5] = &cf_Error;
      uVar6 = _createMobileActivationError
                        ("init_lockdown_server_block_invoke",0x7a,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                         &cf_Requestmissingrequiredkey___,in_x6,in_x7,&cf_Command);
      goto LAB_1002e57bc;
    }
    pcVar9 = &cf_Options;
    IVar7 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_Options);
    if (IVar7 != 0) {
      lVar4 = _isNSDictionary();
      if (lVar4 != 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(IVar7,&cf_FactoryActivation);
        lVar4 = _isNSNumber(IVar8);
        if (lVar4 == 0) goto LAB_1002e5ac4;
        IVar8 = objc_stub::objectForKeyedSubscript_(IVar7,&cf_FactoryActivation);
        IVar8 = objc_stub::boolValue(IVar8);
        iVar2 = (int)IVar8;
        goto LAB_1002e5ac8;
      }
      pcVar10 = &cf_Invalidrequestvalueforkey___;
      uVar6 = 0x82;
      pcVar11 = "init_lockdown_server_block_invoke";
LAB_1002e5cac:
      local_f0[5] = &cf_Error;
      uVar6 = _createMobileActivationError
                        (pcVar11,uVar6,&cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe
                         ,0,pcVar10,in_x6,in_x7,pcVar9);
      goto LAB_1002e57bc;
    }
LAB_1002e5ac4:
    iVar2 = 0;
LAB_1002e5ac8:
    _maLog("init_lockdown_server_block_invoke",0,&cf_Hostconnection_______);
    IVar8 = objc_stub::isEqualToString_((ID)self,&cf_CreateActivationInfoRequest);
    if (((IVar8 & 1) != 0) ||
       (IVar8 = objc_stub::isEqualToString_((ID)self,&cf_CreateTunnel1ActivationInfoRequest),
       (int)IVar8 != 0)) {
      if (iVar2 == 0) {
        IVar3 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_Value);
        uVar6 = _isNSData(IVar3);
        local_178 = PTR___NSConcreteStackBlock_1003fb498;
        local_170 = 0xc2000000;
        local_168 = ___init_lockdown_server_block_invoke_40;
        puStack_160 = &___block_descriptor_64_e8_32s40r48r_e34_v24__0__NSDictionary_8__NSError_16l;
        local_150 = &local_f8;
        puStack_148 = &local_c8;
        local_158 = pcVar5;
        local_140 = param_2;
        objc_stub::createTunnel1ActivationInfo_options_withCompletionBlock_
                  (*(ID *)(param_1 + 0x20),uVar6,IVar7,&local_178);
      }
      else {
        local_138 = PTR___NSConcreteStackBlock_1003fb498;
        local_130 = 0xc2000000;
        local_128 = ___init_lockdown_server_block_invoke_2;
        local_120 = &___block_descriptor_64_e8_32s40r48r_e34_v24__0__NSDictionary_8__NSError_16l;
        local_110 = &local_f8;
        local_108 = &local_c8;
        local_118 = pcVar5;
        local_100 = param_2;
        objc_stub::createActivationInfoWithCompletionBlock_(*(ID *)(param_1 + 0x20),&local_138);
      }
      goto LAB_1002e57f8;
    }
    IVar7 = objc_stub::isEqualToString_((ID)self,&cf_HandleActivationInfoWithSessionRequest);
    if ((int)IVar7 == 0) {
      IVar7 = objc_stub::isEqualToString_((ID)self,&cf_HandleActivationInfoRequest);
      if ((int)IVar7 == 0) {
        IVar3 = objc_stub::isEqualToString_((ID)self,&cf_DeactivateRequest);
        if ((int)IVar3 != 0) {
          local_288 = PTR___NSConcreteStackBlock_1003fb498;
          local_280 = 0xc2000000;
          local_278 = ___init_lockdown_server_block_invoke_6;
          puStack_270 = &___block_descriptor_64_e8_32s40r48r_e34_v24__0__NSDictionary_8__NSError_16l
          ;
          local_260 = &local_f8;
          puStack_258 = &local_c8;
          local_268 = pcVar5;
          local_250 = param_2;
          objc_stub::deactivateDeviceWithCompletionBlock_(*(ID *)(param_1 + 0x20),&local_288);
          goto LAB_1002e57f8;
        }
        IVar3 = objc_stub::isEqualToString_((ID)self,&cf_CreateTunnel1SessionInfoRequest);
        if ((int)IVar3 != 0) {
          local_2c8 = PTR___NSConcreteStackBlock_1003fb498;
          local_2c0 = 0xc2000000;
          local_2b8 = ___init_lockdown_server_block_invoke_7;
          puStack_2b0 = &___block_descriptor_64_e8_32s40r48r_e34_v24__0__NSDictionary_8__NSError_16l
          ;
          local_2a0 = &local_f8;
          puStack_298 = &local_c8;
          local_2a8 = pcVar5;
          local_290 = param_2;
          objc_stub::createTunnel1SessionInfoWithCompletionBlock_
                    (*(ID *)(param_1 + 0x20),&local_2c8);
          goto LAB_1002e57f8;
        }
        IVar3 = objc_stub::isEqualToString_((ID)self,&cf_GetActivationStateRequest);
        if ((int)IVar3 != 0) {
          local_308 = PTR___NSConcreteStackBlock_1003fb498;
          local_300 = 0xc2000000;
          local_2f8 = ___init_lockdown_server_block_invoke_8;
          puStack_2f0 = &___block_descriptor_64_e8_32s40r48r_e34_v24__0__NSDictionary_8__NSError_16l
          ;
          local_2e0 = &local_f8;
          puStack_2d8 = &local_c8;
          local_2e8 = pcVar5;
          local_2d0 = param_2;
          objc_stub::getActivationStateWithCompletionBlock_(*(ID *)(param_1 + 0x20),&local_308);
          goto LAB_1002e57f8;
        }
        pcVar10 = &cf_Receivedunknowncommand___;
        uVar6 = 0x138;
        pcVar11 = "init_lockdown_server_block_invoke_2";
        pcVar9 = self;
        goto LAB_1002e5cac;
      }
      IVar3 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_Value);
      lVar4 = _isNSDictionary();
      if (lVar4 != 0) {
        IVar7 = *(ID *)(param_1 + 0x20);
        local_90 = &cf_ActivationRecord;
        IStack_88 = IVar3;
        IVar3 = NSDictionary::dictionaryWithObjects_forKeys_count_
                          ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&IStack_88,&local_90,1);
        local_248 = PTR___NSConcreteStackBlock_1003fb498;
        local_240 = 0xc2000000;
        local_238 = ___init_lockdown_server_block_invoke_5;
        puStack_230 = &___block_descriptor_64_e8_32s40r48r_e34_v24__0__NSDictionary_8__NSError_16l;
        local_220 = &local_f8;
        puStack_218 = &local_c8;
        local_228 = pcVar5;
        local_210 = param_2;
        objc_stub::handleActivationInfo_withCompletionBlock_(IVar7,IVar3,&local_248);
        goto LAB_1002e57f8;
      }
      local_f0[5] = &cf_Error;
      uVar6 = _createMobileActivationError
                        ("init_lockdown_server_block_invoke_2",0xfd,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                         &cf_Requestmissingrequiredkey___,in_x6,in_x7,&cf_Value);
      goto LAB_1002e57bc;
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_Value);
    lVar4 = _isNSData();
    if (lVar4 == 0) {
      local_f0[5] = &cf_Error;
      uVar6 = _createMobileActivationError
                        ("init_lockdown_server_block_invoke_2",0xbb,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                         &cf_Requestmissingrequiredkey___,in_x6,in_x7,&cf_Value);
      goto LAB_1002e57bc;
    }
    local_180 = 0;
    lVar4 = _getActivationRecordFromData(IVar7,&local_180);
    if (lVar4 != 0) {
      IVar7 = *(ID *)(param_1 + 0x20);
      local_80 = &cf_ActivationRecord;
      lStack_78 = lVar4;
      IVar3 = NSDictionary::dictionaryWithObjects_forKeys_count_
                        ((ID)PTR__OBJC_CLASS___NSDictionary_1003fb138,&lStack_78,&local_80,1);
      local_208 = PTR___NSConcreteStackBlock_1003fb498;
      local_200 = 0xc2000000;
      local_1f8 = ___init_lockdown_server_block_invoke_4;
      puStack_1f0 = &___block_descriptor_64_e8_32s40r48r_e34_v24__0__NSDictionary_8__NSError_16l;
      local_1e0 = &local_f8;
      puStack_1d8 = &local_c8;
      local_1e8 = pcVar5;
      local_1d0 = param_2;
      objc_stub::handleActivationInfo_withCompletionBlock_(IVar7,IVar3,&local_208);
      goto LAB_1002e57f8;
    }
    local_188 = local_180;
    lVar4 = _getSessionActivationRecordFromData(IVar7,&local_188);
    if (lVar4 == 0) {
      local_f0[5] = &cf_Error;
      uVar6 = _createMobileActivationError
                        ("init_lockdown_server_block_invoke_2",0xc4,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,local_188,
                         &cf_Failedtoextractactivationrecord_);
      goto LAB_1002e57bc;
    }
    IVar3 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_ActivationResponseHeaders);
    if ((IVar3 != 0) && (lVar4 = _isNSDictionary(IVar3), lVar4 == 0)) {
      local_f0[5] = &cf_Error;
      uVar6 = _createMobileActivationError
                        ("init_lockdown_server_block_invoke_2",0xcf,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                         &cf_Requestcontainsinvalidkey___,in_x6,in_x7,&cf_ActivationResponseHeaders)
      ;
      goto LAB_1002e57bc;
    }
    IVar3 = objc_stub::objectForCaseInsensitiveKey_(IVar3,&cf_ARS);
    lVar4 = _isNSString();
    if (lVar4 == 0) {
      local_f0[5] = &cf_Error;
      uVar6 = _createMobileActivationError
                        ("init_lockdown_server_block_invoke_2",0xd9,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffffe,0,
                         &cf_Requestcontainsinvalidkey___,in_x6,in_x7,&cf_ARS);
      goto LAB_1002e57bc;
    }
    IVar8 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
    IVar3 = NSData::initWithBase64EncodedString_options_(IVar8,IVar3,1);
    if (IVar3 != 0) {
      local_1c8 = PTR___NSConcreteStackBlock_1003fb498;
      local_1c0 = 0xc2000000;
      local_1b8 = ___init_lockdown_server_block_invoke_3;
      puStack_1b0 = &___block_descriptor_64_e8_32s40r48r_e34_v24__0__NSDictionary_8__NSError_16l;
      local_1a0 = &local_f8;
      puStack_198 = &local_c8;
      local_1a8 = pcVar5;
      local_190 = param_2;
      objc_stub::handleActivationInfoWithSession_activationSignature_completionBlock_
                (*(ID *)(param_1 + 0x20),IVar7,IVar3,&local_1c8);
      goto LAB_1002e57f8;
    }
    _createMobileActivationError
              ("init_lockdown_server_block_invoke_2",0xdf,&cf_com_apple_MobileActivation_ErrorDomain
               ,0xfffffffffffffffe,0,&cf_Invalidactivationsignature);
  }
  else {
    local_f0[5] = &cf_Error;
    uVar6 = _createMobileActivationError
                      ("init_lockdown_server_block_invoke",0x6c,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                       &cf_Failedtoreceiverequestfromhost_0x_08x,in_x6,in_x7,
                       *(undefined4 *)(*(long *)(*(long *)(param_1 + 0x28) + 8) + 0x18));
LAB_1002e57bc:
    local_c0[5] = uVar6;
  }
  _reply_and_disconnect(param_2,pcVar5,local_f0[5],local_c0[5]);
LAB_1002e57f8:
  IVar3 = objc_stub::dark(*(ID *)(param_1 + 0x20));
  _data_ark_remove(IVar3,0,&cf_HostProcessName);
  __Block_object_dispose(&local_f8,8);
  __Block_object_dispose(&local_c8,8);
  if (*(long *)PTR____stack_chk_guard_1003fb4a8 != local_70) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(0);
  }
  return;
}

