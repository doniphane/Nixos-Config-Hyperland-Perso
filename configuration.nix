
{ config, pkgs, ... }:

{
  #################################################
  # IMPORT
  #################################################

  imports = [
    ./hardware-configuration.nix
  ];

  #################################################
  # BOOTLOADER
  #################################################

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";

  #################################################
  # NETWORK
  #################################################

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  #################################################
  # TIME / LOCALE
  #################################################

  time.timeZone = "Indian/Reunion";
  i18n.defaultLocale = "fr_FR.UTF-8";

  #################################################
  # NIX
  #################################################

  nixpkgs.config.allowUnfree = true;

  #################################################
  # GRAPHICAL STACK (SAFE VM)
  #################################################

  # XFCE fallback (important pour VirtualBox stabilité)
  services.xserver = {
    enable = true;

    displayManager.lightdm.enable = true;
    desktopManager.xfce.enable = true;
  };

  #################################################
  # HYPRLAND (manual launch, no auto crash)
  #################################################

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  #################################################
  # AUDIO
  #################################################

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  #################################################
  # SERVICES CORE
  #################################################

  services.dbus.enable = true;
  security.polkit.enable = true;

  services.openssh.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
    ];
  };

  #################################################
  # FONTS
  #################################################

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    font-awesome
    nerd-fonts.jetbrains-mono
  ];

  #################################################
  # USER
  #################################################

  users.users.noelson = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  #################################################
  # SYSTEM PACKAGES
  #################################################

  environment.systemPackages = with pkgs; [

    # base
    git curl nano jq

    # desktop apps
    kitty firefox nautilus xfce.thunar

    # dev
    vscodium

    # OBS
    obs-studio

    # system monitor
    btop gnome-system-monitor

    # hyprland tools
    waybar wofi dunst hyprpaper hyprlock

    # audio
    pavucontrol pamixer playerctl

    # network/bluetooth
    networkmanagerapplet blueman

    # wayland tools
    wl-clipboard grim slurp

    xdg-utils xdg-desktop-portal xdg-desktop-portal-hyprland

    # utils
    brightnessctl

    # theme
    catppuccin-gtk papirus-icon-theme

    # polkit
    polkit_gnome
  ];

  #################################################
  # HYPRLAND ENABLE OBS
  #################################################

  programs.obs-studio.enable = true;

  #################################################
  # SYSTEM VERSION
  #################################################

  system.stateVersion = "25.11";
}

