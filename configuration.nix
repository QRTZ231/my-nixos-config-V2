{
  imports =
    [
      ./modules/default.nix
      ./overlays/default.nix
      ./hardware-configuration.nix
    ];
  
  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  # Most users should NEVER change this value after the init
  system.stateVersion = "26.05";
}
