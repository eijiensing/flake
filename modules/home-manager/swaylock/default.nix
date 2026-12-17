{ ... }:
{
  programs.swaylock = {
    enable = true;
    settings = {
      color = "1a1b26";
      ignore-empty-password = true;
      show-failed-attempts = true;
      indicator-idle-visible = false;
      font = "monospace";
    };
  };
}
