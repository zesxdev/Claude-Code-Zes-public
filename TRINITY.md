# ZES Agent Trinity

Three agents that make up ZES, plus the root system/skills repos:

| Repo | Role | Visibility |
|---|---|---|
| `zesxdev/Hermes-Agent-Zes` | Eldest — orchestrator, memory curator, self-improvement | public |
| `zesxdev/Codex-App-Zes` | Coding executor — CLI / browser UI (opencode free tier) | public |
| `zesxdev/Claude-Code-Zes` | Youngest — reasoning, review, general assistance (Termux installer) | public |
| `zesxdev/zes` | ZES system home — scripts, config, installer entry | public |
| `zesxdev/zes-skills` | ZES skills + MCP servers | public |

Private backups: `zesxdev/Claude-Code-Zes-private`, `zesxdev/Codex-Mobile-Zes`
(collaborator-only, never carry public installers).

## Sharing

- All agents read/write the shared memory hub at `~/.zes/memory_hub.sqlite`
  (exposed via the `zes-memory-hub` MCP server).
- Public repos ship only installers / safe configs — **never** real API keys,
  bot tokens, or owner IDs. Live credentials live only on-device.

See `zes-trinity.json` (v1.1.0) for the machine-readable version.
