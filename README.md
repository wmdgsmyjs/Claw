# OpenClaw Weixin Deploy

Safe deployment notes for running OpenClaw + Weixin ClawBot on an always-on Linux server.

This repository intentionally does not include local OpenClaw state, API keys, Weixin login tokens, or generated auth files.

## Install

Run on a fresh Ubuntu/Debian server:

```bash
bash scripts/setup-openclaw-weixin.sh
```

Then paste your DeepSeek API key when prompted and scan the Weixin login QR code.

## Useful Commands

```bash
openclaw models status
openclaw gateway status
openclaw gateway restart
openclaw channels login --channel openclaw-weixin
```

## Security

Never commit these files or folders:

- `~/.openclaw`
- `auth-profiles.json`
- `auth-state.json`
- `.env`
- any DeepSeek API key
- any Weixin login token/session data
