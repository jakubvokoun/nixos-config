# RTL-SDR USB dongles and SatDump (weather-satellite reception).
#
# Opt-in per host by adding this mixin to its `imports`. `hardware.rtl-sdr`
# installs the rtl-sdr udev rules (device owned by group `plugdev`) and
# blacklists the DVB-T kernel driver (`dvb_usb_rtl28xxu`, `rtl2832`, `e4000`).
# Without the blacklist the kernel claims the dongle as a TV tuner and
# librtlsdr fails with `usb_claim_interface error -6`.
#
# A dongle already bound to the DVB driver before the switch stays bound until
# it is replugged (or `echo <bus-port>:1.0 | sudo tee
# /sys/bus/usb/drivers/dvb_usb_rtl28xxu/unbind`). Group membership takes
# effect at the next login.
{ pkgs, ... }:
{
  hardware.rtl-sdr.enable = true;

  users.users.jakub.extraGroups = [ "plugdev" ];

  environment.systemPackages = [ pkgs.satdump ];
}
