{ lib, settings, ... }: {
  assertions = [{ assertion = !settings.main.winapps; message = "WinApps requires the reviewed upstream flake, VM and credentials; see docs/MIGRATION.md before enabling."; }];
}
