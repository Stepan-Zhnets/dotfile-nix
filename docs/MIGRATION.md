# Миграция Stepan-Zhnets/dotfile-nix → 26.11

Источник: https://github.com/Stepan-Zhnets/dotfile-nix (ветка main, доступные файлы проверены 06.12.2026). Полный Git clone / дерево GitHub API были недоступны в среде подготовки; список ниже относится к прочитанным исходникам, а не к гарантированно всему репозиторию. Старый репозиторий не изменён.

| Исходная часть | Новая часть | Статус |
|---|---|---|
| `flake.nix`, системные bundle | `flake.nix`, `flake-modules/`, `modules/nixos/` | релизные ветки 26.11, HM внутри NixOS |
| `home-manager/{gruvbox,catppuccin}` | `home/zhnets/desktop`, `development`, `main` | один набор модулей, переключатель палитры; точное оформление Catppuccin не полностью проверено |
| Hyprland settings | `desktop/hyprland/{monitors,input,style,animations,keybindings,mouse,autostart,misc,windowrules,gestures}.nix` | старые активные настройки преобразованы в Lua; runtime не проверен |
| Waybar, Rofi | `desktop/waybar`, `desktop/rofi` | параметры и CSS/Rasi адаптированы; отдельные визуальные детали заменены |
| Alacritty, Yazi | `development/alacritty`, `development/yazi` | отступы, прозрачность, сортировка, панель, привязки и открытие файлов; старый custom linemode сохранён в init.lua как справочный код, по умолчанию size |
| Git, Fastfetch, LibreWolf, Cava | отдельные каталоги | старые активные настройки; Cava палитра адаптирована |
| Zed | `main/zed-editor` | пользовательские параметры, Vim, VSCode, терминал; старый assistant API и nixGL не перенесены |
| Nixvim | `development/neovim` | релизная ветка, Gruvbox/Catppuccin; без дублирующего plain Neovim |
| Steam, Docker, Waydroid | `modules/nixos/main` | отдельные переключатели; Docker не даёт пользователю root-equivalent docker group автоматически |
| Eww и Niri | — | удалены по ТЗ этапа 1 |
| WinApps | `modules/nixos/main/winapps.nix` | не готов: нужна проверка upstream и конфигурация Windows VM, не автоматизируется |
| Noctalia, редкие пакеты | `main/*` | экспериментальная группа отключена, включается отдельно |
| Zapret2, Happ | `modules/nixos/services` | современные модули, другая сторонняя упаковка Happ, параметры сети требуют проверки |

## Сохранение оставшихся исходников
`bash scripts/import-legacy.sh /absolute/path/to/old-clone` — полная копия отслеживаемых файлов HEAD; без аргумента — clone из GitHub. Скрипт не копирует незакоммиченные файлы. Сравните `legacy/source/home-manager/` и `home/zhnets/`, `legacy/source/nixos/` и `modules/nixos/`. Не импортируйте все старые модули автоматически: upstream Hyprland, Home Manager standalone, старые Nixvim/NVF, старые package names, привязки nixGL и пути могли измениться. Сохраните собственные обои и темы (текущие обои — пример из предыдущей сборки). При необходимости сохраните старые `~/.config` локально вне Git.

Дополнительные приложения из старых активных списков распределены по каталогам `home/zhnets/main`. Если пакет отсутствует или отмечен broken/неподдерживаемым, модуль сообщает предупреждение, а не подставляет случайную программу. Экспериментальная группа: Myxer, Pulsemeeter, lazycli, lazysql, Neofetch, cpufetch, nerdfetch, ipfetch, Noctalia, Claude Code, mpvpaper, rofi-network-manager, AyuGram, Session, YouTube Music, SimpleX. NVF был закомментирован в старом flake; не включён параллельно Nixvim. Сборка не подтверждена Nix eval; наличие attr не гарантирует успешный build.

## Ссылки для проверки
- https://raw.githubusercontent.com/Stepan-Zhnets/dotfile-nix/main/flake.nix
- https://raw.githubusercontent.com/Stepan-Zhnets/dotfile-nix/main/home-manager/gruvbox/zeditor.nix
- https://github.com/nix-community/nixvim/tree/nixos-26.11
- https://github.com/hyprwm/Hyprland/blob/v0.57.2/example/hyprland.lua
- https://github.com/nix-community/home-manager/tree/release-26.11
- https://github.com/MrShitFox/happ-nixos

Waybar keyboard-state может потребовать отдельного разрешения на чтение устройств ввода; группа `input` из старой системы не добавлена автоматически, поскольку она позволяет читать ввод других приложений.
