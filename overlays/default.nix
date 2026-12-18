{ inputs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: let
      system = prev.stdenv.hostPlatform.system;
    in { 
      matugen = inputs.matugen.packages.${system}.default;
      matuwall = inputs.matuwall.packages.${system}.default;
      quadra = inputs.quadra.packages.${system}.quadra;
    })
  ];

  #Insert here custom modifications
  imports = [
    ./localsendfix.nix
  ];
}
