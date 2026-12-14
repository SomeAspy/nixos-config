{ pkgs, ... }: {
  home.packages = with pkgs; [

    croc
    fastfetch
    wget
    whois # Apparently whois is falling out of use in favor of RDAP
    rdap
    tldr
    nerd-fonts.jetbrains-mono
    sbctl
    moor
    python3

    # List of things that should be in the default install of Nix but aren't
    file
    traceroute
    unzip
    zip
    usbutils
    psmisc
  ];
}
