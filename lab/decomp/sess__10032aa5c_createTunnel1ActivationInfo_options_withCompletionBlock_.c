// function: createTunnel1ActivationInfo:options:withCompletionBlock: @ 10032aa5c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void MobileActivationDaemon::createTunnel1ActivationInfo_options_withCompletionBlock_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5,undefined4 param_6)

{
  int iVar1;
  ID IVar2;
  undefined8 uVar3;
  ID IVar4;
  undefined **ppuVar5;
  long lVar6;
  undefined *local_128;
  undefined8 local_120;
  code *local_118;
  undefined *puStack_110;
  ID local_108;
  ID local_100;
  ID local_f8;
  ID local_f0;
  undefined **local_e8;
  undefined8 *puStack_e0;
  undefined1 local_d8;
  undefined *local_d0;
  undefined8 local_c8;
  code *local_c0;
  undefined *puStack_b8;
  ID local_b0;
  long lStack_a8;
  undefined2 local_a0 [8];
  undefined8 local_90;
  undefined8 *puStack_88;
  undefined8 local_80;
  code *local_78;
  code *local_70;
  undefined8 local_68;
  
  IVar2 = callingProcessName(param_1);
  puStack_88 = &local_90;
  local_90 = 0;
  local_80 = 0x3032000000;
  local_78 = ___Block_byref_object_copy_;
  local_70 = ___Block_byref_object_dispose_;
  local_68 = 0;
  uVar3 = _copySignpostLoggingHandle(&local_70);
  iVar1 = _os_signpost_enabled(uVar3);
  ppuVar5 = (undefined **)param_5;
  if (iVar1 != 0) {
    lVar6 = -0x11114f4a4d4d1112;
    if (param_3 != 0xeeeeb0b5b2b2eeee) {
      uVar3 = _copySignpostLoggingHandle(0);
      lVar6 = _os_signpost_id_make_with_pointer(uVar3,param_3);
    }
    uVar3 = _copySignpostLoggingHandle(0);
    if ((lVar6 - 1U < 0xfffffffffffffffe) && (iVar1 = _os_signpost_enabled(uVar3), iVar1 != 0)) {
      local_a0[0] = 0;
      __os_signpost_emit_with_name_impl
                (0x100000000,uVar3,1,lVar6,"CreateActivationInfoXPCV2"," enableTelemetry=YES ",
                 local_a0,2);
    }
    local_d0 = PTR___NSConcreteStackBlock_1003fb498;
    local_c8 = 0xc2000000;
    local_c0 = 
    ___82__MobileActivationDaemon_createTunnel1ActivationInfo_options_withCompletionBlock___block_invoke
    ;
    puStack_b8 = &___block_descriptor_48_e8_32bs_e34_v24__0__NSDictionary_8__NSError_16l;
    ppuVar5 = &local_d0;
    local_b0 = param_5;
    lStack_a8 = lVar6;
  }
  _maLog("-[MobileActivationDaemon createTunnel1ActivationInfo:options:withCompletionBlock:]",1,
         &cf_Tunnel1Activationinfocreationrequestedby__);
  IVar4 = NSUUID::UUID((ID)PTR__OBJC_CLASS___NSUUID_1003fb260);
  IVar4 = NSUUID::UUIDString(IVar4);
  setActivationNonce_(param_1,IVar4);
  setActivationSessionClientName_(param_1,IVar2);
  IVar2 = dark(param_1);
  lVar6 = _copy_activation_record(IVar2);
  IVar2 = creationQueue(param_1);
  local_d8 = lVar6 != 0;
  local_128 = PTR___NSConcreteStackBlock_1003fb498;
  local_120 = 0xc2000000;
  local_118 = 
  ___82__MobileActivationDaemon_createTunnel1ActivationInfo_options_withCompletionBlock___block_invoke_202
  ;
  puStack_110 = &___block_descriptor_81_e8_32s40s48s56s64bs72r_e5_v8__0l;
  puStack_e0 = &local_90;
  local_108 = param_1;
  local_100 = param_4;
  local_f8 = IVar4;
  local_f0 = param_3;
  local_e8 = ppuVar5;
  _dispatch_async(IVar2,&local_128);
  __Block_object_dispose(&local_90,8);
  return;
}

