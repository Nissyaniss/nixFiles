{ sources, pkgs, ... }:
let
  luciole = import sources.luciole { inherit pkgs; };
in
{
  imports = [
    luciole.homeModule
  ];

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        show_hidden = true;
        sort_descending = true;
        directories_first = false; # test
      };
    };
  };
}
