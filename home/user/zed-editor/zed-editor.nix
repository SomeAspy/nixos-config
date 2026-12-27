{ config, ... }: {
  programs.zed-editor = {
    enable = true;
    defaultEditor = true;
  };

  # I don't want to manually fuck with the config file every time I want to make a tiny change
  # Not cursed at all
  xdg.configFile."zed/settings.json".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/home/user/zed-editor/settings.jsonc";
}
