{ pkgs, ... }:
{
  # Don't drop a nuclear bomb on my cpu when someone sends an image (by gemini because this bit is way over my head)
  home.packages = [
    (pkgs.writeShellScriptBin "xdg-mime" ''
      if [[ "$1" == "query" && "$2" == "default" && "$3" == x-scheme-handler/discord-* ]]; then
        exit 0
      fi
      exec ${pkgs.xdg-utils}/bin/xdg-mime "$@"
    '')
  ];
  programs.nixcord = {
    enable = true;
    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };
    config.plugins.sunbird = {
      # keep-sorted start
      blur-nsfw.enable = true;
      call-timer.enable = true;
      disable-call-idle.enable = true;
      gif-paste.enable = true;
      image-zoom.enable = true;
      message-logger.enable = true;
      native-titlebar.enable = true;
      no-ads.enable = true;
      no-animations.enable = true;
      no-f1.enable = true;
      no-profile-themes.enable = true;
      no-telemetry.enable = true;
      platform-indicators.enable = true;
      reviewdb.enable = true;
      server-details.enable = true;
      show-timeout-duration.enable = true;
      translate.enable = true;
      view-icons.enable = true;
      view-raw.enable = true;
      # keep-sorted end
    };
  };
}
