{ pkgs, lib, settings, ... }:
let
  pkg = lib.attrByPath [ "kdePackages" "kdenlive" ] null pkgs;
  usable = pkg != null && !(pkg.meta.broken or false) && lib.meta.availableOn pkgs.stdenv.hostPlatform pkg;
  wanted = true;
in {
  home.packages = lib.optional (wanted && usable) pkg;
  warnings = lib.optional (wanted && !usable) "MAIN: package kdePackages.kdenlive unavailable on locked Nixpkgs; review before adding a replacement.";
}
