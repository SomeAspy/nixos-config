{
  programs.nh = {
    enable = true;
    flake = "/home/aiden/nixos-config";
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep-since 14d --keep 5";
    };
  };
}
