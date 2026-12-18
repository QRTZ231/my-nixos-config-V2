{ pkgs, ... }:
{
  users = {
    users.benxvi = {
      isNormalUser = true;
      description = "benxvi";
      home =  "/home/benxvi";
      extraGroups = [ "networkmanager" "wheel" ];
      shell = pkgs.fish;
    };
  };
}
