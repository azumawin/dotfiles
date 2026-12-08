{ pkgs, ... }:
{
  imports = [
    ./plasma-manager.nix
    ../../apps/nvim.nix
    ../../apps/vim.nix
    ../../apps/kitty.nix
    ../../apps/tmux.nix
    ../../apps/claude.nix
    ../../apps/git.nix
    ../../apps/ssh.nix
    ../../apps/zsh.nix
  ];

  programs.brave.enable = true;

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
