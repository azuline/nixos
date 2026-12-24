{ pkgs, ... }:
let
  # inputplug passes: event type, device id, device type, device name.
  onInput = pkgs.writeShellScript "keyrate-on-input" ''
    if [ "$1" = XIDeviceEnabled ] && [ "$3" = XISlaveKeyboard ]; then
      ${pkgs.xset}/bin/xset r rate 250 25
    fi
  '';
in
{
  # A re-added keyboard (nixos-rebuild, replugging) can lose the repeat rate,
  # so set it again each time one appears.
  systemd.user.services.keyrate = {
    Unit = {
      Description = "Keep the X key repeat rate";
      After = [ "graphical-session-pre.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      # -0 also runs the script for keyboards already present.
      ExecStart = "${pkgs.inputplug}/bin/inputplug -d -0 -c ${onInput}";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
