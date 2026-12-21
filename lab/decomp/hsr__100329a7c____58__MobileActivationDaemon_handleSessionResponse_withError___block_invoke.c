// function: ___58-[MobileActivationDaemon_handleSessionResponse:withError:]_block_invoke @ 100329a7c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

undefined8
___58__MobileActivationDaemon_handleSessionResponse_withError___block_invoke(long param_1)

{
  code *pcVar1;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  ulong unaff_x30;
  undefined8 local_38;
  
  IVar2 = objc_stub::base64EncodedStringWithOptions_
                    (*(ID *)(*(long *)(*(long *)(param_1 + 0x48) + 8) + 0x28),0);
  *(ID *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x28) = IVar2;
  if (*(long *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x28) != 0) {
    puVar5 = (undefined8 *)(*(long *)(*(long *)(param_1 + 0x50) + 8) + 0x28);
    local_38 = *puVar5;
    IVar2 = objc_stub::processSUInfo_withError_
                      (*(ID *)(param_1 + 0x20),*(undefined8 *)(param_1 + 0x28),&local_38);
    *puVar5 = local_38;
    IVar3 = objc_stub::dark(*(ID *)(param_1 + 0x30));
    if ((IVar2 & 1) == 0) {
      _data_ark_remove(IVar3,0,&cf_PCRTToken);
      IVar2 = objc_stub::dark(*(ID *)(param_1 + 0x30));
      _writeSplunkLog(IVar2,8,(long)*(int *)(*(long *)(*(long *)(param_1 + 0x58) + 8) + 0x18),
                      "-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke",400,
                      0,0);
      uVar4 = _createMobileActivationError
                        ("-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke",
                         0x191,&cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,
                         *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x50) + 8) + 0x28),
                         &cf_FailedtoprocessSUInfo_);
      *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x50) + 8) + 0x28) = uVar4;
    }
    else {
      _data_ark_set(IVar3,0,&cf_PCRTToken,
                    *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x28),1);
      IVar2 = objc_stub::dark(*(ID *)(param_1 + 0x30));
      _data_ark_set(IVar2,0,&cf_CollectionLastPerformed,*(undefined8 *)(param_1 + 0x38),1);
    }
    return 0;
  }
  uVar4 = _createMobileActivationError
                    ("-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke",0x188
                     ,&cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                     &cf_FailedtodecodePCRTreceipt_____);
  *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x50) + 8) + 0x28) = uVar4;
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x100329c00);
    (*pcVar1)();
  }
  return 0;
}

