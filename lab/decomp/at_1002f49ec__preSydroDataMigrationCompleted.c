// function: _preSydroDataMigrationCompleted @ 1002f49ec
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

ID _preSydroDataMigrationCompleted(undefined8 param_1)

{
  ID IVar1;
  long lVar2;
  
  IVar1 = _data_ark_copy(param_1,0,&cf_PreSydroDataMigrationCompleted);
  lVar2 = _isNSNumber();
  if (lVar2 == 0) {
    IVar1 = 0;
  }
  else {
    IVar1 = objc_stub::boolValue(IVar1);
  }
  return IVar1;
}

