{
  services.flatpak = {
    enable = true;
    # Looking for updates on activation will cause flatpak attempt network connection as soon as it startswhich is stupid.
    # Instead update on a task that is much more likely to happen when the machine is online
    update = {
      onActivation = false;
      auto = {
        enable = true;
        onCalendar = "daily";
      };
    };
    uninstallUnmanaged = true;
    uninstallUnused = true;
    packages = [
      "org.vinegarhq.Sober" # Life is roblox https://www.youtube.com/shorts/0uC0XiXNs0s
      "moe.kopuz.kopuz" # Cache for kopuz isn't reliable
    ];
    remotes = [
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
    ];
  };
}
