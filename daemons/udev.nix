{ pkgs, ... }: {
  services.udev.packages = with pkgs; [
    # platformio-core.udev https://nixpk.gs/pr-tracker.html?pr=607168 see user/misc.nix
    openocd
  ];
}
