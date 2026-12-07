{ lib, ... }:
let
  inherit (lib.options) mkEnableOption;

  mkEnableOption' = desc: mkEnableOption desc // { default = true; };
in
{
  options.self.services = {
    udiskie.enable = mkEnableOption' "udiskie, Removable disk automounter";
    syncthing.enable = mkEnableOption' "Syncthing";

    librespot.enable = mkEnableOption "Librespot, Spotify playback daemon";
    arrpc.enable = mkEnableOption "arRPC, Discord RPC server";
    ollama.enable = mkEnableOption "Ollama, Run LLM locally";
    swayidle.enable = mkEnableOption "swayidle, Idle manager";
    kanshi.enable = mkEnableOption "Kanshi, Dynamic display configuration tool";
  };
}
