{
  pkgs,
  lib,
  config,
  specialArgs,
  ...
}:

{
  home.packages = [ pkgs.music-cli ];

  xdg.configFile = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    "music/config.toml".source =
      config.lib.file.mkOutOfStoreSymlink "${specialArgs.sys.nixDir}/home/music/config.toml";
  };
  home.file = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    "Library/Application Support/music/config.toml".source =
      config.lib.file.mkOutOfStoreSymlink "${specialArgs.sys.nixDir}/home/music/config.toml";
  };

  # Ensure the Home Manager systemd services are enabled
  systemd.user.services.music = {
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.music-cli}/bin/music fs mount --foreground";
      Restart = "always";
    };
    Unit = {
      After = "graphical-session-pre.target";
      PartOf = "graphical-session.target";
    };
  };
  launchd.agents.music = {
    enable = true;
    config = {
      Label = "net.sunsetglow.music";
      Program = "${pkgs.music-cli}/bin/music";
      ProgramArguments = [
        "${pkgs.music-cli}/bin/music"
        "fs"
        "mount"
        "--foreground"
      ];
      KeepAlive = true;
      RunAtLoad = true;
      StandardOutPath = "/tmp/net.sunsetglow.music.out.log";
      StandardErrorPath = "/tmp/net.sunsetglow.music.err.log";
    };
  };
}
