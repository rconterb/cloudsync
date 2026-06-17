#!/bin/sh
set -e

echo "============================================"
echo " Sync: Trocon RH (Nextcloud) -> Google Drive"
echo " $(date)"
echo "============================================"

# Gera senha obscurecida do Nextcloud
PASS_OBS=$(rclone obscure "$NEXTCLOUD_PASS")

# Cria o arquivo de config do rclone
mkdir -p /root/.config/rclone

{
  echo "[nextcloud]"
  echo "type = webdav"
  echo "url = https://workdrive.trocon.com.br/remote.php/dav/files/rafael/"
  echo "vendor = nextcloud"
  echo "user = rafael"
  echo "pass = $PASS_OBS"
  echo ""
  echo "[gdrive]"
  echo "type = drive"
  echo "scope = drive"
  printf "token = %s\n" "$GDRIVE_TOKEN"
} > /root/.config/rclone/rclone.conf

echo "Config criado. Iniciando sincronizacao..."
echo ""

rclone copy \
  "nextcloud:Trocon - RH" \
  "gdrive:Trocon - RH" \
  --transfers 4 \
  --checkers 8 \
  --log-level INFO \
  --stats-one-line \
  --stats 10s

echo ""
echo "Sincronizacao concluida em: $(date)"
