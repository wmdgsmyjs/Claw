#!/usr/bin/env bash
set -euo pipefail

echo "Updating apt package index..."
sudo apt-get update

echo "Installing base packages..."
sudo apt-get install -y \
  ca-certificates \
  curl \
  git \
  build-essential

echo "Bootstrap complete."
