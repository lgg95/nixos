# home-manager

{ config, pkgs, ... }:

{
  home.username = "lgg";
  home.homeDirectory = "/home/lgg";
  home.stateVersion = "25.05";
  
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ]
  
  programs.home-manager.enable = true;
  programs.waveterm.enable = true;
  
  fonts.packages = [
   pkgs.nerd-fonts.hack
   pkgs.jetbrains-mono
  ];
  
  home.packages = with pkgs; [
    btop
    lsd
    bat
    duf
    dust
    fd
    tldr
    wget
    feh
    gnome-tweaks
    ranger
    fastfetch
    oh-my-posh
    kitty
    proton-pass
    protonvpn-gui
    obsidian
    simple-scan
    conky
    vivaldi
    gimp-with-plugins
    git
    gnome-boxes
    gnomeExtensions.blur-my-shell
    gnomeExtensions.clipboard-indicator
    ];
    
  home.file = {};
  home.sessionVariables = {};
}
