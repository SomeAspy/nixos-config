{ pkgs, inputs, ... }:
{
  environment.systemPackages = [
    inputs.kopuz.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
