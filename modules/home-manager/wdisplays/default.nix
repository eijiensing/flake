{ pkgs, ... }:
{
  # Ad hoc display-arrangement GUI, for plugging in an unexpected external
  # monitor — fixed per-host layouts still live in hosts/<host>/niri-host-config.kdl.
  home.packages = [ pkgs.wdisplays ];
}
