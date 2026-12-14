{ pkgs, ... }: {
  systemd.user.sessionVariables.SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
  home.sessionVariables.SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
  home.packages = with pkgs; [
    pinentry-qt
    syncplay
    prismlauncher
    yt-dlp
    wezterm
    qalculate-qt
    qimgv
    btop
    r2modman
    obs-studio
    audacity
    discordchatexporter-cli
    d2
    onlyoffice-desktopeditors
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
    platformio
    nixfmt
  ];
  programs = {
    direnv.enable = true;
    rbw.enable = true;
  };
}
