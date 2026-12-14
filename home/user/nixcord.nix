{
  programs.nixcord = {
    enable = true;
    discord = {
      enable = false;
      phoenix = {
        enable = true;
        sunbird = {
          enable = true;
          config = {
            plugins = {
              # Quality of life
              blur-nsfw.enable = true;
              call-timer.enable = true;
              disable-call-idle.enable = true;
              gif-paste.enable = true;
              message-logger.enable = true;
              no-f1.enable = true;
              platform-indicators.enable = true;
              reviewdb.enable = true;
              translate.enable = true;
              view-icons.enable = true;
              view-raw.enable = true;

              # I don't care for Discord's stupid shit.
              native-titlebar.enable = true;
              no-ads.enable = true;
              no-animations.enable = true;
              no-profile-themes.enable = true;
              no-telemetry.enable = true;
            };
          };
        };
      };
    };
  };
}
