{ lib, profile, ... }: {
  imports = [
    ./identity.nix
    ./desktop
    ./development
    ./apps
    ./local.nix
  ] ++ lib.optionals (profile == "main") [ ./main ];
}
