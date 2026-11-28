{ config, lib, pkgs, programs, ...}:

{
  programs = {    
    # Virt-manager
    virt-manager.enable = true;
    
    # SSH agent
    ssh.startAgent = true;
    
    # Browser-specific programs
    firefox.enable = true;
    
    # Steam and Gamemode
    steam.enable = true;
    gamemode.enable = true;
  };
}
