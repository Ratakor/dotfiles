{ config, lib, ... }:
let
  inherit (lib.modules) mkIf;

  cfg = config.self.system.boot.loader;
in
{
  config = mkIf cfg.limine.enable {
    boot.loader.limine = {
      enable = true;
      enableNg = true;
      # secureBoot.enable = true;
      enableEditor = false;
      maxGenerations = cfg.configurationLimit;
    };
  };
}
