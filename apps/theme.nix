{ pkgs, ... }:

{
  # everything plasma used to own: widget theme, icons and cursor.
  #
  # dolphin is the reason this file exists. it has no theme setting of its own, it
  # just takes whatever palette the qt platform theme hands it, and with plasma gone
  # nothing was handing it one. qtbase already ships libqgtk3.so, so hyprland.conf
  # sets QT_QPA_PLATFORMTHEME=gtk3 and qt apps derive their palette from the gtk
  # theme below. no plasma-integration, no kdeglobals, one theme for both toolkits.
  gtk = {
    enable = true;

    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    # libadwaita apps ignore the theme name above and only look at this, and
    # libqgtk3 reads it too when deciding light vs dark.
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };

  # one place for the cursor: this writes gtk's cursor-theme-name, ~/.icons/default
  # for xwayland apps, and the XCURSOR_* session vars. hyprland itself is told in
  # hyprland.conf, because sddm never sources hm-session-vars.sh.
  home.pointerCursor = {
    # home-manager used to infer this from the block being defined at all, and
    # warned about relying on that. without it the whole block silently generates
    # nothing once that fallback goes.
    enable = true;
    name = "catppuccin-latte-light-cursors";
    package = pkgs.catppuccin-cursors.latteLight;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  # kde also exported its theme into dconf the last time it ran (cursor-theme
  # WhiteSur-cursors, icon-theme breeze-dark). gsettings apps and
  # xdg-desktop-portal-gtk read those, while settings.ini above is only read by gtk
  # itself, so both get declared from the same values here.
  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "adw-gtk3-dark";
    icon-theme = "Papirus-Dark";
    cursor-theme = "catppuccin-latte-light-cursors";
    cursor-size = 24;
  };
}
