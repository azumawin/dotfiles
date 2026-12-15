{
  pkgs,
  ...
}:

{
  # recursive = true matters here: without it ~/.config/hypr becomes a single symlink
  # into the read-only store and the per-host monitors.conf from home.nix cannot be
  # added alongside it.
  xdg.configFile."hypr" = {
    source = ../stowable-configs/hypr/.config/hypr;
    recursive = true;
  };

  # the compositor itself comes from programs.hyprland.enable in configuration.nix,
  # everything below is the stuff plasma used to provide and now has to be explicit.
  home.packages = with pkgs; [
    # hypr ecosystem, one per config file in stowable-configs/hypr
    hyprpaper # wallpaper, replaces the plasma wallpaper plugin
    hypridle # idle/dpms, replaces kscreenlocker's timeouts
    hyprshot # screenshots, replaces spectacle
    hyprcursor

    # desktop shell bits
    cliphist # clipboard history, replaces klipper
    wl-clipboard
    wlogout # power menu, replaces the kickoff leave menu
    nwg-displays # gui monitor arranger, writes to ~/.config/hypr/monitors.conf

    hyprpicker
    pamixer
    jq

    # the keybinds in keybinds.conf shell out to these
    brightnessctl
    playerctl
    pavucontrol
    grim
    slurp

    networkmanagerapplet
    blueman

    kdePackages.dolphin

    kdePackages.gwenview
  ];

  # hyprpolkitagent only ships a systemd user unit and a dbus service, no bin/, so
  # starting it from hyprland.conf would mean hardcoding a store path. because this
  # unit is enabled, startup.conf deliberately does not also exec-once it.
  systemd.user.services.hyprpolkitagent = {
    Unit = {
      Description = "hyprland polkit authentication agent";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
