{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.options) mkOption mkEnableOption literalExpression;
  inherit (lib.types) str int raw;
  inherit (lib.lists) count;

  cfg = config.self.system.boot;
in
{
  options.self.system.boot = {
    loader = {
      systemd-boot.enable = mkEnableOption "systemd-boot EFI boot manager";
      grub = {
        enable = mkEnableOption "GNU GRUB boot loader";
        device = mkOption {
          type = str;
          default = "nodev"; # "nodev" is for EFI only
          description = "The device on which the GRUB boot loader will be installed.";
        };
      };
      lanzaboote.enable = mkEnableOption "Lanzaboote Secure Boot";
      limine.enable = mkEnableOption "Limine boot loader";

      configurationLimit = mkOption {
        type = int;
        default = 100;
        description = "Maximum of generations in boot menu.";
      };
    };

    kernel = mkOption {
      type = raw;
      default = pkgs.linuxPackages;
      defaultText = literalExpression ''
        pkgs.linuxPackages
      '';
      # pkgs.linuxPackages_latest
      # pkgs.linuxPackages_xanmod
      # pkgs.linuxPackages_xanmod_latest
      example = literalExpression ''
        pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-x86_64-v3;
      '';
      description = "The kernel packages to use for the system.";
    };

    tmpAsTmpfs = mkEnableOption "mount `/tmp` as tmpfs";
  };

  config = {
    assertions = [
      {
        assertion =
          count (x: x.enable) [
            cfg.loader.systemd-boot
            cfg.loader.grub
            cfg.loader.lanzaboote
            cfg.loader.limine
          ] <= 1;
        message = "You cannot enable more than one boot loader.";
      }
    ];
  };
}
