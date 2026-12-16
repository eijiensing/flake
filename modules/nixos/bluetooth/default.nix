{ ... }:
{
  # Safe to enable even on hosts with no Bluetooth adapter; bluez simply has
  # nothing to find. `services.blueman` pulls in the system-level pieces
  # (bluez, the D-Bus policy, PipeWire's bluetooth module); the user-session
  # tray applet (`blueman-applet`) is spawned from niri's home-manager config,
  # since gpui-shell's existing StatusNotifierItem tray already displays it.
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
}
