{
  services = {
    printing.enable = false; # I use this like once in a blue moon, but every time I do I'm in a rush and don't want to deal with nix
    # Ammendment to above, cups is hanging shutdown for 30s
    fwupd.enable = true; # putting in global even though firmware capsules on desktop is basically non-existent, heres to hoping
    fstrim.enable = true; # Fallback, used for /boot too I guess

    # Required System flatpak service
    flatpak.enable = true;

    # For pcmanfm-qt
    gvfs.enable = true;
    udisks2.enable = true;
    bootvine.enable = true;
    speechd.enable = false;
    orca.enable = false;
  };
  systemd.services.NetworkManager-wait-online.enable = false;
}
