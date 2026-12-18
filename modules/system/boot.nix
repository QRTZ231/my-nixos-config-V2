{ pkgs, ... }:
{
  boot = {
    loader = {
      limine = {
        enable = true;
        efiSupport = true;
        maxGenerations = 7;
      };
      efi.canTouchEfiVariables = true;
    };
    
    kernelParams = [
      "quiet"
      "splash"
      "threadirqs"
    ];

    zswap = {
      enable = true;
      compressor = "zstd";
      maxPoolPercent = 25;
    };

    kernelPackages = pkgs.linuxPackages_latest;
  };
}
