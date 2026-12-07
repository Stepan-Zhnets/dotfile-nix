{ settings, ... }: {
  home.username = settings.username;
  home.homeDirectory = "/home/${settings.username}";
  home.stateVersion = settings.homeStateVersion;
  home.sessionVariables = { EDITOR = "nvim"; VISUAL = "nvim"; BROWSER = "firefox"; };
  xdg.userDirs = { enable = true; createDirectories = true; };
}
