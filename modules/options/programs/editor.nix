{ config, lib, ... }:
let
  inherit (lib.options) mkProgram mkEnableOption literalExpression;
in
mkProgram config "editor" {
  values = [
    "helix"
    "micro"
    "zed"
  ];
  default = "helix";
  hasPackage = true;
  extraOptions = {
    helix = {
      enableNoctaliaIntegration = mkEnableOption "noctalia integration" // {
        default = config.self.programs.desktopShell.noctalia.enable;
        defaultText = literalExpression ''
          config.self.programs.desktopShell.noctalia.enable
        '';
      };
    };
  };
}
