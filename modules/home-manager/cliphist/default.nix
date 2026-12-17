{ pkgs, ... }:
{
  # Watches the Wayland clipboard and keeps a history; gpui-shell's launcher
  # shells out to `cliphist list`/`cliphist decode` to search and restore
  # entries (see src/clipboard.rs in the gpui-shell repo). `allowImages`
  # spawns a second watcher (`wl-paste --type image --watch cliphist store`)
  # alongside the text one.
  services.cliphist = {
    enable = true;
    allowImages = true;
  };

  # Already pulled in today via modules/home-manager/screenshot, but declare
  # it explicitly here too so this module doesn't depend on an unrelated one
  # for `wl-copy` (needed to restore a selected history entry to the live
  # clipboard).
  home.packages = [ pkgs.wl-clipboard ];
}
