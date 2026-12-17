{ ... }:
{
  # swaylock needs its own PAM service to be able to authenticate at all.
  # The `sway` NixOS module wires this automatically; this flake uses niri
  # instead, so it has to be added explicitly or swaylock silently rejects
  # every password.
  security.pam.services.swaylock = { };
}
