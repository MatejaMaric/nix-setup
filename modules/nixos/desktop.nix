# GNOME desktop with sound, bluetooth, printing and scanning.
{ pkgs, ... }: {
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us";
      variant = "";
    };
    # libinput.enable = true; # Enable touchpad support (enabled default in most desktopManager).
  };

  services.displayManager.gdm = {
    enable = true;
    # debug = true;
  };
  services.desktopManager.gnome = {
    enable = true;
    # debug = true;
  };

  environment.sessionVariables.XCURSOR_THEME = "Adwaita";

  fonts.packages = with pkgs; [
    nerd-fonts.commit-mono
    source-code-pro
  ];

  # Enable auto-discovery of network printers
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };

  # Enable support for SANE scanners
  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ];
  };

  # Enable sound with pipewire.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
