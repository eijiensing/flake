{ pkgs, ... }:
{
  services.swayidle = {
    enable = true;
    timeouts = [
      {
        timeout = 600; # 10 min
        command = "${pkgs.swaylock}/bin/swaylock";
      }
    ];
    events = {
      before-sleep = "${pkgs.swaylock}/bin/swaylock";
    };
  };
}
