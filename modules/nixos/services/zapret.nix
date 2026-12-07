{ lib, pkgs, settings, ... }: {
  environment.systemPackages = [ pkgs.zapret ];
  services.zapret = lib.mkIf (settings.networkMode == "zapret") {
    enable = true;
    params = [ "--filter-tcp=443" "--dpi-desync=fake,split2" "--dpi-desync-fooling=badseq" ];
    tcpPorts = [ 443 ];
  };
}
