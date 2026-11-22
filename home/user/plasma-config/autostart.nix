{
  pkgs,
  lib,
  ...
}:
{
  xdg.configFile = {
    "autostart/seafile-client.desktop".text = ''
      [Desktop Entry]
      Name=SeaFile
      Comment=Starts SeaFile process
      Exec=${lib.getExe pkgs.seafile-client}
      Type=Application
      Terminal=false
      NoDisplay=false
    '';

    "autostart/beeper.desktop".text = ''
      [Desktop Entry]
      Name=Beeper
      Comment=Starts Beeper process
      Exec=${lib.getExe pkgs.beeper}
      Type=Application
      Terminal=false
      NoDisplay=false
    '';

    "autostart/thunderbird.desktop".text = ''
      [Desktop Entry]
      Name=Thunderbird
      Comment=Starts Thunderbird process
      Exec=${lib.getExe pkgs.thunderbird}
      Type=Application
      Terminal=false
      NoDisplay=false
    '';
  };
}
