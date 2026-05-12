#!/usr/bin/env bash
set -euo pipefail

if ! command -v node >/dev/null 2>&1; then
  echo "Installing Node.js 22..."
  curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
  sudo apt-get install -y nodejs
fi

echo "Installing OpenClaw..."
sudo npm install -g openclaw

echo "Installing Weixin channel plugin..."
npx -y @tencent-weixin/openclaw-weixin-cli@latest install || true

echo "Configuring Gateway..."
openclaw config set gateway.mode local
openclaw gateway install
openclaw gateway start

echo "Configure DeepSeek API key..."
openclaw models auth login --provider deepseek --set-default

echo "Restarting Gateway..."
openclaw gateway restart

echo "Login Weixin channel..."
openclaw channels login --channel openclaw-weixin

echo "Done. Check status with:"
echo "  openclaw models status"
echo "  openclaw gateway status"
