# Происхождение пакетов — предварительный аудит

- Nixpkgs: `github:NixOS/nixpkgs/nixos-26.11`; Home Manager: `release-26.11`; Stylix: `release-26.11`; Nixvim: `nixos-26.11`. В исходном flake нет резервного unstable-канала.
- Flake-parts и Disko — внешние inputs, фиксируются lock. Отсутствие lock означает, что исходники ещё не зафиксированы.
- Zapret / Zapret2 берутся из стабильного Nixpkgs. Стратегии требуют отдельного теста на подключении пользователя.
- Happ: [community-упаковка](https://github.com/MrShitFox/happ-nixos/blob/main/happ.nix) на момент просмотра объявляла версию 4.2.1, фиксированный SHA-256 и ссылку на [релиз upstream](https://github.com/Happ-proxy/happ-desktop/releases/tag/4.2.1). Хеш не проверен скачиванием, сам модуль и бинарник не собраны. Это кандидат на исключение, а не утверждённая упаковка. `happInstall=false` до проверки. Ревизия community input должна быть сохранена в lock; обновление требует повторного аудита.
- Экспериментальные пакеты Main по умолчанию отключены. Наличие остальных пакетов в lock, их метаданные и транзитивные источники нужно проверить реальной оценкой и сборкой.
- Никаких автоматических замен отсутствующих пакетов на nightly/unstable нет. Предупреждения об отсутствующих опциональных пакетах нельзя считать успешным переносом.

Для ручной проверки на Nix: `nix flake metadata --json path:.`, `nix eval --json 'path:.#nixosConfigurations.vm-main-gruvbox.config.home-manager.users.testuser.home.packages' --apply 'map (p: { name = p.name; })'`. Затем сверить версии с upstream, включая pre-release status и источники загрузки. CI пока не является полным аудитом supply chain.
