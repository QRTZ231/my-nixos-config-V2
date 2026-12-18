{
  imports = [
    
    #Settings
    ./settings/settings.nix
    ./settings/theme.nix
    ./settings/xdg.nix

    #Programs
    ./programs/default.nix

    ./programs/git/default.nix
    ./programs/obs/default.nix
    ./programs/neovim/default.nix
  ];
}
