# Dank Material Shell
{
  config,
  lib,
  sources,
  ...
}:
let
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkIf;

  defaultName = "dux";
  call = "${getExe config.programs.dux-shell.package} ipc call";

  prg = config.self.programs;
  dprg = prg.default;
  isDefaultBar = dprg.statusBar.name == defaultName;
  isDefaultLauncher = dprg.launcher.name == defaultName;
  isDefaultWallpaper = dprg.wallpaper.name == defaultName;
in
{
  imports = [ sources.dux-plugin-registry.nixosModules.default ];

  config = mkIf prg.desktopShell.${defaultName}.enable {
    self.programs.default = {
      statusBar = mkIf isDefaultBar {
        toggle = "${call} bar toggle index 0";
      };
      locker = mkIf (dprg.locker.name == defaultName) {
        cmd = "${call} lock lock";
      };
      powerMenu = mkIf (dprg.powerMenu.name == defaultName) {
        cmd = "${call} powermenu toggle";
      };
      launcher = mkIf isDefaultLauncher {
        cmd = "${call} spotlight toggle";
        emoji = "${call} spotlight toggleQuery ':e '";
      };
      wallpaper = mkIf isDefaultWallpaper {
        nextRandom = "${call} wallpaper next";
        set = "${call} wallpaper set";
        get = "${call} wallpaper get";
      };
    };

    programs.dux-shell = {
      enable = true;
      systemd.enable = isDefaultBar;

      # TODO: settings
      # handle `dprg.notification.name == defaultName` in settings
      # handle isDefaultWallpaper in settings
      # handle `dprg.nightLight.name == defaultName` in settings

      plugins = {
        dankKDEConnect.enable = config.programs.kdeconnect.enable;
        nixPackageRunner.enable = false; # too slow
        # commandRunner.enable = true; # previously used for launcher run
        emojiLauncher.enable = true; # used for launcher emoji
        # calculator.enable = true;
      };
    };
  };
}
