{ lib, pkgs, settings, ... }: {
  config = lib.mkMerge [
    { environment.systemPackages = [ pkgs.zapret2 ]; }
    (lib.mkIf (settings.networkMode == "zapret2") {
      assertions = [{ assertion = settings.outboundInterfaces != []; message = "Set physical outboundInterfaces before enabling zapret2."; }];
      networking.nftables.enable = true;
      services.zapret2 = {
        enable = true;
        package = pkgs.zapret2;
        firewall = { interfaces = settings.outboundInterfaces; tcpPorts = [ 443 ]; udpPorts = []; };
        profiles.tls = {
          hosts.include = [ "discord.com" "discordapp.com" "youtube.com" "googlevideo.com" "ytimg.com" ];
          hosts.autodetect.enable = true;
          parameters = [ "--filter-tcp=443" "--payload=tls_client_hello" "--lua-desync=multisplit:pos=1,midsld" ];
        };
      };
    })
  ];
}
