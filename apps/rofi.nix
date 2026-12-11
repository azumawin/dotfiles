{
  pkgs,
  ...
}:

{
  xdg.configFile."rofi".source = ../stowable-configs/rofi/.config/rofi;

  # launcher + dmenu, replaces krunner. rofi 2.x is the wayland fork.
  # the themes under stowable-configs/rofi are jakoolit's, with his wallust-generated
  # palette replaced by a hand-written one so wallust is not needed.
  home.packages = [ pkgs.rofi ];
}
