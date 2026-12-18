{
  programs.plasma = {
    # I'm pretty sure this is literally broken
    # https://github.com/nix-community/plasma-manager/discussions/553
    # https://invent.kde.org/documentation/develop-kde-org/-/work_items/235
    # like, the entire fucking taskbar configs
    panels = [
      {
        widgets = [
          "org.kde.plasma.kickoff"
          {
            iconTasks = {
              launchers = [
                "applications:systemsettings.desktop"
                "applications:pcmanfm-qt.desktop"
                "applications:librewolf.desktop"
                "applications:thunderbird.desktop"
                "applications:beepertexts.desktop"
                "applications:moe.kopuz.kopuz.desktop"
                "applications:org.wezfurlong.wezterm.desktop"
                "applications:com.discord.libdiscord.desktop"

              ];
            };
          }
          "org.kde.plasma.mediacontroller"
          "org.kde.plasma.systemtray"
          "org.kde.plasma.digitalclock"
        ];
      }
    ];
  };
}
