// function: ___88-[MobileActivationDaemon_validateActivationDataSignature:activationSignature:withError:]_block_invoke @ 10032a164
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8
___88__MobileActivationDaemon_validateActivationDataSignature_activationSignature_withError___block_invoke
          (long param_1)

{
  code *pcVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  undefined8 uVar7;
  ulong unaff_x30;
  
  IVar2 = objc_stub::session(*(ID *)(param_1 + 0x20));
  if (IVar2 == 0) {
    uVar7 = _createMobileActivationError
                      ("-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke"
                       ,0x1dc,&cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                       &cf_Invalidsession_);
    *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x38) + 8) + 0x28) = uVar7;
  }
  else {
    IVar2 = objc_stub::session(*(ID *)(param_1 + 0x20));
    IVar3 = _objc_retainAutorelease(*(undefined8 *)(param_1 + 0x28));
    IVar3 = objc_stub::bytes(IVar3);
    IVar4 = objc_stub::length(*(ID *)(param_1 + 0x28));
    IVar5 = _objc_retainAutorelease(*(undefined8 *)(param_1 + 0x30));
    IVar5 = objc_stub::bytes(IVar5);
    IVar6 = objc_stub::length(*(ID *)(param_1 + 0x30));
    uVar7 = _mbdz5ztWyQD(IVar2,IVar3,IVar4,IVar5,IVar6);
    *(int *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18) = (int)uVar7;
    if (*(int *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18) == 0) {
      return uVar7;
    }
    IVar2 = objc_stub::dark(*(ID *)(param_1 + 0x20));
    _writeSplunkLog(IVar2,6,(long)*(int *)(*(long *)(*(long *)(param_1 + 0x40) + 8) + 0x18),
                    "-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke"
                    ,0x1e7,0,0);
    objc_stub::base64EncodedStringWithOptions_(*(ID *)(param_1 + 0x30),0);
    uVar7 = _createMobileActivationError
                      ("-[MobileActivationDaemon validateActivationDataSignature:activationSignature:withError:]_block_invoke"
                       ,0x1e8,&cf_com_apple_MobileActivation_ErrorDomain,0xfffffffffffffff1,0,
                       &cf_Failedtoverifymessagesignature______d);
    *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x38) + 8) + 0x28) = uVar7;
  }
  if (((unaff_x30 ^ unaff_x30 << 1) >> 0x3e & 1) != 0) {
                    /* WARNING: Does not return */
    pcVar1 = (code *)SoftwareBreakpoint(0xc471,0x10032a330);
    (*pcVar1)();
  }
  return 0;
}

