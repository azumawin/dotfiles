{ pkgs, ... }:
{
  imports = [
    ./plasma-manager.nix
    ../../apps/nvim.nix
    ../../apps/vim.nix
    ../../apps/kitty.nix
    ../../apps/hyprland.nix
    ../../apps/waybar.nix
    ../../apps/rofi.nix
    ../../apps/swaync.nix
    ../../apps/tmux.nix
    ../../apps/claude.nix
    ../../apps/git.nix
    ../../apps/ssh.nix
    ../../apps/zsh.nix
  ];

  programs.brave.enable = true;

  # hyprland bits that differ per host. monitors.conf is sourced first by
  # stowable-configs/hypr/.config/hypr/hyprland.conf.
  # note nwg-displays cannot write to it, it is a read-only store symlink, so copy
  # whatever it produces back into this file by hand.
  xdg.configFile."hypr/monitors.conf".source = ./hypr-monitors.conf;
  xdg.configFile."hypr/hyprpaper.conf".source = ./hypr-wallpaper.conf;

  # every image in resources/ is linked here, and hosts/<host>/hypr-wallpaper.conf
  # picks one by filename. this way changing wallpaper is one line in one file and
  # the file extension never has to match a name somewhere else.
  xdg.dataFile."dotfiles-wallpapers".source = ../../resources;
  xdg.dataFile."lockscreen.png".source = ../../resources/nixos.png;

  # most stuff repeats here, and i am not using a shared.nix on purpose, i like to manage each host separately.
  home.packages = with pkgs; [
    # necessary cli utils
    curl
    gnutar
    unzip
    ripgrep
    fd
    file
    fzf
    gcc
    gnumake
    btop
    fastfetch
    tree
    difftastic
    lsof

    # kde theme related
    (pkgs.callPackage ../../pkgs/nothing-theme.nix { })
    (pkgs.callPackage ../../pkgs/blackglass-theme.nix { })
    whitesur-cursors

    # misc
    yt-dlp
    mpv
    discord
    zathura
    obsidian
    (pkgs.callPackage ../../pkgs/hashcards.nix { })
    rpi-imager
    ghidra
  ];

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

}
