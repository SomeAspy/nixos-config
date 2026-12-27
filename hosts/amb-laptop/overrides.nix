{ pkgs, ... }: {
  hardware.graphics = {
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
      intel-compute-runtime
    ];
  };
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  };
  security.pam.services = {
    #sudo.fprintAuth = true;
    #polkit-1.fprintAuth = true;
  };
  services = {
    #fprintd.enable = true;
    keyd.keyboards.default.ids = [
      "0001:0001:09b4e68d"
    ];
  };
  home-manager.users."aiden" = {
    programs = {
      plasma = {
        input.touchpads = [
          {
            # ThinkPad X1 Carbon Gen 13 standard Touchpad
            name = "SYNA802E:00 06CB:CFA8 Touchpad";
            vendorId = "06cb";
            productId = "cfa8";
            naturalScroll = true;
            tapToClick = false;
            rightClickMethod = "twoFingers";
          }
        ];
        powerdevil = {
          AC = {
            powerProfile = "balanced";
          };
        };
      };
    };
  };
}
