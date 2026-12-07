{ lib, pkgs, inputs, settings, ... }: {
  imports = lib.optionals (settings.happInstall && settings.networkMode == "happ") [ (inputs.happ-nixos-src + "/happ-module.nix") ];
  config = {
    environment.systemPackages = lib.optional (settings.happInstall && settings.networkMode != "happ")
      (pkgs.callPackage (inputs.happ-nixos-src + "/happ.nix") { forceXwayland = true; forceSoftwareRendering = false; });
    assertions = [{ assertion = settings.networkMode != "happ" || settings.happInstall; message = "Enable happInstall to select Happ TUN."; }];
  } // lib.optionalAttrs (settings.happInstall && settings.networkMode == "happ") {
    services.happ = { enable = true; forceXwayland = true; };
  };
}
