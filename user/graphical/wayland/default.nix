{
  lib,
  pkgs,
  config,
  options,
  ...
}:

{
  imports = [
    ../common.nix
    ./sway.nix
    ./niri
  ];

  # Enable screensharing. Don't set `config.common` here: it becomes
  # `~/.config/xdg-desktop-portal/portals.conf`, which shadows the
  # `niri-portals.conf` that niri ships (preferring the gnome portal, which is
  # what implements ScreenCast on niri).
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
    # This file shadows the `niri-portals.conf` that niri ships, so it must
    # repeat niri's settings as well as add ours.
    config.niri = {
      # Stock: copied verbatim from niri's `niri-portals.conf`.
      default = [
        "gnome"
        "gtk"
      ];
      "org.freedesktop.impl.portal.Access" = [ "gtk" ];
      "org.freedesktop.impl.portal.Notification" = [ "gtk" ];
      "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];

      # Ours: the gnome portal delegates FileChooser to Nautilus, which we
      # don't have, so file dialogs fail. Use gtk's instead.
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
    };
  };

  xdg.configFile."sirula/config.toml".source = (pkgs.formats.toml { }).generate "sirula-config" {
    # Switch to left side
    anchor_left = true;
    anchor_right = false;
  };

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
  };

  home.packages = with pkgs; [
    #swaylock
    #iswayidle
    wl-clipboard
    mako # notification daemon
    alacritty # Alacritty is the default terminal in the config
    wofi
    sirula # Launcher
  ];

  services.gammastep = import ../redshift.nix;
}
