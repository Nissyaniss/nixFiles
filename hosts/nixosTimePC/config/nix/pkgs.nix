{ pkgs, sources, ... }:
let
  metrolist_source = sources.Metrolist;

  metrolist = pkgs.callPackage (metrolist_source + "/packaging/nix/package.nix") { release = builtins.fromJSON (builtins.readFile (metrolist_source + "/packaging/release.json")); };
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
    metrolist
  ];
}
