// function: _is_temporal_activation @ 1002fccd0
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

ID _is_temporal_activation(undefined8 param_1)

{
  undefined8 uVar1;
  ID IVar2;
  
  uVar1 = _data_ark_copy(param_1,0,&cf_ActivationState);
  IVar2 = _isNSString(uVar1);
  IVar2 = objc_stub::isEqualToString_(IVar2,&cf_FactoryActivated);
  return IVar2;
}

