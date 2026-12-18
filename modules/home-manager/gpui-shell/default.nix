{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.gpuiShell;

  themeSubmodule = lib.types.submodule {
    options = {
      name = lib.mkOption {
        type = lib.types.str;
        description = "Display name shown in the theme picker.";
      };
      background = lib.mkOption {
        type = lib.types.str;
        description = "Island background, e.g. \"#1a1b26\".";
      };
      foreground = lib.mkOption {
        type = lib.types.str;
        description = "Island text color.";
      };
      accent = lib.mkOption {
        type = lib.types.str;
        description = "Highlight color used outside the island, e.g. niri's focus ring.";
      };
      colors = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        description = "The 16 ANSI terminal colors, in order: black, red, green, yellow, blue, magenta, cyan, white, then the bright variants of each.";
      };
      wallpaper = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        description = "Image set as the desktop background (and shown as the picker's preview) when this theme is applied. A leading ~/ is expanded.";
      };
    };
  };

  settingsFile = pkgs.writeText "gpui-shell-settings.json" (
    builtins.toJSON {
      theme = cfg.theme;
      clock_seconds = cfg.clockSeconds;
      themes = cfg.themes;
    }
  );
in
{
  options.programs.gpuiShell = {
    # Defaults to on, unlike the usual `mkEnableOption` (which defaults off):
    # gpui-shell is this flake's own desktop shell and every host that uses
    # niri (the default) is expected to run it, matching how it was installed
    # unconditionally from the niri module before this one existed.
    enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Whether to install gpui-shell and seed its settings file.";
    };

    theme = lib.mkOption {
      type = lib.types.str;
      default = "Tokyo Night";
      description = "Active theme (name or slug) on first install. Ignored once ~/.config/gpui-shell/settings.json exists — see the module's description.";
    };

    clockSeconds = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Whether the compact clock shows seconds, on first install.";
    };

    themes = lib.mkOption {
      type = lib.types.listOf themeSubmodule;
      default = [ ];
      description = ''
        Extra themes merged into the shell's built-in catalog (Gruvbox Dark,
        Tokyo Night, Rose Pine, Catppuccin Latte, Nord, Ayu Dark, Everforest
        Dark, Solarized Dark). A theme reusing a built-in's name replaces it
        in place rather than duplicating it.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs.gpui-shell ];

    # gpui-shell treats Nix as the source of *initial* settings, not a file it
    # owns forever: the settings panel and theme picker write
    # ~/.config/gpui-shell/settings.json directly, and a later `home-manager
    # switch` must not clobber those live edits. So this seeds the file once,
    # on first activation, the same way the niri module seeds config.kdl
    # (see modules/home-manager/niri) — never via `home.file`, which would
    # keep it a read-only Nix store symlink.
    home.activation.seedGpuiShellSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      target="$HOME/.config/gpui-shell/settings.json"
      if [ ! -e "$target" ]; then
        $DRY_RUN_CMD install $VERBOSE_ARG -D -m644 ${settingsFile} "$target"
      fi
    '';
  };
}
