# OpenClaw Weixin Deploy

Safe deployment notes for running OpenClaw + Weixin ClawBot on an always-on Oracle Cloud Ubuntu server.

This repository intentionally does not include local OpenClaw state, API keys, Weixin login tokens, or generated auth files.

## Target

- Oracle Cloud Always Free VM
- Ubuntu 22.04 or 24.04
- DeepSeek as the model provider
- OpenClaw Gateway managed by `systemd`

## Quick Start

SSH into your Oracle Ubuntu VM and run:

```bash
git clone https://github.com/wmdgsmyjs/Claw.git
cd Claw
bash scripts/bootstrap-oracle-ubuntu.sh
bash scripts/setup-openclaw-weixin.sh
sudo bash scripts/install-systemd-service.sh
```

Then finish the interactive steps:

1. Paste your DeepSeek API key when prompted.
2. Scan the Weixin login QR code when prompted.
3. Verify the service is running.

## Verification

```bash
openclaw models status
openclaw gateway status
systemctl status openclaw-gateway --no-pager
```

## Daily Operations

```bash
sudo systemctl restart openclaw-gateway
sudo systemctl status openclaw-gateway
openclaw channels login --channel openclaw-weixin
openclaw models status
```

## Environment Template

Optional environment values live in `.env.example`.

If you want to use a real `.env`, copy it like this:

```bash
cp .env.example .env
```

The current setup still uses the interactive OpenClaw auth flow for DeepSeek, which is the simplest path for first-time setup.

## Security

Never commit these files or folders:

- `~/.openclaw`
- `auth-profiles.json`
- `auth-state.json`
- `.env`
- any DeepSeek API key
- any Weixin login token or session data
