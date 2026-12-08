{ pkgs, ... }:
let
  # electron fuckass moment
  r2modman_override = pkgs.r2modman.override { electron = pkgs.electron_43; };
in
{
  environment.systemPackages = with pkgs; [
    prismlauncher
    heroic
    gamescope
    mangohud
    protonplus
    transmission_4-gtk
    llvmPackages_21.llvm
    llvmPackages_21.clang
    llvmPackages_21.libclang
    android-tools
    gamemode
    obsidian
    protontricks
    hydralauncher
    winetricks
    dolphin-emu
    yt-dlp
    ffmpeg
    r2modman_override

    typst

  ];
}
