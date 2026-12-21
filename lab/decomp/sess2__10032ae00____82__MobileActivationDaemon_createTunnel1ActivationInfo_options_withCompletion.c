// function: ___82-[MobileActivationDaemon_createTunnel1ActivationInfo:options:withCompletionBlock:]_block_invoke @ 10032ae00
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8
___82__MobileActivationDaemon_createTunnel1ActivationInfo_options_withCompletionBlock___block_invoke
          (long param_1,undefined8 param_2,undefined8 param_3)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined2 local_40 [8];
  
  lVar2 = *(long *)(param_1 + 0x20);
  if (lVar2 != 0) {
    (**(code **)(lVar2 + 0x10))(lVar2,param_2,param_3);
  }
  uVar3 = _copySignpostLoggingHandle();
  lVar2 = *(long *)(param_1 + 0x28);
  if ((lVar2 - 1U < 0xfffffffffffffffe) && (iVar1 = _os_signpost_enabled(uVar3), iVar1 != 0)) {
    local_40[0] = 0;
    __os_signpost_emit_with_name_impl
              (0x100000000,uVar3,2,lVar2,"CreateActivationInfoXPCV2"," enableTelemetry=YES ",
               local_40,2);
  }
  return 0;
}

