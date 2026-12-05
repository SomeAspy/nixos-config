{ pkgs, ... }: {
  users.groups.plugdev = { }; # Stop logspam
  users.users."aiden" = {
    isNormalUser = true;
    description = "Aiden";
    shell = pkgs.fish;
    extraGroups = [
      "networkmanager"
      "wheel"
      "tss" # TPM
      "dialout"
      "plugdev"
    ];
  };
}
