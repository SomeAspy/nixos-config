{

  xdg.configFile."labwc/rc.xml".source = ./labwc/rc.xml;
  wayland.windowManager.labwc = {
    autostart = [ "noctalia &" ];
    enable = true;
  };
  programs = {
    noctalia.enable = true;
  };
}
