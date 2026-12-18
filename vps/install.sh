#!/usr/bin/env bash
set -euo pipefail

echo "=== NZ 1.6 (nz16.pt) — Instalação Automática na VPS ==="

# 1. Instalar Docker se não existir
if ! command -v docker >/dev/null 2>&1; then
  echo "[1/4] A instalar Docker..."
  curl -fsSL https://get.docker.com | sudo sh
  sudo usermod -aG docker "$USER" || true
else
  echo "[1/4] Docker já instalado."
fi

# 2. Configurar Firewall (UFW)
echo "[2/4] A abrir portas na firewall (22, 80, 443, 27018)..."
if command -v ufw >/dev/null 2>&1; then
  sudo ufw allow 22/tcp
  sudo ufw allow 80/tcp
  sudo ufw allow 443/tcp
  sudo ufw allow 443/udp
  sudo ufw allow 27018/tcp
  sudo ufw allow 27018/udp
  sudo ufw --force enable
fi

# 3. Clonar/atualizar repositório
echo "[3/4] A preparar /opt/nz16..."
sudo mkdir -p /opt/nz16
sudo chown -R "$USER:$USER" /opt/nz16
if [[ -d /opt/nz16/.git ]]; then
  git -C /opt/nz16 pull --ff-only
else
  git clone https://github.com/maxiumusextremis/NZ-1.6.git /opt/nz16
fi

# Detetar IP público IPv4 da VPS para WebRTC
SERVER_IP="$(curl -4fsSL https://ifconfig.me)"
echo "SERVER_IP=${SERVER_IP}" > /opt/nz16/vps/.env
echo "IP público detetado: ${SERVER_IP}"

# 4. Arrancar containers
echo "[4/4] A iniciar servidor CS 1.6 + HTTPS (Caddy)..."
cd /opt/nz16/vps
sudo docker compose pull
sudo docker compose up -d

echo ""
echo "=== CONCLUÍDO ==="
echo "Abre https://nz16.pt no browser (PC, Android ou iPhone)."
echo "Logs: cd /opt/nz16/vps && sudo docker compose logs -f"
