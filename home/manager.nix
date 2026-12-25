{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  home-manager = {

    extraSpecialArgs = { inherit inputs; };
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "old";
    sharedModules =
      (lib.fileset.toList (lib.fileset.fileFilter (file: file.hasExt "nix") ./global))
      ++ [
        {
          home.stateVersion = "26.11";
          xdg = {
            enable = true; # populates XDG variable names

          };
        }
      ];
    users = {
      "aiden" = {

        imports = (lib.fileset.toList (lib.fileset.fileFilter (file: file.hasExt "nix") ./user)) ++ [
          inputs.plasma-manager.homeModules.plasma-manager
          inputs.nixcord.homeModules.nixcord
        ];
      };
      "root" = {
        # Force home manager to apply global programs to root
      };
    };
  };
}
