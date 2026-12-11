{ pkgs, ... }: {
  home.packages = [
    pkgs.feh
  ];

  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "image/jpeg" = [ "feh.desktop" ];
      "image/png" = [ "feh.desktop" ];
      "image/gif" = [ "feh.desktop" ];
      "image/webp" = [ "feh.desktop" ];
      "image/bmp" = [ "feh.desktop" ];
      "image/tiff" = [ "feh.desktop" ];
      "image/svg+xml" = [ "feh.desktop" ];
      "image/avif" = [ "feh.desktop" ];
    };
  };
}
