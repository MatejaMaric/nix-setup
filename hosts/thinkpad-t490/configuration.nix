# See available options: man 5 configuration.nix
# Open NixOS manual: nixos-help
{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/niri.nix
    ../../modules/nixos/nix-settings.nix
    ../../modules/nixos/sanoid.nix
    ../../modules/nixos/virt.nix
    ../../modules/nixos/zfs.nix
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    extraModulePackages = [ config.boot.kernelPackages.ddcci-driver ];
    kernelModules = [
      "i2c-dev"
      "ddcci_backlight"
    ];
  };

  time.timeZone = "Europe/Belgrade";
  i18n.defaultLocale = "en_US.UTF-8";

  networking = {
    hostName = "thinkpad-t490";
    hostId = "30aec81d";
    networkmanager.enable = true;
    firewall = {
      enable = true;
      allowedTCPPorts = [ 22 ];
      allowedUDPPorts = [ ];
    };
    hosts = {
      # "127.0.0.1" = ["matejamaric.com" "mail.matejamaric.com" "yota.yu1srs.org.rs"];
    };
  };

  systemd = {
    # services = {
    #   "getty@tty1".enable = false;
    #   "autovt@tty1".enable = false;
    # };
    # targets = {
    #   network-online.enable = lib.mkForce false;
    # };
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users = {
    users.mateja = {
      isNormalUser = true;
      description = "Mateja";
      home = "/home/mateja";
      createHome = true;
      initialHashedPassword = "$y$j9T$7Y49sohFcg3U6XxNq3p8o.$mxii.YiAu0KBEH3oCtxuFoDUJIM.pA4uKy0TWmvP0B1";
      extraGroups = [
        "dialout"
        "lp"
        "networkmanager"
        "scanner"
        "wheel"
      ];
    };
    users.low-privilege = {
      createHome = true;
      description = "Low Privilege";
      home = "/home/low-privilege";
      isNormalUser = true;
    };
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.mateja.imports = [
      ../../modules/home
      ../../modules/home/niri
    ];
  };

  environment = {
    sessionVariables = {
      EDITOR = "nvim";
    };
    systemPackages = with pkgs; [
      # (kodi.withPackages (kodiPkgs: with kodiPkgs; [ youtube ] ))
      # (rWrapper.override { packages = with rPackages; [ tidyverse gtExtras webshot2 ]; })
      # (rstudioWrapper.override{ packages = with rPackages; [ tidyverse gtExtras webshot2 ]; })
      # nheko
      # python312
      # python312Packages.pip
      (pass.withExtensions (exts: [ exts.pass-otp ]))
      alacritty
      buf
      cargo
      cmake
      darktable
      ddcui
      ddcutil
      discord
      electrum
      element-desktop
      elmPackages.elm
      emacs
      feh
      ffmpeg
      firefox
      fractal
      fswatch
      fyne
      gcc
      gh
      ghidra
      gimp
      git
      git-filter-repo
      gnucash
      gnumake
      gnuplot
      gocode-gomod
      godef
      grpcurl
      guestfs-tools
      haskell-language-server
      hdparm
      hledger
      hledger-iadd
      hledger-ui
      hledger-web
      htop
      httpie
      imagemagick
      inkscape
      jq
      kdePackages.okular
      lf
      libguestfs-with-appliance
      libreoffice
      mpv
      neovim
      nil
      nodejs_22
      pandoc
      pciutils
      pcsclite
      pinentry-curses
      pkg-config
      protobuf
      protoc-gen-go
      protoc-gen-go-grpc
      qmk
      rustc
      sanoid
      solaar
      texliveFull
      thonny
      thunderbird
      tmux
      transmission_4-gtk
      tree
      ungoogled-chromium
      unstable.claude-code
      unstable.fence
      unstable.go
      unstable.herdr
      unstable.nono
      unstable.openlogi
      unstable.pi-coding-agent
      unstable.super-productivity
      unzip
      vesktop
      wget
      winbox4
      wl-clipboard
      xca
      xournalpp
      yt-dlp
      zip
    ];
  };
  services.pcscd.enable = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = false;
    settings.KbdInteractiveAuthentication = false;
    settings.PermitRootLogin = "no";
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "23.11"; # Did you read the comment?

}
