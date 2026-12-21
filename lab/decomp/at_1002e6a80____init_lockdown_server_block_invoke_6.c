// function: ___init_lockdown_server_block_invoke_6 @ 1002e6a80
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

void ___init_lockdown_server_block_invoke_6(long param_1,undefined8 param_2,long param_3)

{
  code *pcVar1;
  undefined8 uVar2;
  ulong unaff_x30;
  
  if (param_3 != 0) {
    *(cfstringStruct **)(*(long *)(*(long *)(param_1 + 0x28) + 8) + 0x28) = &cf_Error;
    uVar2 = _createMobileActivationError
                      ("init_lockdown_server_block_invoke_6",0x110,
                       &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,param_3,
                       &cf_Failedtodeactivatedevice_);
    *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x30) + 8) + 0x28) = uVar2;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x1002e6b50);
    (*pcVar1)();
  }
  _reply_and_disconnect
            (*(undefined8 *)(param_1 + 0x38),*(undefined8 *)(param_1 + 0x20),
             *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x28) + 8) + 0x28),
             *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x30) + 8) + 0x28));
  return;
}

