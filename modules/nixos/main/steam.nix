{ settings, ... }: {
  programs.steam = { enable = settings.main.steam; gamescopeSession.enable = settings.main.steam; protontricks.enable = settings.main.steam; };
  programs.gamemode.enable = settings.main.steam;
}
