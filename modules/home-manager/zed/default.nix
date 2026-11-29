{ pkgs, ... }:
{
  programs.zed-editor = {
		package = pkgs.unstable.zed-editor;
		enable = true;
  };
}
