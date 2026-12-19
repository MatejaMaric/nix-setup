# niri (scrollable-tiling Wayland compositor) with the Noctalia shell.
# Adds a "Niri" session to GDM next to GNOME; pick it on the login screen.
# The niri config and Noctalia settings live in modules/home/niri/.
{ pkgs, ... }:
{
  # Registers the session with GDM and sets up portals and gnome-keyring.
  # Also makes niri GDM's default session (mkDefault); GDM still remembers
  # whichever session you last picked.
  programs.niri.enable = true;

  programs.noctalia = {
    enable = true;
    package = pkgs.noctalia;
    # NetworkManager, Bluetooth, UPower and power-profiles-daemon, which
    # Noctalia's widgets use. All of them are already on for GNOME.
    recommendedServices.enable = true;
  };

  # niri has no built-in XWayland; it runs xwayland-satellite automatically
  # when it's installed, so X11-only apps (Ghidra, WinBox, ...) keep working.
  environment.systemPackages = [ pkgs.xwayland-satellite ];
}
