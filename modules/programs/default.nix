{ pkgs, inputs, ... }:
{
  environment = {
    systemPackages = with pkgs; [
      
      #Desktop
      waybar
      fuzzel
      swaynotificationcenter
      awww
      hyprlock
      wlogout
      
      #Applications
      firefox
      kitty
      nautilus
      loupe
      showtime
      papers
      pavucontrol

      #Utilities
      matugen
      matuwall
      adw-gtk3
      wlr-randr
      wl-clipboard
      libnotify
      grim
      papirus-icon-theme
      fd
      ripgrep
      ffmpegthumbnailer
      usbutils
    ];
    pathsToLink = [
      "/bin"
      "/share/thumbnailers"
      "/share/themes"
    ];
  };
  nixpkgs.config.allowUnfree = true;
}
