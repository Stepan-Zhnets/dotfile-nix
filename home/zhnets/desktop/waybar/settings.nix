{ ... }: {
  programs.waybar.settings.mainBar = {
    layer = "top"; position = "top"; margin = "5 13 5 18";
    modules-left = [ "hyprland/workspaces" "hyprland/language" "keyboard-state" "hyprland/submap" ];
    modules-center = [ "clock" ];
    modules-right = [ "pulseaudio" "cpu" "backlight" "battery" "tray" ];
    "hyprland/workspaces".disable-scroll = true;
    "hyprland/language" = { format-en="US"; format-ru="RU"; min-length=5; tooltip=false; };
    "keyboard-state" = { numlock=true; capslock=true; format="{icon} "; format-icons={locked=" "; unlocked="";}; };
    clock = { format="{:%a; %d %b, %I:%M %p}"; tooltip-format="<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>"; };
    pulseaudio = { reverse-scrolling=1; format="{volume}% {icon} {format_source}";
      format-bluetooth="{volume}% {icon} {format_source}"; format-bluetooth-muted=" {icon} {format_source}";
      format-muted=" {format_source}"; format-source="{volume}% "; format-source-muted="";
      format-icons={headphone=""; hands-free=""; headset=""; phone=""; portable=""; car=""; default=["" "" ""];};
      on-click="pavucontrol"; min-length=13; };
    cpu = { interval=2; format="{usage}% "; min-length=6; };
    backlight = { device="intel_backlight"; format="{percent}% {icon}"; format-icons=[""]; min-length=7; };
    battery = { states={warning=30;critical=15;}; format="{capacity}% {icon}"; format-charging="{capacity}% ";
      format-plugged="{capacity}% "; format-alt="{time} {icon}"; format-icons=["" "" "" "" "" "" "" "" "" ""]; };
    tray = { icon-size=16; spacing=0; };
  };
}
