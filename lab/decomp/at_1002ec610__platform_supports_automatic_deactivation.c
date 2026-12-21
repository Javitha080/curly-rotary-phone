// function: _platform_supports_automatic_deactivation @ 1002ec610
// program sha256: 099d40c6dd33cc513f12a717f27c796649b8d5dd5bb5969a1b7ca42c28fd3572


uint _platform_supports_automatic_deactivation(void)

{
  uint uVar1;
  ulong uVar2;
  
  objc_stub::UTF8String((ID)&cf_com_apple_mobileactivationd);
  uVar2 = _os_variant_is_darwinos();
  if (((uVar2 & 1) == 0) && (uVar2 = _use_hactivation(), (uVar2 & 1) == 0)) {
    uVar1 = _is_virtual_machine();
    uVar1 = uVar1 ^ 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

