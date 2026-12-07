{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.modules) mkIf;

  toml = pkgs.formats.toml { };

  prg = config.self.programs;
  dprg = prg.default;
in
{
  config = mkIf prg.fileManager.luciole.enable {
    self.programs.default.fileManager = mkIf (dprg.fileManager.name == "luciole") {
      desktopEntry = "dev.noctalia.luciole.desktop";
    };

    user.packages = [ pkgs.luciole ];

    # this is overridable via GUI
    # i love noctalia devs
    hm.xdg.configFile."luciole/config.toml".source = toml.generate "luciole-config.toml" {
      browser = {
        background_opacity = 0.8; # same as ghostty even tho 0.7 is kinda better
      };
    };
  };
}
