{ config, pkgs, inputs, ... }:
let
  kde6 = with pkgs; [
    kdePackages.discover # Optional: Software center for Flatpaks/firmware updates
    kdePackages.kcalc # Calculator
    kdePackages.kcharselect # Character map
    kdePackages.kclock # Clock app
    kdePackages.kcolorchooser # Color picker
    kdePackages.kolourpaint # Simple paint program
    kdePackages.ksystemlog # System log viewer
    kdePackages.sddm-kcm # SDDM configuration module
    kdiff3 # File/directory comparison tool
    
    # Hardware/System Utilities (Optional)
    kdePackages.isoimagewriter # Write hybrid ISOs to USB
    kdePackages.partitionmanager # Disk and partition management
  ];

  security = with pkgs; [
    gnupg
  ];

  dev = with pkgs; [
    jetbrains-toolbox
    devenv
    git
    wget
  ];

  graphics = with pkgs; [
    blender
    aseprite
    drawio
    krita
    pinta
  ];

  software = with pkgs; [
    protonplus
    prismlauncher
    filezilla
  ];

  multimedia = with pkgs; [
    obs-studio
    vlc
    easyeffects
  ];
  
  fonts = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  utils = with pkgs; [
    nvtopPackages.nvidia
    hardinfo2
    wayland-utils
    wl-clipboard
    pciutils
    tree
    nano
    pigz
    hyfetch
    fastfetch
    highlight
    starship
  ];
in
{
  environment.systemPackages = with pkgs; []
  ++ kde6
  ++ security
  ++ dev
  ++ graphics
  ++ software
  ++ multimedia
  ++ fonts
  ++ utils;
}
