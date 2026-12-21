// function: ___58-[MobileActivationDaemon_handleSessionResponse:withError:]_block_invoke.153 @ 100329cc4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8
___58__MobileActivationDaemon_handleSessionResponse_withError___block_invoke_153(long param_1)

{
  int iVar1;
  code *pcVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  undefined8 uVar8;
  cfstringStruct *pcVar9;
  ulong unaff_x30;
  
  IVar3 = objc_stub::session(*(ID *)(param_1 + 0x20));
  if (IVar3 == 0) {
    pcVar9 = &cf_Invalidsession_;
    uVar8 = 0x1a9;
  }
  else {
    IVar3 = objc_stub::session(*(ID *)(param_1 + 0x20));
    IVar4 = _objc_retainAutorelease(*(undefined8 *)(param_1 + 0x28));
    IVar4 = objc_stub::bytes(IVar4);
    IVar5 = objc_stub::length(*(ID *)(param_1 + 0x28));
    IVar6 = _objc_retainAutorelease(*(undefined8 *)(param_1 + 0x30));
    IVar6 = objc_stub::bytes(IVar6);
    IVar7 = objc_stub::length(*(ID *)(param_1 + 0x30));
    uVar8 = _xtiKg(IVar3,IVar4,IVar5,IVar6,IVar7);
    *(int *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18) = (int)uVar8;
    iVar1 = *(int *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18);
    if (iVar1 == -0xa795 || iVar1 == 0) {
      return uVar8;
    }
    IVar3 = objc_stub::dark(*(ID *)(param_1 + 0x20));
    _writeSplunkLog(IVar3,7,(long)*(int *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18),
                    "-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke",0x1b4,
                    0,0);
    pcVar9 = &cf_Failedtoprocesshandshakeresponsemessage__d;
    uVar8 = 0x1b5;
  }
  uVar8 = _createMobileActivationError
                    ("-[MobileActivationDaemon handleSessionResponse:withError:]_block_invoke",uVar8
                     ,&cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,pcVar9);
  *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x38) + 8) + 0x28) = uVar8;
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar2 = (code *)SoftwareBreakpoint(0xc471,0x100329e6c);
    (*pcVar2)();
  }
  return 0;
}

