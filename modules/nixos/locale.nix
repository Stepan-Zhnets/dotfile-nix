{ ... }: {
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = builtins.listToAttrs (map (name: { inherit name; value = "ru_RU.UTF-8"; }) [
    "LC_ADDRESS" "LC_IDENTIFICATION" "LC_MEASUREMENT" "LC_MONETARY" "LC_NAME" "LC_NUMERIC" "LC_PAPER" "LC_TELEPHONE" "LC_TIME"
  ]);
  console.keyMap = "us";
  services.xserver.xkb = { layout = "us,ru"; options = "grp:alt_shift_toggle"; };
}
