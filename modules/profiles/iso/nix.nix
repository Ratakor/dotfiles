{
  config,
  lib,
  self,
  ...
}:
let
  inherit (lib.strings) getName;
in
{
  imports = [
    "${toString self}/modules/nixos/programs/_core/nix/substituters.nix"
  ];

  # Tell the Nix evaluator to garbage collect more aggressively.
  # This is desirable in memory-constrained environments that don't
  # (yet) have swap set up.
  environment.variables.GC_INITIAL_HEAP_SIZE = "1M";

  nix.settings = {
    trusted-users = [ "@wheel" ];

    experimental-features = [
      "nix-command"
      "flakes"
      (if (getName config.nix.package) == "lix" then "pipe-operator" else "pipe-operators")
    ];

    log-lines = 50;
    http-connections = 50;
    connect-timeout = 5;
    warn-dirty = false;
    auto-optimise-store = false;
    accept-flake-config = false;
  };
}
