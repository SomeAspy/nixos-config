{ pkgs, ... }: {
  # unlock kwallet at login
  security.pam.services.ly = {
    enableKwallet = true;
  };
  services.desktopManager.plasma6.enable = true;
  programs = {
    kde-pim.enable = false; # Literally never asked for this shit
    kdeconnect.enable = false;
  };
  environment = {
    plasma6.excludePackages = with pkgs.kdePackages; [
      # keep-sorted start
      ark # compression gui
      discover # flatpak store gui
      dolphin
      elisa # Music player
      gwenview
      kate # IDE
      khelpcenter
      konsole
      krdp # RDP is for losers
      kunifiedpush
      okular # Document viewer
      plasma-browser-integration
      plasma-workspace-wallpapers
      print-manager
      qrca # QR maker/reader - I'm pretty sure the only place this is even used is for sharing wifi passwords
      # spectacle # Flameshot v14 STILL sucks
      # keep-sorted end

      # Things ignored here
      #  # Plasma 6 currently has non-optional packages that I think should be optional. Waiting for https://github.com/NixOS/nixpkgs/pull/529094 I guess
      baloo
      baloo-widgets
      kinfocenter

    ];

  };
}
