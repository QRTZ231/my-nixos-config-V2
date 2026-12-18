{ config, pkgs, ... }:
{
  programs = {
    mango.enable = true;
    matugen = {
      enable = true;
      variant = "dark";
    };
    dconf.enable = true;
    fish.enable = true;
    neovim = {
      enable = true;
      defaultEditor = true;
    };
    xwayland.enable = true;
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };
    localsend = {
      enable = true;
      openFirewall = true;
    };
    gamemode.enable = true;
    nix-ld.enable = true;
  };
}
