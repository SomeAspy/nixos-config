{ inputs, ... }:
{
  nix = {

    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
    settings = {
      trusted-users = [
        "root"
        "aiden"
      ];
      abort-on-warn = true;
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"
        "https://kopuz.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "kopuz.cachix.org-1:J2X3AnAYhKTJW5S3aCLoA1ckonQXVNZMQvhZA0YAufw="
      ];
    };
  };
  nixpkgs.config = {
    allowUnfree = true;
  };
  environment.sessionVariables.NIXOS_OZONE_WL = "1"; # I hate electron so much

  # This should "never" change
  system.stateVersion = "26.11";
}
