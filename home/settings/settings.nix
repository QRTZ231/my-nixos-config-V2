{ pkgs, ... }:
{
  home = {
    username = "benxvi";
    homeDirectory = "/home/benxvi";
    stateVersion = "26.05";

    pointerCursor = {
      enable = true;
      gtk.enable = true;
      x11.enable = true;
      package = pkgs.whitesur-cursors;
      name = "WhiteSur-cursors";
      size = 24;
    };
    sessionVariables = {
      AMD_VULKAN_ICD = "RADV";
    };
  };
}
