{
  nixpkgs,
  nixpkgs-unstable,
  home-manager,
  nixos-hardware,
  disko,
  ...
}:
let
  # Shared by the stable package set and `pkgs.unstable`.
  nixpkgsConfig = {
    allowUnfreePredicate =
      pkg:
      builtins.elem (nixpkgs.lib.getName pkg) [
        "claude-code"
        "discord"
        "discord-unwrapped"
        "winbox"
      ];
    permittedInsecurePackages = [
      # "olm-3.2.16"
      # "electron-36.9.5" # used by RStudio
      # "electron-37.10.3"
    ];
  };
in
nixpkgs.lib.nixosSystem {
  modules = [
    {
      nixpkgs.hostPlatform = "x86_64-linux";
      nixpkgs.config = nixpkgsConfig;
      nixpkgs.overlays = [
        (final: prev: {
          unstable = import nixpkgs-unstable {
            inherit (final.stdenv.hostPlatform) system;
            config = nixpkgsConfig;
          };
        })
      ];
    }

    disko.nixosModules.disko
    ../../modules/disko/thinkpad-t490.nix
    {
      _module.args.disks = [ "/dev/nvme0n1" ];
      _module.args.mainPool = "rpool";
    }

    ./hardware-configuration.nix
    nixos-hardware.nixosModules.lenovo-thinkpad-t490

    home-manager.nixosModules.home-manager
    ./configuration.nix
  ];
}
