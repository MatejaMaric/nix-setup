{ pkgs, ... }:
{
  # niri reads ~/.config/niri/config.kdl. It's checked with `niri validate` at
  # build time, so a mistake fails the rebuild instead of showing up at login.
  # Edits need a rebuild; niri reloads the file automatically after that.
  xdg.configFile."niri/config.kdl".source =
    pkgs.runCommand "niri-config.kdl" { nativeBuildInputs = [ pkgs.niri ]; }
      ''
        niri validate --config ${./config.kdl}
        cp ${./config.kdl} $out
      '';

  # Writes ~/.config/noctalia/config.toml (validated at build time). This is
  # only the base layer: changes made in Noctalia's settings window are saved
  # to ~/.local/state/noctalia/settings.toml and take precedence.
  programs.noctalia = {
    enable = true;
    # Same package as the NixOS module; needed here for the config validation.
    package = pkgs.noctalia;
    settings = {
      # niri has no polkit agent, so let Noctalia show authentication prompts.
      shell.polkit_agent = true;

      # Lock after 5 minutes idle (same as the GNOME session), screen off 30s later.
      idle.behavior = {
        lock = {
          action = "lock";
          timeout = 300;
          enabled = true;
        };
        screen-off = {
          action = "screen_off";
          timeout = 330;
          enabled = true;
        };
      };
    };
  };
}
