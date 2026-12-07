{ pkgs, lib, settings, ... }:
let
  pkg = lib.attrByPath [ "simplex-chat-desktop" ] null pkgs;
  usable = pkg != null && !(pkg.meta.broken or false) && lib.meta.availableOn pkgs.stdenv.hostPlatform pkg;
  wanted = settings.main.experimentalPackages;
in {
  home.packages = lib.optional (wanted && usable) pkg;
  warnings = lib.optional (wanted && !usable) "MAIN: package simplex-chat-desktop unavailable on locked Nixpkgs; review before adding a replacement.";
}
