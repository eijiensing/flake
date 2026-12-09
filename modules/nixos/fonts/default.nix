{ pkgs, ... }: {
  fonts = {
    packages = with pkgs; [
      nerd-fonts.caskaydia-mono
			noto-fonts-cjk-sans
      google-fonts
    ];
    fontconfig = {
      hinting.autohint = true;
    };
  };
}
