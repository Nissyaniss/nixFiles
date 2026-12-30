{
  pkgs,
  sources,
  ...
}: let
  djlintPkgs = import (fetchTarball "https://github.com/r-ryantm/nixpkgs/archive/181d3c7cdf3cc2eacf86ac1b36a977015b91583e.tar.gz") {};
  nib = pkgs.callPackage (sources.nib + "/nix/package.nix") {};
in {
  local.sublime-text = {
    enable = true;
    font = "FiraCode Nerd Font Mono";
    icon-theme = "A File Icon.sublime-file-icons";
    package = pkgs.sublime4;
    plugins = {
      "Language - French - Français" = {};
      "A File Icon" = {};
      BracketHighlighter = {
        settings = {
          ignore_threshold = false;
        };
      };
      Direnv = {};
      "Color Scheme - Dracula Neue" = {};
      "Dracula Color Scheme" = {};
      LSP = {
        settings = {
          lsp_code_actions_on_save = {
            "source.addMissingImports" = true;
            "source.fixAll" = true;
            "source.organizeImports" = true;
          };
          lsp_format_on_save = true;
          show_inlay_hints = true;
          clients = {
            qmlls = {
              enabled = true;
              command = ["${pkgs.kdePackages.qtdeclarative}/bin/qmlls"];
              selector = "source.qml";
            };
            # phpantom = {
            #   enabled = true;
            #   command = [ "${pkgs.phpantom-lsp}/bin/phpantom_lsp" ];
            #   selector = "source.php";
            #   settings.phpantom.formatting.command = [ "${pkgs.mago}/bin/mago" "format" ];
            # };
            # slint = {
            #   enabled = true;
            #   command = [ "${pkgs.slint-lsp}/bin/slint-lsp" ];
            #   selector = "source.slint";
            # };
            nib = {
              enabled = true;
              command = ["${nib}/bin/nib" "lsp"];
              selector = "source.nix";
              settings.nib = {
                configuration = {
                  eval."import-from-derivation" = true;
                  format.command = ["${pkgs.alejandra}/bin/alejandra"];
                };
              };
            };
          };
        };
      };
      SFTP = {};
      LSP-bash = {};
      LSP-clangd = {};
      LSP-css = {};
      LSP-html = {
        settings = {
          command = [
            "${djlintPkgs.djlint}/bin/djlint"
            "--lsp"
          ];
        };
      };
      LSP-Tinymist = {
        settings = {
          command = ["${pkgs.tinymist}/bin/tinymist"];
        };
      };
      "Pretty JSON" = {
        settings = {
          pretty_on_save = true;
        };
      };
      LSP-typescript = {};
      LSP-yaml = {};
      "Package Control" = {};
      TOML = {};
      Nix = {};
      LSP-lua = {};
      LSP-pylsp = {};
      LSP-ruff = {
        settings = {
          server_path = "${pkgs.ruff}/bin/ruff";
        };
      };
      Typst = {};
      LSP-rust-analyzer = {
        settings = {
          command = ["rust-analyzer"];
          settings = {
            rust-analyzer = {
              checkOnSave = true;
              check = {
                command = "clippy";
                extraArgs = [
                  "--"
                  "-W"
                  "clippy::pedantic"
                  "-W"
                  "clippy::cargo"
                  "-W"
                  "clippy::nursery"
                  "-W"
                  "clippy::alloc_instead_of_core"
                  "-W"
                  "missing_debug_implementations"
                  "-W"
                  "clippy::expect_used"
                  "-A"
                  "clippy::cast_lossless"
                ];
              };
            };
          };
        };
      };
      QML = {};
    };
    keymap = [
      {
        keys = ["f2"];
        command = "lsp_symbol_rename";
        context = [
          {
            key = "lsp.session_with_capability";
            operand = "renameProvider";
          }
        ];
      }
      {
        keys = ["ctrl+."];
        command = "lsp_code_actions";
        context = [
          {
            key = "lsp.session_with_capability";
            operand = "codeActionProvider";
          }
        ];
      }
    ];
    snippets = {
      submodule = {
        content = ''
          lib.types.submodule {
            options = {
              $1
            };
          };
        '';
        tabTrigger = "submodule";
        scope = "source.nix";
      };

      mkOption = {
        content = ''
          lib.mkOption {
            type = $1;
            default = $2;
          };
        '';
        tabTrigger = "mkOption";
        scope = "source.nix";
      };

      int = {
        content = ''
          lib.types.int
        '';
        tabTrigger = "int";
        scope = "source.nix";
      };

      str = {
        content = ''
          lib.types.str
        '';
        tabTrigger = "str";
        scope = "source.nix";
      };

      listOf = {
        content = ''
          lib.types.listOf
        '';
        tabTrigger = "listOf";
        scope = "source.nix";
      };

      bool = {
        content = ''
          lib.types.bool
        '';
        tabTrigger = "bool";
        scope = "source.nix";
      };

      float = {
        content = ''
          lib.types.float
        '';
        tabTrigger = "float";
        scope = "source.nix";
      };

      shell = {
        content = ''
          let
            pkgs = import <nixpkgs> {
              config = {
                allowUnfree = true;
              };
              overlays = [ ];
            };
          in


          pkgs.mkShell {
            packages = with pkgs; [
              nib
              alejendra
              $1
            ];
          }
        '';
        tabTrigger = "shell";
        scope = "source.nix";
      };
    };

    customSyntax = {
      Slint = {
        sourceSyntax = "https://raw.githubusercontent.com/slint-ui/slint/master/editors/sublime/Slint.sublime-syntax";
        hashSyntax = "sha256-PpyhBpNYwdv1pop8SGo1w7RvMyHvUmzHTxL5TawTPbQ=";
        sourcePref = "https://raw.githubusercontent.com/slint-ui/slint/master/editors/sublime/Slint.tmPreferences";
        hashPref = "sha256-1KaNobUGJJ/TDFfnEGbeGV1KObun6evlgwrzthDW9x0=";
      };
    };
    settings = {
      font_face = "FiraCode Nerd Font Mono";
      ignored_packages = [
        "Vintage"
      ];
      index_files = false;
      font_size = 17;
      added_words = [
        "fzf"
        "toml"
      ];
      theme = "Default Dark.sublime-theme";
      color_scheme = "Dracula Neue Classic.sublime-color-scheme";
      spell_check = true;
      dictionary = [
        "Packages/Language - English/en_US.dic"
        "Packages/Language - French - Français/fr_FR.dic"
      ];
    };
  };
}
