{ pkgs, ... }: {
  systemd.user.sessionVariables.SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
  home.sessionVariables.SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
  home.packages = with pkgs; [
    # keep-sorted start
    (tesseract.override { enableLanguages = [ "eng" ]; })
    biome
    btop
    clang
    clang-tools
    croc
    d2
    discordchatexporter-cli
    fastfetch
    fdupes
    file
    kdePackages.kolourpaint
    keep-sorted
    kicad
    moor
    nerd-fonts.jetbrains-mono
    nixd
    nixfmt
    nodejs
    obs-studio
    pinentry-qt
    pnpm
    psmisc
    python3
    qalculate-qt
    qbittorrent
    qimgv
    rdap
    rendercv
    sbctl
    syncplay
    tldr
    traceroute
    unzip
    usbutils
    wezterm
    wget
    whois # Apparently whois is falling out of use in favor of RDAP
    yt-dlp
    zip
    jq
    # platformio # https://nixpk.gs/pr-tracker.html?pr=607168 see daemons/udev.nix
    # libreoffice-qt # As needed I guess. Can miss Hydra a lot.

    # keep-sorted end
  ];
  programs = {
    direnv.enable = true;
    rbw.enable = true;
  };
}
