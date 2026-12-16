{ ... }:
{
  # The system service; the graphical authentication agent that actually
  # shows the "enter your password" dialog is a user-session program, spawned
  # from niri's home-manager config (see modules/home-manager/niri/config.kdl).
  security.polkit.enable = true;
}
