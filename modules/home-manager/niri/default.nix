{
  pkgs,
  hostname,
  lib,
  ...
}:
let
  hostConfig = ../../../hosts/${hostname}/niri-host-config.kdl;

  # The graphical polkit agent has no `bin/` entry (it's meant to be
  # D-Bus-activated), so niri needs its full store path to spawn it directly.
  polkitAgent = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";

  # niri reads a single KDL config file. The shared part lives in ./config.kdl;
  # the per-host part (outputs, etc.) is appended from
  # hosts/<hostname>/niri-host-config.kdl when that file exists.
  configText =
    builtins.readFile ./config.kdl
    + ''

      spawn-at-startup "${polkitAgent}"
    ''
    + lib.optionalString (builtins.pathExists hostConfig) ("\n" + builtins.readFile hostConfig);

  configFile = pkgs.writeText "niri-config.kdl" configText;
in
{
  home.packages = [
    pkgs.xwayland-satellite # XWayland for X11-only apps (Steam, Discord, …)
    pkgs.blueman # bluetooth tray applet (shows up in gpui-shell's tray)
    pkgs.kdePackages.polkit-kde-agent-1 # graphical "enter your password" prompts
  ];

  home.file.".config/niri/move-column-to-maybe-workspace-up.fish".source = ./move-column-to-maybe-workspace-up.fish;

  # config.kdl is seeded once rather than kept as a `home.file` symlink: niri
  # watches and live-reloads the file on disk, and gpui-shell's theme picker
  # patches the `/*gpui-shell:accent*/`-marked border color in place at
  # runtime (see src/theme/targets.rs::NiriTarget in the gpui-shell repo). A
  # symlink into the Nix store can't be patched that way, and re-managing it
  # on every `home-manager switch` would overwrite whatever theme is active.
  # Delete the file (or bump its generation some other way) to pick up a
  # change made here.
  home.activation.seedNiriConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    target="$HOME/.config/niri/config.kdl"
    if [ ! -e "$target" ]; then
      $DRY_RUN_CMD install $VERBOSE_ARG -D -m644 ${configFile} "$target"
    fi
  '';
}
