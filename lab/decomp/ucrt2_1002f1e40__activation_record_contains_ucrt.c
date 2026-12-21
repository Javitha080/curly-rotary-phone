// function: _activation_record_contains_ucrt @ 1002f1e40
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

bool _activation_record_contains_ucrt(ID param_1)

{
  ID IVar1;
  
  IVar1 = objc_stub::objectForKey_(param_1,&cf_UniqueDeviceCertificate);
  return IVar1 != 0;
}

