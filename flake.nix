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

  outputs =
    inputs:
    let
      system = "x86_64-linux";
      pkgs = inputs.nixpkgs.legacyPackages.${system};
      thinkpadT490Setup = import ./hosts/thinkpad-t490;
    in
    {
      nixosConfigurations.thinkpad-t490 = thinkpadT490Setup inputs;

      # `nix fmt` formats the whole repo (treefmt running nixfmt). Plain `nixfmt`
      # would wait on stdin, since `nix fmt` no longer passes `.` by default.
      formatter.${system} = pkgs.nixfmt-tree;

      # `nix develop`
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          deadnix
          nixd
          nixfmt
        ];
      };

      # `nix flake check` builds every host's full system closure.
      checks.${system} = builtins.mapAttrs (
        _: host: host.config.system.build.toplevel
      ) inputs.self.nixosConfigurations;
    };
}
