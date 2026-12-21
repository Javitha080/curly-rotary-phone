// function: _evaluateUCRTTrust @ 1002ed908
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined8 _evaluateUCRTTrust(ID param_1,ID param_2,undefined8 *param_3)

{
  int iVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  cfstringStruct *pcVar8;
  
  if (param_1 == 0) {
    pcVar8 = &cf_Invalidinput_;
    uVar6 = 0x93;
    uVar7 = 0xfffffffffffffffe;
  }
  else {
    IVar2 = _objc_retainAutorelease(param_1);
    IVar2 = objc_stub::bytes(IVar2);
    IVar3 = objc_stub::length(param_1);
    IVar4 = _objc_retainAutorelease(param_2);
    IVar4 = objc_stub::bytes(IVar4);
    IVar5 = objc_stub::length(param_2);
    iVar1 = _CTEvaluateUcrtTestRoot(IVar2,IVar3,IVar4,IVar5,0,0);
    if (iVar1 == 0) {
      return 1;
    }
    pcVar8 = &cf_Failedtoevaluatetrust_0x_08x;
    uVar6 = 0x99;
    uVar7 = 0xffffffffffffffff;
  }
  uVar6 = _createMobileActivationError
                    ("evaluateUCRTTrust",uVar6,&cf_com_apple_MobileActivation_ErrorDomain,uVar7,0,
                     pcVar8);
  if (param_3 != (undefined8 *)0x0) {
    uVar6 = _objc_retainAutorelease(uVar6);
    *param_3 = uVar6;
  }
  return 0;
}

