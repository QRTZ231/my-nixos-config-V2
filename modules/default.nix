{
  imports = [
  
    #System Configuration
    ./system/boot.nix
    ./system/hardware.nix
    ./system/network.nix
    ./system/services.nix
    ./system/settings.nix

    #Desktop Configurations
    ./desktop/fonts.nix
    ./desktop/locales.nix
    ./desktop/programs.nix
    ./desktop/user.nix
    ./desktop/misc.nix

    #Programs
    ./programs/default.nix
  ];
}
