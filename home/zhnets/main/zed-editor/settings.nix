{ pkgs, lib, ... }: { programs.zed-editor = {
  enable = true;
  extensions = [ "nix" "toml" "elixir" "make" ];
  userSettings = {
    node = { path = lib.getExe pkgs.nodejs; npm_path = lib.getExe' pkgs.nodejs "npm"; };
    hour_format = "hour24"; auto_update = false; load_direnv = "shell_hook";
    lsp = { rust-analyzer.binary.path_lookup = true; nix.binary.path_lookup = true; elixir-ls = { binary.path_lookup = true; settings.dialyzerEnabled = true; }; };
    languages = builtins.listToAttrs (map (name: { inherit name; value = {
      language_servers = [ "!lexical" "elixir-ls" "!next-ls" ];
      format_on_save.external = { command = "mix"; arguments = [ "format" "--stdin-filename" "{buffer_path}" "-" ]; };
    }; }) [ "Elixir" "HEEX" ]);
  };
}; }
