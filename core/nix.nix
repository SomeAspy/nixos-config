{ inputs, ... }:
{
  nix = {
    optimise.automatic = true;
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
    settings = {
      trusted-users = [
        "root"
        "aiden"
      ];
      abort-on-warn = true;
      experimental-features = [
        # https://nix.dev/manual/nix/2.35/development/experimental-features
        "nix-command"
        "flakes"
      ];
      substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
    };
  };
  nixpkgs.config = {
    allowUnfree = true;
  };
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1"; # I hate electron so much
    GTK_USE_PORTAL = "1"; # See above comment
  };

  # This should "never" change
  system.stateVersion = "26.11";

  # Use ramdisk for scratch
  fileSystems."/nix/var/nix/builds" = {
    device = "tmpfs";
    fsType = "tmpfs";
    options = [
      "size=50%"
      "mode=0755"
    ];
  };
}
