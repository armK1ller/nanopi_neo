#!/bin/bash
TARGET_DIR=$1

# 1. Активация сервисов (создаем симлинки)
WANTS_DIR="${TARGET_DIR}/etc/systemd/system/multi-user.target.wants"
mkdir -p "$WANTS_DIR"

ln -sf /lib/systemd/system/NetworkManager.service "$WANTS_DIR/"
ln -sf /lib/systemd/system/ModemManager.service "$WANTS_DIR/"
ln -sf /lib/systemd/system/ssh.service "$WANTS_DIR/"
ln -sf /lib/systemd/system/wg-quick@.service "$WANTS_DIR/wg-quick@wg0.service"

# 2. Конфиг Ethernet (end0)
CONN_DIR="${TARGET_DIR}/etc/NetworkManager/system-connections"
mkdir -p "$CONN_DIR"
echo -e "[connection]\nid=Wired\ninterface-name=end0\ntype=ethernet\nautoconnect=true\n\n[ipv4]\nmethod=auto" > "$CONN_DIR/wired.nmconnection"
chmod 600 "$CONN_DIR/wired.nmconnection"

# 3. Фикс прав для безопасности
[ -d "${TARGET_DIR}/etc/wireguard" ] && chmod 600 "${TARGET_DIR}/etc/wireguard"/*.conf
[ -d "${TARGET_DIR}/etc/sudoers.d" ] && chmod 440 "${TARGET_DIR}/etc/sudoers.d/"*

# 4. Настройка DNS
mkdir -p "${TARGET_DIR}/etc"
rm -f "${TARGET_DIR}/etc/resolv.conf" # Удаляем старую ссылку, если она есть
echo -e "nameserver 8.8.8.8\nnameserver 1.1.1.1" > "${TARGET_DIR}/etc/resolv.conf"
