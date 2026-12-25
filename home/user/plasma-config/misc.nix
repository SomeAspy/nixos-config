{
  xdg.configFile."systemd/user/kde-baloo.service".text = ""; # Baloo tries to start despite being explicitely disabled and coredumps literally tens of thousands of times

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
