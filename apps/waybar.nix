{
  pkgs,
  ...
}:

{
  xdg.configFile."waybar".source = ../stowable-configs/waybar/.config/waybar;

  # waybar is started by exec-once in stowable-configs/hypr/.config/hypr/startup.conf,
  # not by programs.waybar.enable, otherwise two bars spawn.
  home.packages = [ pkgs.waybar ];
}
