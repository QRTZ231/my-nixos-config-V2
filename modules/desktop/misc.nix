{ pkgs, ... }:
{
  xdg.portal = {
    enable = true;
    wlr = {
      enable = true;
      settings = {
        screencast = {
	  chooser_type = "dmenu";
	  chooser_cmd = "${pkgs.fuzzel}/bin/fuzzel --dmenu";
	};
      };
    };
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };
}
