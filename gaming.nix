{ config, lib, pkgs, ... }:

{
  # For Display
  programs.niri.enable = true;
  # programs.niri.package = pkgs.niri-unstable; # Urayde Fork for tearing

  programs.dms-shell.enable = true;
  # programs.steam.enable = true;

  #environment.systemPackages = with pkgs; [
  #  protonplus
  #  faugus-launcher
  #];

}
