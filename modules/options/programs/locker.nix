{ config, lib, ... }:
let
  inherit (lib.options) mkDesktopShellProgram;
in
# rename to lock?
mkDesktopShellProgram config "locker" {
  values = [
    "glitchlock" # backed by swaylock
    "swaylock"
  ];
  commands = {
    cmd = "spawn the default screen locker";
  };
}
