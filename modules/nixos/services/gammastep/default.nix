# Screen color temperature adjuster -- No blue light at night
# Check out `sunsetr` for a pretty cool pure Wayland alternative
{ config, lib, ... }:
let
  inherit (lib.modules) mkIf;

  prg = config.self.programs;
  dprg = prg.default;
in
{
  config = mkIf prg.nightLight.gammastep.enable {
    hm.services.gammastep = {
      enable = true;
      settings.general.fade = 0;
      inherit (dprg.nightLight) temperature;
      inherit (config.location) provider latitude longitude;
    };

    services.geoclue2.appConfig.gammastep = {
      isAllowed = true;
      isSystem = false;
    };
  };
}
