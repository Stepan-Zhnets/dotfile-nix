#!/usr/bin/env bash
# Source after common.sh. Never receive or store a Wi-Fi password ourselves.
wifi_connected() {
  if command -v nmcli >/dev/null && nmcli -t -f RUNNING general status 2>/dev/null | grep -x running >/dev/null; then
    nmcli -t -f TYPE,STATE device status | grep '^wifi:connected$' >/dev/null
  elif command -v iw >/dev/null; then
    local dev
    for dev in /sys/class/net/*; do
      [[ -d "$dev/wireless" || -e "$dev/phy80211" ]] || continue
      if iw dev "${dev##*/}" link 2>/dev/null | grep '^Connected to ' >/dev/null; then return 0; fi
    done
    return 1
  else
    return 1
  fi
}
network_check() {
  local mode="$1" ssid iface
  printf '\n=== Сеть ===\n'
  if wifi_connected; then
    printf 'Wi-Fi подключён.\n'
  else
    printf 'Активное подключение Wi-Fi не обнаружено.\n'
    if [[ "$mode" == fresh ]] || yesno 'Подключить Wi-Fi сейчас?'; then
      if command -v nmcli >/dev/null && nmcli -t -f RUNNING general status 2>/dev/null | grep -x running >/dev/null; then
        root nmcli radio wifi on
        nmcli device wifi list || true
        ssid=$(ask 'SSID (Enter — пропустить, если есть Ethernet): ')
        if [[ -n "$ssid" ]]; then root nmcli --ask device wifi connect "$ssid" || printf 'Не удалось подключиться; проверьте пароль и сеть.\n' >&2; fi
      elif command -v iwctl >/dev/null; then
        root iwctl device list
        iface=$(ask 'Wi-Fi интерфейс (Enter — пропустить): ')
        if [[ -n "$iface" ]]; then
          [[ "$iface" =~ ^[a-zA-Z0-9_.:-]+$ && -e "/sys/class/net/$iface" ]] || fail 'Некорректный интерфейс.'
          root iwctl station "$iface" scan || true
          root iwctl station "$iface" get-networks || true
          ssid=$(ask 'SSID: ')
          if [[ -n "$ssid" ]]; then root iwctl station "$iface" connect "$ssid" || printf 'Не удалось подключиться.\n' >&2; fi
        fi
      else
        printf 'Нет работающего NetworkManager или iwctl. Подключитесь вручную.\n'
      fi
    fi
  fi
  wifi_connected && printf 'Wi-Fi: connected.\n' || printf 'Wi-Fi: не подтверждён; Ethernet допустим.\n'
  if command -v ip >/dev/null; then ip route show default || true; ip -6 route show default || true; fi
  need curl
  if command -v ip >/dev/null && ! ip route show default | grep -q . && ! ip -6 route show default | grep -q .; then
    printf 'Не найден обычный маршрут по умолчанию; проверяю DNS/HTTPS (VPN и специальные таблицы маршрутизации возможны).\n' >&2
  fi
  if command -v getent >/dev/null; then
    getent ahosts cache.nixos.org >/dev/null || fail 'DNS: cache.nixos.org не разрешается. Проверьте DNS или прокси.'
    getent ahosts github.com >/dev/null || printf 'DNS: github.com не разрешается; загрузка входов может не работать.\n' >&2
  fi
  # Test the endpoints that the flake needs, not ICMP alone.
  if ! curl -fsSL --connect-timeout 8 --max-time 20 -o /dev/null https://cache.nixos.org/nix-cache-info; then
    fail 'cache.nixos.org недоступен. Проверьте подключение/DNS/прокси и повторите. Для офлайн-установки см. docs/OFFLINE.md.'
  fi
  if [[ ! -s "$ROOT/flake.lock" ]] && ! curl -fsSL --connect-timeout 8 --max-time 20 -o /dev/null https://github.com; then
    fail 'GitHub недоступен, а flake.lock ещё не создан. Подключите сеть и повторите.'
  fi
  printf 'Доступ к бинарному кешу подтверждён; доступ к остальным источникам проверит Nix.\n'
}
