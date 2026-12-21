// function: ___init_lockdown_server_block_invoke_8 @ 1002e6c60
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 ___init_lockdown_server_block_invoke_8(long param_1,ID param_2,long param_3)

{
  code *pcVar1;
  ID IVar2;
  undefined8 uVar3;
  long lVar4;
  ulong unaff_x30;
  
  lVar4 = *(long *)(*(long *)(param_1 + 0x28) + 8);
  if ((param_2 == 0) || (param_3 != 0)) {
    *(cfstringStruct **)(lVar4 + 0x28) = &cf_Error;
    uVar3 = _createMobileActivationError
                      ("init_lockdown_server_block_invoke_8",299,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,param_3,
                       &cf_Failedtoretrieveactivationstate_);
    *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x30) + 8) + 0x28) = uVar3;
  }
  else {
    *(cfstringStruct **)(lVar4 + 0x28) = &cf_Value;
    IVar2 = objc_stub::objectForKeyedSubscript_(param_2,&cf_ActivationState);
    IVar2 = objc_stub::copy(IVar2);
    *(ID *)(*(long *)(*(long *)(param_1 + 0x30) + 8) + 0x28) = IVar2;
  }
  _reply_and_disconnect
            (*(undefined8 *)(param_1 + 0x38),*(undefined8 *)(param_1 + 0x20),
             *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x28) + 8) + 0x28),
             *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x30) + 8) + 0x28));
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1002e6d9c);
    (*pcVar1)();
  }
  return 0;
}

