{ ... }:

{
  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      # dolphin is the only real file manager installed, but kitty-open.desktop
      # (shipped by the kitty package, NoDisplay so it never shows in rofi) also
      # claims inode/directory and sorts ahead of dolphin in mimeinfo.cache, so
      # without this line xdg-open on a folder opens a terminal cwd'd into it.
      "inode/directory" = "org.kde.dolphin.desktop";

      "x-scheme-handler/http" = "brave-browser.desktop";
      "x-scheme-handler/https" = "brave-browser.desktop";
      "text/html" = "brave-browser.desktop";
      "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
      "x-scheme-handler/rpi-imager" = "com.raspberrypi.rpi-imager-uri-handler.desktop";
    };
  };
}
