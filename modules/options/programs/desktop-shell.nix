{ config, lib, ... }:
let
  inherit (lib.options) desktopShells mkVideoProgram;
in
mkVideoProgram config "desktop shell" {
  values = desktopShells;
  default = "noctalia";
}
