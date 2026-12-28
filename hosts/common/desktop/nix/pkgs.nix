{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    bruno
    feishin
    wezterm
    networkmanagerapplet
    playerctl
    alsa-utils
    sublime-merge
    sddm-astronaut
    libnotify
    vlc
    eog
    zathura
    qt6.qt5compat
    kdePackages.qtdeclarative
    grim
    piper
    # swaylock # for debugging the lock
    pwvucontrol
    mission-center
    wl-clipboard
    telegram-desktop
    bitwarden-desktop
    gcr_4
    element-desktop
    tutanota-desktop
    slurp
  ];
}
