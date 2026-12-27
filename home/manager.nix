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
    sharedModules = [
      {
        home.stateVersion = "26.11";
        xdg = {
          enable = true; # populates XDG variable names
        };
      }
    ];
    users."aiden".imports =
      (lib.fileset.toList (lib.fileset.fileFilter (file: file.hasExt "nix") ./user))
      ++ [
        inputs.plasma-manager.homeModules.plasma-manager
        inputs.nixcord.homeModules.nixcord
        inputs.nix-flatpak.homeManagerModules.nix-flatpak
      ];
  };
}
