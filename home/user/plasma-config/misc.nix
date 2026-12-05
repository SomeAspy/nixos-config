{
  programs.plasma = {
    overrideConfig = true;
    enable = true;
    workspace = {
      colorScheme = "BreezeDark";
      splashScreen = {
        engine = "none";
        theme = "None";
      };
    };
    kwin.effects = {
      shakeCursor.enable = false;
      zoom.enable = false;
    };
    session.sessionRestore.restoreOpenApplicationsOnLogin = "startWithEmptySession";
    configFile = {
      "baloofilerc"."Basic Settings"."Indexing-Enabled" = false;
      "plasmaparc"."General"."VolumeStep" = 1;
      "krunnerrc"."General"."ActivateWhenTypingOnDesktop" = false;
      "kdeglobals"."General" = {
        "TerminalApplication" = "wezterm";
        "TerminalService" = "org.wezfurlong.wezterm.desktop";
      };
    };
  };
}
