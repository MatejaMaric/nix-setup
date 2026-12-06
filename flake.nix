{
  description = "Nix Flake for configuring systems I use";

  inputs = {
    nixpkgs.url = "github:/NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:/NixOS/nixpkgs/nixpkgs-unstable";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    home-manager.url = "github:/nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs:
  let
    thinkpadT490Setup = import ./hosts/thinkpad-t490;
  in {
    nixosConfigurations.thinkpad-t490 = thinkpadT490Setup inputs;
  };
}
