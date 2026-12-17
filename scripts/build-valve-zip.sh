#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="$(pwd)/cs"
mkdir -p "$OUT_DIR"

echo "A descarregar ficheiros CS 1.6 (Steam App 90) via Docker SteamCMD..."
docker run --rm -v "$OUT_DIR:/data" steamcmd/steamcmd:latest \
  +force_install_dir /data \
  +login anonymous \
  +app_set_config 90 mod cstrike \
  +app_update 90 validate \
  +quit

if [[ ! -d "$OUT_DIR/valve" || ! -d "$OUT_DIR/cstrike" ]]; then
  echo "Erro: pastas valve/ ou cstrike/ não encontradas em $OUT_DIR."
  echo "Nota: a Steam App 90 por vezes precisa de 2 tentativas; volta a correr este script."
  exit 1
fi

echo "A criar valve.zip..."
(cd "$OUT_DIR" && zip -r "$(dirname "$OUT_DIR")/valve.zip" valve cstrike)
echo "Concluído: $(pwd)/valve.zip"
