{ pkgs, lib, settings, ... }:
let
  pkg = lib.attrByPath [ "rofi-network-manager" ] null pkgs;
  usable = pkg != null && !(pkg.meta.broken or false) && lib.meta.availableOn pkgs.stdenv.hostPlatform pkg;
  wanted = settings.main.experimentalPackages;
in {
  home.packages = lib.optional (wanted && usable) pkg;
  warnings = lib.optional (wanted && !usable) "MAIN: package rofi-network-manager unavailable on locked Nixpkgs; review before adding a replacement.";
}
