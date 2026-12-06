{ config, pkgs, ... }:
{

  # Enable dconf (System Management Tool)
  programs.dconf.enable = true;
  # Enable virt-manager (besides adding the virt-manager package, it also sets appropriate dconf parametars)
  programs.virt-manager.enable = true;

  users = {
    # Add user to libvirtd group
    users.mateja.extraGroups = [
      "libvirtd"
    ];
  };

  # Install necessary packages
  environment.systemPackages = with pkgs; [
    # virt-manager # already added
    virt-viewer
    spice
    spice-gtk
    spice-protocol
    virtio-win
    win-spice
    # gnome.adwaita-icon-theme # needed only if you don't have gnome installed
  ];

  # Manage the virtualisation services
  virtualisation = {
    libvirtd = {
      enable = true;
      qemu = {
        swtpm.enable = true;
      };
    };
    spiceUSBRedirection.enable = true;
    # Rootless Docker: the daemon runs as a systemd user service with your
    # own permissions, so access to it no longer equals root (unlike the
    # `docker` group with the rootful daemon).
    docker.rootless = {
      enable = true;
      # Points DOCKER_HOST at $XDG_RUNTIME_DIR/docker.sock so the CLI finds it.
      setSocketVariable = true;
    };
  };

  services.spice-vdagentd.enable = true;
}
