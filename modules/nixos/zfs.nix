{ ... }: {
  boot = {
    supportedFilesystems = [ "zfs" ];
    zfs.forceImportRoot = false;
  };

  services.zfs.autoScrub = {
    enable = true;
    pools = [ "rpool" ];
    interval = "weekly";
  };
}
