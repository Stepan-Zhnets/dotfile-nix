{ pkgs, lib, settings, ... }:
let
  pkg = lib.attrByPath [ "xwayland-satellite" ] null pkgs;
  usable = pkg != null && !(pkg.meta.broken or false) && lib.meta.availableOn pkgs.stdenv.hostPlatform pkg;
  wanted = true;
in {
  home.packages = lib.optional (wanted && usable) pkg;
  warnings = lib.optional (wanted && !usable) "MAIN: package xwayland-satellite unavailable on locked Nixpkgs; review before adding a replacement.";
}
