# the sddm greeter theme, https://github.com/Keyitdev/sddm-astronaut-theme pinned
# to its cyberpunk variant, with the background swapped for whatever `background`
# points at.
#
# upstream ships ten variants as Themes/*.conf and picks one in metadata.desktop's
# ConfigFile line. the nixpkgs package exposes that choice as embeddedTheme and
# seds the line at install time, so the variant is baked into the store path and
# there is no runtime setting to flip it.
#
# themeConfig is written to Themes/cyberpunk.conf.user, and sddm reads the base
# cyberpunk.conf first and then overwrites those keys with the non-empty ones from
# .user (ThemeConfig::setTo). so only Background changes here and the whole
# cyberpunk palette underneath it stays. every key with its allowed values is
# documented in $out/share/sddm/themes/sddm-astronaut-theme/Themes/cyberpunk.conf.
#
# used by hosts/<host>/configuration.nix. the hyprlock lock screen is deliberately
# left alone: this is QML and only sddm can run it.
{ sddm-astronaut, background }:

let
  # Background has to be relative to the theme directory, so the picture is copied
  # into the package below and keeps its own filename. that makes pointing
  # `background` at another file in resources/ the only edit needed.
  file = builtins.baseNameOf background;
in
(sddm-astronaut.override {
  embeddedTheme = "cyberpunk";
  themeConfig.Background = "Backgrounds/${file}";
}).overrideAttrs
  (old: {
    # everything the package copies out of its own src is read-only, so Backgrounds/
    # needs the same chmod the package already does for Themes/. the rm is for the
    # case where `background` has the same name as one upstream already ships.
    postInstall = (old.postInstall or "") + ''
      themeDir=$out/share/sddm/themes/sddm-astronaut-theme
      chmod u+w $themeDir/Backgrounds
      rm -f $themeDir/Backgrounds/${file}
      install -Dm444 ${background} $themeDir/Backgrounds/${file}
    '';
  })
