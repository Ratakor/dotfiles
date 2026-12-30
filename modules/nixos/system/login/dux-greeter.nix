{ config, lib, ... }:
let
  inherit (lib.modules) mkIf;

  dprg = config.self.programs.default;
  cfg = config.self.system.login;
in
{
  services.displayManager.dux-greeter = mkIf (cfg.manager == "dux-greeter") {
    enable = true;
    configHome = config.user.home;
    compositor.name = dprg.windowManager.name;
  };
}
