{ lib, ... }:
{
  services.flatpak = {
    enable = true;
    # Having this enabled causes flatpak to attempt a network connection task at boot, which is stupid
    update.onActivation = false;
    # Update instead on a daily task (This doesn't entirely fix the issue consistently, see unitConfig near bottom)
    update.auto = {
      enable = true;
      onCalendar = "daily";
    };
    uninstallUnmanaged = true;
    packages = [
      "org.vinegarhq.Sober" # Life is roblox https://www.youtube.com/shorts/0uC0XiXNs0s
      "moe.kopuz.kopuz" # I'm not a fan of building this from source on my fucking laptop
    ];
    remotes = [
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
    ];
  };
  # Stop trying to update prior to network connection. This should be default behavior...
  systemd.services."flatpak-managed-install" = {
    wantedBy = lib.mkForce [ ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
  };
}
