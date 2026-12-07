{ config, lib, ... }:
let
  inherit (lib.options) mkDesktopShellProgram mkOption;

  temperature = lib.types.ints.between 1000 25000;
in
mkDesktopShellProgram config "night light utility" {
  values = [
    "gammastep"
    # "sunsetr"
  ];
  optionPath = [ "nightLight" ];
  extraDefaultOptions = {
    temperature = {
      day = mkOption {
        type = temperature;
        default = 6000;
        example = 5500;
        description = ''
          Color temperature to use during the day, in Kelvin.
        '';
      };
      night = mkOption {
        type = temperature;
        default = 3000;
        example = 3700;
        description = ''
          Color temperature to use at night, in Kelvin.
        '';
      };
    };
  };
}
