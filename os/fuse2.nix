{ pkgs-stable, ... }:
{
  # Rose's llfuse calls the fuse2 `fusermount`, which needs setuid to mount.
  # Taken from stable because unstable has removed fuse2.
  environment.systemPackages = [ pkgs-stable.fuse2 ];
  security.wrappers.fusermount = {
    setuid = true;
    owner = "root";
    group = "root";
    source = "${pkgs-stable.fuse2}/bin/fusermount";
  };
}
