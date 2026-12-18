{
  xdg = {
    userDirs = {
      enable = true;
      createDirectories = true;
    };
    desktopEntries = {
    #Insert Desktop Entries

      "org.neovim.nvim" = {
        name = "Neovim";
        genericName = "Text Editor";
        comment = "Text Editor";
        icon = "nvim";
        exec = "kitty -e nvim %F";
        terminal = false;
        mimeType = [ "text/plain" ];
      };
      nvim = {
        name = "Neovim wrapper";
	      noDisplay = true;
      };
      qt5ct = {
        name = "Qt5 Settings";
	      exec = "qt5ct";
	      noDisplay = true;
      };
      qt6ct = {
        name = "Qt6 Settings";
	      exec = "qt6ct";
	      noDisplay = true;
      };
      btop = {
        name = "btop++";
        noDisplay = true;
      };
    };
  };
}
