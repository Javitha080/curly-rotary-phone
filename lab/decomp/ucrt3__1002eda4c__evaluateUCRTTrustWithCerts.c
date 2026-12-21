// function: _evaluateUCRTTrustWithCerts @ 1002eda4c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8
_evaluateUCRTTrustWithCerts
          (long param_1,long param_2,long param_3,int param_4,ID param_5,undefined8 *param_6)

{
  int iVar1;
  ID self;
  long lVar2;
  long lVar3;
  ulong uVar4;
  undefined8 uVar5;
  cfstringStruct *pcVar6;
  undefined8 uVar7;
  undefined8 local_60;
  long local_58;
  
  local_58 = 0;
  if (((param_1 == 0) || (param_2 == 0)) || (param_3 == 0)) {
    pcVar6 = &cf_Invalidinput_s__;
    uVar5 = 0xb4;
    uVar7 = 0xfffffffffffffffe;
LAB_1002edc04:
    uVar5 = _createMobileActivationError
                      ("evaluateUCRTTrustWithCerts",uVar5,&cf_com_apple_MobileActivation_ErrorDomain
                       ,uVar7,0,pcVar6);
LAB_1002edc24:
    lVar2 = 0;
LAB_1002edc28:
    if (param_6 != (undefined8 *)0x0) {
      _objc_retainAutorelease(uVar5);
      *param_6 = uVar5;
    }
    uVar7 = 0;
    uVar5 = 0;
    if (lVar2 == 0) goto LAB_1002edc50;
  }
  else {
    if (param_5 == 0) {
      param_5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_1003fb130);
    }
    if (param_4 != 0) {
      objc_stub::timeIntervalSinceReferenceDate(param_5);
      iVar1 = _SecCertificateIsValid(param_1);
      if (iVar1 != 0) {
        objc_stub::timeIntervalSinceReferenceDate(param_5);
        uVar4 = _SecCertificateIsValid(param_2);
        if ((uVar4 & 1) != 0) goto LAB_1002edb14;
      }
      pcVar6 = &cf_Certificateisexpired_;
      uVar5 = 0xc4;
      uVar7 = 0xffffffffffffffff;
      goto LAB_1002edc04;
    }
LAB_1002edb14:
    self = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableData_1003fb158);
    if (self == 0) {
      uVar5 = _createMobileActivationError
                        ("evaluateUCRTTrustWithCerts",0xcd,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Failedtoallocatedata_);
      goto LAB_1002edc24;
    }
    lVar2 = _SecCertificateCopyData(param_1);
    if (lVar2 == 0) {
      uVar5 = _createMobileActivationError
                        ("evaluateUCRTTrustWithCerts",0xd3,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Failedtocopycertificate_);
      goto LAB_1002edc24;
    }
    NSMutableData::appendData_(self,lVar2);
    lVar2 = _SecCertificateCopyData(param_2);
    if (lVar2 == 0) {
      uVar5 = _createMobileActivationError
                        ("evaluateUCRTTrustWithCerts",0xdb,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Failedtocopycertificate_);
      lVar2 = 0;
      goto LAB_1002edc28;
    }
    NSMutableData::appendData_(self,lVar2);
    lVar2 = _SecCertificateCopyData(param_3);
    if (lVar2 == 0) {
      uVar5 = _createMobileActivationError
                        ("evaluateUCRTTrustWithCerts",0xe3,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Failedtocopycertificate_);
      goto LAB_1002edc24;
    }
    NSMutableData::appendData_(self,lVar2);
    lVar2 = _SecCertificateCopyKey(param_3);
    if (lVar2 == 0) {
      uVar5 = _createMobileActivationError
                        ("evaluateUCRTTrustWithCerts",0xf1,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,0,
                         &cf_Failedtocopypublickey_);
      goto LAB_1002edc28;
    }
    lVar3 = _SecKeyCopyExternalRepresentation(lVar2,&local_58);
    if (lVar3 == 0) {
      uVar5 = _createMobileActivationError
                        ("evaluateUCRTTrustWithCerts",0xf7,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_58,
                         &cf_Failedtocopypublickeydata_);
      goto LAB_1002edc28;
    }
    local_60 = 0;
    uVar4 = _evaluateUCRTTrust(self,lVar3,&local_60);
    if ((uVar4 & 1) == 0) {
      uVar5 = _createMobileActivationError
                        ("evaluateUCRTTrustWithCerts",0xfe,
                         &cf_com_apple_MobileActivation_ErrorDomain,0xffffffffffffffff,local_60,
                         &cf_FailedtoverifyUCRT_);
      goto LAB_1002edc28;
    }
    uVar5 = 1;
  }
  uVar7 = uVar5;
  _CFRelease(lVar2);
LAB_1002edc50:
  if (local_58 != 0) {
    _CFRelease();
  }
  return uVar7;
}

