// function: _copyUCRT @ 1002db660
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */

long _copyUCRT(undefined8 param_1,undefined8 *param_2)

{
  undefined8 uVar1;
  cfstringStruct *pcVar2;
  ID IVar3;
  ID IVar4;
  long lVar5;
  undefined8 uVar6;
  undefined8 in_x6;
  undefined8 in_x7;
  undefined8 local_58;
  
  uVar1 = _data_ark_copy(param_1,0,&cf_ActivationState);
  pcVar2 = (cfstringStruct *)_isNSString(uVar1);
  if (pcVar2 == (cfstringStruct *)0x0) {
    pcVar2 = &cf_Unactivated;
  }
  IVar3 = objc_stub::isEqualToString_((ID)pcVar2,&cf_Activated);
  if ((IVar3 & 1) == 0) {
    uVar1 = _createMobileActivationError
                      ("copyUCRT",0x45f,&cf_com_apple_MobileActivation_ErrorDomain,
                       0xfffffffffffffff8,0,&cf_Deviceisnotactivated_____,in_x6,in_x7,pcVar2);
  }
  else {
    IVar3 = _copy_ucrt_path();
    IVar3 = objc_stub::stringByAppendingPathComponent_(IVar3,&cf_ucrt_pem);
    if (IVar3 == 0) {
      pcVar2 = &cf_FailedtocreateUCRTfilepath_;
      uVar1 = 0x465;
      uVar6 = 0xffffffffffffffff;
    }
    else {
      IVar4 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_1003fb220);
      IVar4 = NSFileManager::fileExistsAtPath_(IVar4,IVar3);
      if ((IVar4 & 1) != 0) {
        IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
        IVar3 = NSData::initWithContentsOfFile_(IVar4,IVar3);
        if (IVar3 == 0) {
          uVar1 = _createMobileActivationError
                            ("copyUCRT",0x470,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,0,&cf_FailedtoencodeUCRT_);
        }
        else {
          local_58 = 0;
          IVar3 = _lockcrypto_decode_pems(IVar3,"CERTIFICATE",&local_58);
          if (IVar3 == 0) {
            pcVar2 = &cf_Failedtoquerycertificate_s_frompemdata_;
            uVar6 = 0x476;
            uVar1 = local_58;
          }
          else {
            uVar1 = *(undefined8 *)PTR__kCFAllocatorDefault_1003fb1a0;
            IVar3 = objc_stub::objectAtIndexedSubscript_(IVar3,0);
            lVar5 = _SecCertificateCreateWithData(uVar1,IVar3);
            if (lVar5 != 0) {
              return lVar5;
            }
            pcVar2 = &cf_Failedtocreatecertificatefrompemdata_;
            uVar6 = 0x47c;
            uVar1 = 0;
          }
          uVar1 = _createMobileActivationError
                            ("copyUCRT",uVar6,&cf_com_apple_MobileActivation_ErrorDomain,
                             0xffffffffffffffff,uVar1,pcVar2);
        }
        goto joined_r0x0001002db8c0;
      }
      pcVar2 = &cf_UCRTisunavailable_;
      uVar1 = 0x46a;
      uVar6 = 0xfffffffffffffffc;
    }
    uVar1 = _createMobileActivationError
                      ("copyUCRT",uVar1,&cf_com_apple_MobileActivation_ErrorDomain,uVar6,0,pcVar2);
  }
joined_r0x0001002db8c0:
  if (param_2 != (undefined8 *)0x0) {
    _objc_retainAutorelease(uVar1);
    *param_2 = uVar1;
  }
  return 0;
}

