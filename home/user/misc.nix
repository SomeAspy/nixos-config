{ pkgs, ... }: {
  systemd.user.sessionVariables.SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
  home.sessionVariables.SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
  home.packages = with pkgs; [
    pinentry-qt
    syncplay
    yt-dlp
    wezterm
    qalculate-qt
    qimgv
    btop
    obs-studio
    discordchatexporter-cli
    d2
    libreoffice-qt
    rendercv
    kicad
    kdePackages.kolourpaint
    (tesseract.override { enableLanguages = [ "eng" ]; })
    qbittorrent

    # Development
    nodejs
    pnpm
    nixd
    clang-tools
    clang
    # platformio # https://nixpk.gs/pr-tracker.html?pr=607168 see daemons/udev.nix
    nixfmt
  ];
  programs = {
    direnv.enable = true;
    rbw.enable = true;
  };
}
