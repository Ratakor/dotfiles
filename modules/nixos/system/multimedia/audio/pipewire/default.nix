# https://wiki.nixos.org/wiki/PipeWire
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.trivial) isx86Linux;
  inherit (lib.modules) mkIf;

  cfg = config.self.system.audio;
in
{
  config = mkIf cfg.enable {
    services.pipewire = {
      enable = true;
      audio.enable = true;

      alsa = {
        enable = true;
        support32Bit = isx86Linux pkgs;
      };
      pulse.enable = true;
    };

    # provide pw-jack wrapper to run applications that require JACK
    # environment.systemPackages = [ config.services.pipewire.package.jack ];

    # That's probably not needed.
    # systemd.user.services = {
    #   pipewire.wantedBy = [ "default.target" ];
    #   pipewire-pulse.wantedBy = [ "default.target" ];
    # };

    # Required by pipewire
    security.rtkit.enable = true;
  };
}
