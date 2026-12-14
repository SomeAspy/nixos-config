{
  programs = {
    gamemode.enable = true;
    steam = {
      # More configs in hosts/amb-desktop/overrides.nix
      enable = true;
      remotePlay.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true; # Realistically I don't use this
    };
  };
}
