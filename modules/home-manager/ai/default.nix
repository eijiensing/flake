{ pkgs, ... }: {
  home.packages = with pkgs; [
    unstable.deepseek-harness
		bubblewrap
		claude-code
  ];
}
