# NixOS

{ config, pkgs, ... }:

{
  imports = [ /etc/nixos/hardware-configuration.nix ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  networking.hostName = "nixos"; 
  networking.networkmanager.enable = true;
  
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "fr_FR.UTF-8";

  services.xserver.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };
  console.keyMap = "fr";
  
  fonts.packages = [
   pkgs.nerd-fonts.hack
   pkgs.jetbrains-mono
  ];

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users.lgg = {
    isNormalUser = true;
    description = "lgg";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  services.displayManager = {
    autoLogin.enable = true;
    autoLogin.user = "lgg";
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [];

  environment.gnome.excludePackages = with pkgs; [
     gnome-maps
     geary
     yelp
     gnome-software
     gnome-contacts
     gnome-music
     gnome-console
     epiphany
  ];		
  
  system.stateVersion = "25.05";
}

