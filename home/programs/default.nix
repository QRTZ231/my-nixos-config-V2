{ pkgs, ... }:
{
  home.packages = with pkgs; [
    
    #Applications
    kdePackages.kdenlive
    prismlauncher
    photocraft
    quadra
    pinta

    #Terminal CLI
    fastfetch
    pfetch-rs
    cava
    btop
    lavat

    #Misc
    glib
  ];
}
