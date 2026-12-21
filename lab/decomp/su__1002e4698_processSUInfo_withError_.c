// function: processSUInfo:withError: @ 1002e4698
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* Function Stack Size: 0x20 bytes */

bool MACollectionInterface::processSUInfo_withError_(ID param_1,SEL param_2,ID param_3,ID *param_4)

{
  bool bVar1;
  int iVar2;
  ID IVar3;
  ID IVar4;
  undefined8 uVar5;
  cfstringStruct *pcVar6;
  
  bVar1 = collectionLibraryLoaded(param_1);
  if ((bVar1 & 1) == 0) {
    pcVar6 = &cf_Collectionlibrarynotloaded_;
    uVar5 = 0x250;
  }
  else {
    IVar3 = _objc_retainAutorelease(param_3);
    IVar3 = objc_stub::bytes(IVar3);
    IVar4 = objc_stub::length(param_3);
    iVar2 = _NAAB(IVar3,IVar4);
    if (iVar2 == 0) {
      return 1;
    }
    pcVar6 = &cf_FailedtoprocessSUInfo__d;
    uVar5 = 600;
  }
  uVar5 = _createMobileActivationError
                    ("-[MACollectionInterface processSUInfo:withError:]",uVar5,
                     &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,pcVar6);
  if (param_4 != (ID *)0x0) {
    IVar3 = _objc_retainAutorelease(uVar5);
    *param_4 = IVar3;
  }
  return 0;
}

