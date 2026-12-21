// function: _handle_unbrick @ 1002fef1c
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retain replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

ulong _handle_unbrick(undefined8 param_1,undefined8 *param_2)

{
  ulong uVar1;
  undefined8 uVar2;
  undefined8 local_28;
  
  local_28 = 0;
  uVar1 = _dealwith_activation(param_1,&local_28);
  if ((param_2 != (undefined8 *)0x0) && ((uVar1 & 1) == 0)) {
    uVar2 = _objc_retainAutorelease(local_28);
    *param_2 = uVar2;
  }
  return uVar1;
}

