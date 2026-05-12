#!/usr/bin/env bash
set -euo pipefail

SERVICE_NAME="openclaw-gateway"
CURRENT_USER_NAME="${SUDO_USER:-$USER}"
SERVICE_PATH="/etc/systemd/system/${SERVICE_NAME}.service"

echo "Installing systemd service for user ${CURRENT_USER_NAME}..."
sed "s/%i/${CURRENT_USER_NAME}/g" deploy/openclaw-gateway.service | sudo tee "${SERVICE_PATH}" >/dev/null

echo "Reloading systemd..."
sudo systemctl daemon-reload

echo "Enabling service..."
sudo systemctl enable "${SERVICE_NAME}"

echo "Restarting service..."
sudo systemctl restart "${SERVICE_NAME}"

echo "Service installed. Check with:"
echo "  sudo systemctl status ${SERVICE_NAME} --no-pager"
