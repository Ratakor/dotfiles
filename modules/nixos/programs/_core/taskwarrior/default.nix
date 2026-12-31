{ pkgs, ... }:
{
  hm.programs.taskwarrior = {
    enable = false;
    package = pkgs.taskwarrior3;
  };
  # TODO: look at taskwarrior-sync
}
