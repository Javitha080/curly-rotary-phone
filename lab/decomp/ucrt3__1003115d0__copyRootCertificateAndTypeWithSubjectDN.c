// function: _copyRootCertificateAndTypeWithSubjectDN @ 1003115d0
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

undefined4 _copyRootCertificateAndTypeWithSubjectDN(undefined8 param_1,ID *param_2)

{
  undefined *puVar1;
  uint uVar2;
  undefined4 uVar3;
  ID IVar4;
  long lVar5;
  ID IVar6;
  long lVar7;
  long lVar8;
  
  lVar7 = 0;
  lVar8 = 9;
  do {
    puVar1 = (&PTR__UCRTRootCAPEM_1003d0e00)[lVar7 * 3];
    uVar2 = *(uint *)(&PTR__UCRTRootCAPEMLen_1003d0e08)[lVar7 * 3];
    IVar4 = _objc_alloc(PTR__OBJC_CLASS___NSData_1003fb128);
    IVar4 = NSData::initWithBytesNoCopy_length_freeWhenDone_(IVar4,puVar1,(ulong)uVar2,0);
    lVar5 = _lockcrypto_cert_from_pem_data(IVar4,0);
    if (lVar5 != 0) {
      IVar6 = _SecCertificateCopySubjectSequence();
      if (IVar6 == 0) {
        _CFRelease(lVar5);
      }
      else {
        IVar6 = objc_stub::isEqualToData_(IVar6,param_1);
        _CFRelease(lVar5);
        if ((int)IVar6 != 0) {
          uVar3 = (&_KNOWN_CA_CERTIFICATES)[lVar7 * 6];
          if (param_2 == (ID *)0x0) {
            return uVar3;
          }
          _objc_retainAutorelease(IVar4);
          *param_2 = IVar4;
          return uVar3;
        }
      }
    }
    lVar7 = lVar7 + 1;
    lVar8 = lVar8 + -1;
  } while (lVar8 != 0);
  return 0;
}

