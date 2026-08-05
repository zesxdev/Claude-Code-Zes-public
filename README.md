# Claude-Code-Zes — Termux/Android Claude Code installer

One-command installer for **Claude Code** (the CLI agent for this project) on
Termux/Android (`aarch64`). Handles everything the official installer doesn't
for a Termux environment: bun-section extraction, resolv.conf patch, TLS CA
anchors, `TMPDIR` workaround, and a PATH wrapper — so `claude` runs correctly
in app context where `/tmp` isn't writable.

> For Codex CLI use the official installer. This project focuses on Claude Code.

## Install (recommended — Claude Code + settings template)

```bash
curl -fsSL https://raw.githubusercontent.com/zesxdev/Claude-Code-Zes-public/master/install-claude.sh | bash
```

This single file installs Claude Code AND a least-privilege `~/.claude/settings.json`
(only if you don't already have one).

## Install (raw installer — control everything)

```bash
curl -fsSL https://raw.githubusercontent.com/zesxdev/Claude-Code-Zes-public/master/claude-codex.sh | bash
```

Install both Claude Code + Codex (target `both`): interactive prompt, or:

```bash
curl -fsSL .../claude-codex.sh | bash -s -- install claude   # Claude Code only
curl -fsSL .../claude-codex.sh | bash -s -- install codex    # Codex only
curl -fsSL .../claude-codex.sh | bash -s -- install both     # both
# (replace "..." with the full raw.githubusercontent URL above)
```

Uninstall keeps `~/.claude`/`~/.codex` auth + config and rc-file PATH entries:

```bash
curl -fsSL .../claude-codex.sh | bash -s -- uninstall claude   # Claude Code only
curl -fsSL .../claude-codex.sh | bash -s -- uninstall codex    # Codex only
```

## What it configures

- Installs the bun-packaged `linux-arm64` Claude Code binary, extracts `cli.js`,
  and patches the sandbox `TMPDIR` + browser-bridge paths for Termux.
- Installs Node runtime shims (`ws`, `undici`, `yaml`, `ajv`, `node-fetch`, …)
  as siblings of `cli.js`.
- Writes a `~/.local/bin/claude` wrapper that sets `TMPDIR`
  (`$PREFIX/tmp`), `SSL_CERT_FILE`/`SSL_CERT_DIR`/`NODE_EXTRA_CA_CERTS`, and
  `USE_BUILTIN_RIPGREP=0` / `DISABLE_AUTOUPDATER=1`.
- Patches the codex binary's `/etc/resolv.conf` → FD 9 + writes a resolver file
  (only used for the `codex` target).
- Adds `~/.local/bin` to PATH in `~/.bashrc`, `~/.zshrc`, `~/.zshenv`,
  `~/.config/fish/config.fish`.

## Requirements

- Termux (`pkg install nodejs python3 ripgrep binutils ca-certificates curl`)
- `aarch64` (arm64) Android. The installer fetches the `linux-arm64` Claude build.

## Security

No API keys or tokens are stored in this repo. Runtime credentials for Claude
Code live only in `~/.claude/` on the device. The installer is plain bash —
review it before piping to `bash`.


## Least-privilege settings template

`configs/claude-settings.example.json` is a **safe starting point** for
`~/.claude/settings.json`. Unlike a blanket config (which allows `Bash(*)`,
`Read(*)`, `Write(*)` — anything the agent asks for), this template:

- Only pre-allows **read-only / non-destructive** tools (Read, Edit, WebSearch,
  WebFetch, Skill) and a small list of inspect commands (`ls`, `cd`, `pwd`,
  `--version` checks, `which`).
- **Denies** `Write` and destructive shell (`rm -rf`, `sudo`, raw `sh`).
- `defaultMode: "plan"` so the agent proposes before executing.

Copy it and **add allow rules for the exact commands you need** as they arise:

```bash
cp configs/claude-settings.example.json ~/.claude/settings.json
```

The **private** companion repo carries the full permissive config (personal box).

## See also

- Companion repo (**private**): `zesxdev/Claude-Code-Zes` — full permissive agent
  config bundle for Hermes / Codex / Claude. To clone it you must be an authorized
  collaborator on that private repo.

## ZES Trinity

Part of the three-agent ZES family. See [`TRINITY.md`](TRINITY.md) and
[`zes-trinity.json`](zes-trinity.json) for how **Claude** (this repo), **Codex**
([`zesxdev/Codex-App-Zes`](https://github.com/zesxdev/Codex-App-Zes)), and
**Hermes** ([`zesxdev/Hermes-Agent-Zes`](https://github.com/zesxdev/Hermes-Agent-Zes))
share memory and install/configure their public tooling.

> Private backup: `zesxdev/Claude-Code-Zes-private` (collaborator-only).
