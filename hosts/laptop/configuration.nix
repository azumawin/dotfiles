# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

let
  # the sddm greeter theme, see pkgs/sddm-astronaut-cyberpunk.nix
  sddm-astronaut-cyberpunk = pkgs.callPackage ../../pkgs/sddm-astronaut-cyberpunk.nix {
    # the login screen shows the same picture as the hyprlock lock screen, which
    # home.nix links as ~/.local/share/lockscreen.png
    background = ../../resources/nixos.png;
  };
in
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Vilnius";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver = {
    enable = true;
    xkb = {
      layout = "us,lt";
      options = "grp:win_space_toggle"; # Toggles layout using Meta + Space
    };
  };

  # SDDM with the sddm-astronaut cyberpunk theme, replacing the breeze-nixos theme
  # that died with plasma (its QML imports org.kde.breeze.components and
  # org.kde.plasma.components only resolved because plasma6 installed
  # plasma-workspace and libplasma system-wide). astronaut is plain qt6 and pulls in
  # no plasma.
  #
  # this takes three options, not one:
  #   theme             only names a directory, and sddm looks for it in ThemeDir,
  #                     which the nixos module hardcodes to
  #                     /run/current-system/sw/share/sddm/themes. that is what the
  #                     systemPackages line below is for, the theme is useless
  #                     without it.
  #   extraPackages     becomes the greeter's QML2_IMPORT_PATH. the theme imports
  #                     QtMultimedia and QtQuick.VirtualKeyboard, and listing the
  #                     theme itself is enough because the package propagates them.
  #   fonts.packages    the theme's font (KogniGear) ships inside the package, and
  #                     fontconfig only sees fonts.packages, not systemPackages.
  #
  # the greeter stays on X11 on purpose: sddm.wayland.enable defaults its compositor
  # to kwin, which would drag plasma back in.
  services.displayManager.sddm = {
    enable = true;
    theme = "sddm-astronaut-theme";
    extraPackages = [ sddm-astronaut-cyberpunk ];
  };
  environment.systemPackages = [ sddm-astronaut-cyberpunk ];
  fonts.packages = [ sddm-astronaut-cyberpunk ];

  # plasma6 used to set this to "plasma"; without it sddm just pre-selects nothing.
  services.displayManager.defaultSession = "hyprland-uwsm";

  # Hyprland is the only session now; plasma6, its excludePackages and
  # ./plasma-manager.nix are all gone.
  programs.hyprland = {
    enable = true;
    # the hyprland package ships both hyprland.desktop and hyprland-uwsm.desktop in
    # share/wayland-sessions, so sddm lists the uwsm session either way. leaving this
    # false meant that entry execed a uwsm that was never installed and bounced
    # straight back to the login screen, so enable it and let both entries work.
    withUWSM = true;
    xwayland.enable = true;
  };

  # hyprlock needs its own pam entry, without this it cannot authenticate and the
  # lock screen becomes a lockout
  programs.hyprlock.enable = true;

  # plasma brought its own portals. the hyprland portal handles screencopy and the
  # gtk one handles file pickers, both are needed.
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    configPackages = [ pkgs.xdg-desktop-portal-gtk ];
  };

  services.udisks2.enable = true;

  environment.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };

  # Enable bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        # Shows battery charge of connected devices on supported
        # Bluetooth adapters. Defaults to 'false'.
        Experimental = true;
        # When enabled other devices can connect faster to us, however
        # the tradeoff is increased power consumption. Defaults to
        # 'false'.
        FastConnectable = false;
      };
      Policy = {
        # Enable all controllers when they are found. This includes
        # adapters present on start as well as adapters that are plugged
        # in later on. Defaults to 'true'.
        AutoEnable = true;
      };
    };
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."azuma" = {
    isNormalUser = true;
    description = "azuma";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
    # packages = with pkgs; [
    #   kdePackages.kate
    #   #  thunderbird
    # ];
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  # environment.systemPackages = with pkgs; [
  #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #   wget
  # ];

  programs.zsh.enable = true;
  users.users."azuma".shell = pkgs.zsh;
  programs.nix-ld.enable = true;
  programs.obs-studio.enable = true;
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # enable docker daemon
  virtualisation.docker.enable = true;

  # enable rootless mode so it doesn't run as root
  virtualisation.docker.rootless = {
    enable = true;
    setSocketVariable = true;
  };

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}
