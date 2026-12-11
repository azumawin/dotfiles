{
  pkgs,
  ...
}:

{
  xdg.configFile."kitty".source = ../stowable-configs/kitty/.config/kitty;

  # without this home manager installs the font packages but never registers them
  # with fontconfig, so kitty silently falls back to DejaVu and nerd glyphs are tofu.
  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    kitty

    # cascadia-mono is what kitty.conf asks for by name, lilex carries the nerd font
    # glyphs nvim and zellij draw. previously both were host fonts installed by hand.
    cascadia-code
    nerd-fonts.lilex
  ];
}
