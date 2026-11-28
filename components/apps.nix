{
  pkgs,
  pkgs-unstable,
  lib,
  config,
  ...
}:
let
  isLinux = !pkgs.stdenv.hostPlatform.isDarwin;
in
{
  programs.chromium.enable = isLinux;
  programs.mpv.enable = isLinux;
  programs.zathura.enable = isLinux;

  programs.firefox = {
    enable = isLinux;
    package = pkgs-unstable.firefox;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
  };

  home.packages =
    with pkgs;
    [
      pkgs-unstable.discord
      # pkgs-unstable.obsidian
      pkgs-unstable.signal-desktop
    ]
    ++ lib.optionals isLinux [
      blanket
      cartridges
      pkgs-unstable.ddcutil
      gnome-calendar
      gnome-characters
      gnome-contacts
      gnome-decoder
      gnome-tweaks
      handbrake
      hydrapaper
      imagemagick
      inkscape
      killall
      libreoffice
      makemkv
      pdfarranger
      piper
      prismlauncher
      protonmail-desktop
      qdiskinfo
      spotify
      telegram-desktop
      threema-desktop
      thunderbird
      wireshark
      wl-clipboard
      xsel
      pkgs-unstable.rpi-imager
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
      pkgs-unstable.colima
      docker
      # google-chrome
      iina
      iterm2
      numi
      rectangle
      swiftlint
      # pkgs-unstable.element-desktop
    ];
}
