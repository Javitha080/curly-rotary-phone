// function: createTunnel1SessionInfoWithCompletionBlock: @ 10032bc94
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void MobileActivationDaemon::createTunnel1SessionInfoWithCompletionBlock_
               (ID param_1,SEL param_2,ID param_3,undefined4 param_4)

{
  int iVar1;
  undefined8 uVar2;
  ID IVar3;
  undefined **ppuVar4;
  long lVar5;
  undefined *local_b0;
  undefined8 local_a8;
  code *local_a0;
  undefined *puStack_98;
  ID local_90;
  undefined **local_88;
  undefined *local_80;
  undefined8 local_78;
  code *local_70;
  undefined *puStack_68;
  ID local_60;
  long lStack_58;
  undefined2 local_50 [8];
  
  callingProcessName(param_1);
  uVar2 = _copySignpostLoggingHandle();
  iVar1 = _os_signpost_enabled(uVar2);
  ppuVar4 = (undefined **)param_3;
  if (iVar1 != 0) {
    lVar5 = -0x11114f4a4d4d1112;
    if (param_3 != 0xeeeeb0b5b2b2eeee) {
      uVar2 = _copySignpostLoggingHandle(0);
      lVar5 = _os_signpost_id_make_with_pointer(uVar2,param_3);
    }
    uVar2 = _copySignpostLoggingHandle(0);
    if ((lVar5 - 1U < 0xfffffffffffffffe) && (iVar1 = _os_signpost_enabled(uVar2), iVar1 != 0)) {
      local_50[0] = 0;
      __os_signpost_emit_with_name_impl
                (0x100000000,uVar2,1,lVar5,"CreateSessionInfoXPC"," enableTelemetry=YES ",local_50,2
                );
    }
    local_80 = PTR___NSConcreteStackBlock_1003fb498;
    local_78 = 0xc2000000;
    local_70 = 
    ___70__MobileActivationDaemon_createTunnel1SessionInfoWithCompletionBlock___block_invoke;
    puStack_68 = &___block_descriptor_48_e8_32bs_e34_v24__0__NSDictionary_8__NSError_16l;
    ppuVar4 = &local_80;
    local_60 = param_3;
    lStack_58 = lVar5;
  }
  _maLog("-[MobileActivationDaemon createTunnel1SessionInfoWithCompletionBlock:]",1,
         &cf_Sessioncreationrequestedby__);
  IVar3 = creationQueue(param_1);
  local_b0 = PTR___NSConcreteStackBlock_1003fb498;
  local_a8 = 0xc2000000;
  local_a0 = 
  ___70__MobileActivationDaemon_createTunnel1SessionInfoWithCompletionBlock___block_invoke_243;
  puStack_98 = &___block_descriptor_48_e8_32s40bs_e5_v8__0l;
  local_90 = param_1;
  local_88 = ppuVar4;
  _dispatch_async(&local_a0,IVar3,&local_b0);
  return;
}

