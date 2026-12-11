{
  pkgs,
  ...
}:

{
  xdg.configFile."swaync".source = ../stowable-configs/swaync/.config/swaync;

  # replaces plasma notifications. its style.css imports
  # ~/.config/waybar/wallust/colors-waybar.css, which apps/waybar.nix provides.
  home.packages = [ pkgs.swaynotificationcenter ];
}
