# Dotfiles NixOS 26.11 — Main + Base

Один репозиторий для Machenike S16 (Intel i7-12700H, RTX 3050 Ti, 32 ГБ ОЗУ), на основе предыдущих архивов Full и Minimal. Full → Main, Minimal → Base. Это промежуточная редакция этапа 1, не готовый релиз. Сохранены общие настройки Hyprland (Lua), Plasma 6, Waybar, Rofi, Alacritty, Yazi, Fish и разбиение Home Manager по каталогам приложений. Flake-parts, Home Manager, Stylix, Disko; nixpkgs и HM — ветки 26.11. Состояние старой миграции: [docs/MIGRATION.md](docs/MIGRATION.md).

## Быстрый старт

**Перед запуском:** сделайте резервную копию данных и конфигурации, прочитайте [docs/INSTALL.md](docs/INSTALL.md), проверьте `hosts/machenike-s16/settings.nix` (PCI, тема, мониторы, hostname). Не храните пароли, ключи и токены в этом репозитории: явный `path:` flake включает локальные файлы независимо от индекса Git. Используйте отдельную чистую распаковку. Не запускайте скрипт из удалённого SSH-сеанса, предпочтительно локальная TTY.

```bash
bash scripts/doctor.sh  # диагностика без изменений (необязательно)
bash install.sh
```

Выбор в меню:
- **Установленный NixOS → Main:** `bash install.sh --existing`. Проверяет Wi-Fi и доступ к сети, запрашивает при первом переносе действующий логин и исходные `stateVersion`, переносит аппаратный файл, выполняет сборку, затем по отдельным подтверждениям `test` и `switch`. Disko не запускается. Не меняет пароли. Запускать обычным пользователем с sudo.
- **Live ISO → новая установка:** `bash install.sh --fresh`. Выбор Base (по умолчанию) или сразу Main, проверка/подключение Wi-Fi, новый логин, разметка Disko либо уже смонтированные вручную разделы. Только UEFI. Сначала пробная сборка, затем явное подтверждение стирания, установка, интерактивный `passwd`. Пароли не пишутся в файлы проекта. По завершении репозиторий помещается в `~/dotfiles`; Wi-Fi Live ISO нужно подключить заново после перезагрузки. Если установился Base, переход на Main: `cd ~/dotfiles && bash install.sh --existing`.

**Disko стирает ВСЕ данные выбранного накопителя.** Поддерживается одно устройство, GPT / ESP 1 GiB / swap 8 GiB / Btrfs с подтомами. Не предусмотрены LUKS, гибернация, dual-boot, RAID или автоматическое изменение существующей разметки. Для них — ручная настройка. Скрипт проверяет выбранный диск, mountpoints, тип устройства, конфигурацию Disko и требует ввода `ERASE /dev/disk/by-id/...`. Не повторяйте форматирование после сбоя установки.

## Профили

| Профиль | Содержимое | Назначение |
|---|---|---|
| `main` | Общая база + расширенные службы/приложения Main, Nixvim, дополнительные шрифты и KDE-приложения | Полная установка либо переход с Base/старой системы |
| `base` | Plasma + Hyprland + Waybar + Rofi, Dolphin, необходимые графические компоненты, Zapret/Zapret2, опциональный Happ, Python/uv, git, bat, lsd, fd, yazi, Alacritty, Neovim, Fish, GitHub Desktop, VSCodium, VLC, Telegram, Firefox, Chromium | Базовый повседневный профиль; доступен также при миграции и переключении с Main |

Оба используют одну конфигурацию оборудования, дисков, пользователя и `stateVersion`. Flake outputs `main` / `base`; `/etc/dotfiles-profile` обозначает активированный профиль. Base не импортирует дополнительные модули Main; общие flake inputs, включая Nixvim, всё же фиксируются в одном lock-файле.

```text
.
├── install.sh
├── flake.nix
├── flake-modules/
│   ├── nixos-configurations.nix   # main / base
│   └── devshell.nix
├── hosts/machenike-s16/
│   ├── settings.nix              # общие настройки и переключатели Main
│   ├── settings.generated.nix    # выбор установщика (без паролей)
│   ├── settings.local.nix        # ручные переопределения
│   ├── hardware-configuration.nix # генерируется/переносится установщиком
│   ├── local-system.nix          # кастомный loader, LUKS, mounts и другие отличия
│   └── disk-config.nix           # Disko, используется обеими целями при storageMode=disko
├── modules/nixos/
│   ├── desktop/                  # общие Plasma, Hyprland, SDDM
│   ├── services/                 # общие Zapret, Zapret2, Happ
│   └── main/                     # Steam, Docker, Waydroid и т. п.
├── home/zhnets/
│   ├── desktop/                  # каталоги приложений и отдельные файлы
│   ├── development/              # Neovim: main.nix / base.nix
│   ├── apps/
│   └── main/                     # расширенные приложения
└── scripts/                      # Wi-Fi, doctor, проверка, обновление, экспорт
```

`home/zhnets` — имя каталога, не обязательно имя пользователя; фактическое имя задаётся `settings.username`. `settings.local.nix` имеет приоритет над `settings.generated.nix`, который имеет приоритет над defaults из `settings.nix`. Для чистой установки `stateVersion=26.11`, для миграции исходные версии остаются неизменными. `storageMode="disko"` сохраняется при переходе Base → Main: файловые системы остаются описаны Disko, но обычный rebuild ничего не форматирует. При `storageMode="existing"` их задаёт hardware-config/local-system.

## Управление после установки

```bash
cd ~/dotfiles
bash scripts/check.sh                 # текущий профиль (main по умолчанию для миграции)
bash scripts/check.sh main            # проверка полной сборки
bash scripts/check.sh base         # проверка начальной сборки
bash scripts/update.sh                # обновляет lock, собирает; при ошибке возвращает старый lock
sudo nixos-rebuild test --flake "path:$PWD#main"
sudo nixos-rebuild switch --flake "path:$PWD#main"
sudo nixos-rebuild switch --rollback
```

Для сохранения Base при его обслуживании выбирайте `#base` вместо `#main` в двух командах rebuild. Не повышайте stateVersion автоматически. `flake.lock` генерируется при первом запуске, затем сохраните в Git. Проверяйте diff и не запускайте GC до проверки нового поколения. `HOST=main bash scripts/export-offline.sh /path/to/cache` экспортирует closure и flake inputs; для Base используйте `HOST=base`. См. [docs/OFFLINE.md](docs/OFFLINE.md).

## Сеть и оформление

Параметр `networkMode` (по умолчанию `none`) выбирает один режим `zapret`, `zapret2` или `happ`. Zapret/Zapret2 предусмотрены в обоих профилях. Happ сохранён как опциональный модуль, временно выключен до проверки упаковки и фиксации lock. Перед активацией проверьте интерфейсы и настройки. [docs/NETWORK.md](docs/NETWORK.md). `theme` — `gruvbox-dark-medium` либо `catppuccin-mocha`.

## Проверка и ограничения

Скрипты проверены Bash, `bash tests/smoke.sh` проверяет вспомогательные функции и имитацию статуса Wi-Fi без операций с дисками. Niri и Eww удалены намеренно. Nix отсутствует в среде подготовки: `nix eval`, `nix build`, запуск в VM/на ноутбуке, фактическое выполнение Disko, Wi-Fi, NixOS install и проверка драйверов не проводились; `flake.lock` отсутствует до первого запуска. Предыдущая миграция старого GitHub-репозитория частичная (см. docs/MIGRATION.md). Сам GitHub не изменён. Не считайте архив подтверждённой production-сборкой до проверки на целевой машине.

## ТЗ и проверки этапа 1

- [Согласованное ТЗ](docs/PROJECT-SPEC.md)
- [Статус реализации и процедура проверки](docs/STAGE1.md)
- [Проверка происхождения пакетов](docs/PACKAGE-SOURCES.md)

Старый маркер `/etc/dotfiles-profile` со значением `minimal` распознаётся скриптами как `base`. Старые команды `#minimal` нужно заменить на `#base`.
