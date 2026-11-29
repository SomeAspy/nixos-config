{
  inputs,
  lib,
  ...
}:
{
  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "old";
    sharedModules = lib.flatten [
      (lib.fileset.toList (lib.fileset.fileFilter (file: file.hasExt "nix") ./global))
      {
        home.stateVersion = "26.11";
        home.enableNixpkgsReleaseCheck = false; # TEMP
        xdg.enable = true; # populates XDG variable names
      }
    ];
    users = {
      "aiden" = {
        imports = lib.flatten [
          (lib.fileset.toList (lib.fileset.fileFilter (file: file.hasExt "nix") ./user))
          inputs.plasma-manager.homeModules.plasma-manager
          inputs.pear-desktop-nix.homeManagerModules.default
          inputs.nixcord.homeModules.nixcord
        ];
      };
      "root" = {
        # Force home manager to apply global programs to root
      };
    };
  };
}
