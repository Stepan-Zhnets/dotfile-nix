{ profile, ... }: {
  imports = [ (if profile == "main" then ./main.nix else ./base.nix) ];
}
