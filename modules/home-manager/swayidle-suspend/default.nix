{ pkgs, ... }:
{
  services.swayidle.timeouts = [
    {
      timeout = 1200; # 20 min
      command = "${pkgs.systemd}/bin/systemctl suspend";
    }
  ];
}
