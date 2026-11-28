{ config, libs, pkgs, ... }:
{
  users.users.eepyberry = {
    shell = pkgs.zsh;
    isNormalUser = true;
    createHome = true;
    extraGroups = [ "networkmanager" "wheel" "docker" "libvirtd" ];
  };
}
