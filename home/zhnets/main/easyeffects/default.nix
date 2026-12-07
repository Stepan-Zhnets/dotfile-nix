{ pkgs, lib, settings, ... }:
let
  pkg = lib.attrByPath [ "easyeffects" ] null pkgs;
  usable = pkg != null && !(pkg.meta.broken or false) && lib.meta.availableOn pkgs.stdenv.hostPlatform pkg;
  wanted = true;
in {
  home.packages = lib.optional (wanted && usable) pkg;
  warnings = lib.optional (wanted && !usable) "MAIN: package easyeffects unavailable on locked Nixpkgs; review before adding a replacement.";
}
