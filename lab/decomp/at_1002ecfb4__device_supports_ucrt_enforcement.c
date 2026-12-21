// function: _device_supports_ucrt_enforcement @ 1002ecfb4
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_release replaced with injection: _objc_release_fixup */

bool _device_supports_ucrt_enforcement(void)

{
  bool bVar1;
  ID IVar2;
  
  IVar2 = DeviceType::sharedInstance((ID)PTR_DeviceType_1003fb038);
  bVar1 = DeviceType::ucrt_enforced(IVar2);
  return bVar1;
}

