{ config, lib, pkgs, programs, ...}:

{
  programs = {    
    # Virt-manager
    virt-manager.enable = true;
    
    # Binaries
    nix-ld.enable = true;
       
    # SSH/GPG agents
    ssh.startAgent = true;
    gnupg.agent.enable = true;

    # Shell
    zsh.enable = true;
    starship.enable = true;
    direnv.enable = true;
    
    # Browser-specific programs
    firefox.enable = true;
    
    # Steam and Gamemode
    steam.enable = true;
    gamemode.enable = true;
  };
}
