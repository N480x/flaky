{ config, pkgs, ... }:
{
  users.users.meKuxh = {
    isNormalUser = true;
    description = "";
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;
  };

  programs = {
    zsh.enable = true;
    firefox.enable = true;
  };
}
