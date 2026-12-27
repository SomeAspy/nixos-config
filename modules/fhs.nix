{ pkgs, ... }: {
  services.envfs.enable = true;
  # https://wiki.nixos.org/wiki/Nix-ld
  programs.nix-ld = {
    enable = true; # Compile programs that assume the standard FHS properly
    libraries = with pkgs; [
      ncurses5
      elfutils
      # Pulls in the libs already installed from programs.steam - from the nix-ld wiki page
      (pkgs.runCommand "steamrun-lib" { } "mkdir $out; ln -s ${pkgs.steam-run.fhsenv}/usr/lib64 $out/lib")
    ];
  };
}
