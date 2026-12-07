{ lib, pkgs, profile, ... }: {
  fonts.packages = (with pkgs; [ noto-fonts noto-fonts-cjk-sans noto-fonts-emoji nerd-fonts.jetbrains-mono ])
    ++ lib.optional (profile == "main") pkgs.nerd-fonts.fira-code;
}
