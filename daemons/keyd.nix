{
  services.keyd = {
    enable = true;
    keyboards.default = {
      settings = {
        main = {
          # Capslock just seems like a minor annoyance. I can't remember the last time I intentionally used it. Maybe games?
          capslock = "lshift";
          # literally the worst key ever
          "leftshift+leftmeta+f23" = "sysrq";
        };
      };
    };
  };
}
