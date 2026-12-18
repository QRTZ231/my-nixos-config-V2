{
  description = "benxvi Nix Flake";
  
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lazyvim.url = "github:pfassina/lazyvim-nix";

    matugen.url = "github:InioX/matugen";

    matuwall = {
      url = "github:naurissteins/Matuwall";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    quadra = {
      url = "github:QuadraHQ/Quadra";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = {
    self,
    nixpkgs,
    home-manager,
    mangowm,
    lazyvim,
    matugen,
    matuwall,
    quadra,
    ...
  }@inputs: let
    inherit (nixpkgs) lib;
  in {
    nixosConfigurations.nixos = lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
        inputs.home-manager.nixosModules.home-manager
        inputs.mangowm.nixosModules.mango
        inputs.matugen.nixosModules.default
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = { inherit inputs; };
            users = {
              benxvi = import ./home/default.nix;
            };
          };
        }
      ];
    };
  };
}
