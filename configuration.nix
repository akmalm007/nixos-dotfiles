{ config, lib, pkgs, ... }:

{
  imports =
    [
      /etc/nixos/hardware-configuration.nix
    ];

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.efiInstallAsRemovable = true;
  boot.loader.efi.efiSysMountPoint = "/boot";
  # Define on which hard drive you want to install Grub.
  boot.loader.grub.device = "nodev"; # or "nodev" for efi only

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "anabasis";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Jakarta";

  services.displayManager.ly.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  # services.pipewire = {
  #   enable = true;
  #   pulse.enable = true;
  # };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.akmal = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;

  nixpkgs.config.allowUnfree = true;

  programs.firefox.enable = true;
  #programs.dms-shell.enable = true;
  #programs.steam.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    alacritty
    wget
    #librewolf
  ];

  # Font
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    # nerd-fonts.iosevka
  ];

  # List services to enable:
  services.openssh.enable = true;

  networking.firewall.enable = false;

  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "26.05"; # Did you read the comment?
}


