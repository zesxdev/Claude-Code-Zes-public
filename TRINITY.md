# ZES Agent Trinity

Three agents, shared memory, public tooling repos:

| Agent | Role | Public repo | Private backup |
|---|---|---|---|
| **Hermes** | Eldest — orchestrator, memory curator, self-improvement | `zesxdev/Hermes-Agent-Zes` | — |
| **Codex** | Coding executor — CLI / browser UI (opencode free tier) | `zesxdev/Codex-App-Zes` | `zesxdev/Codex-Mobile-Zes` |
| **Claude** | Youngest — reasoning, review, general assistance (Termux installer) | `zesxdev/Claude-Code-Zes` | `zesxdev/Claude-Code-Zes-private` |

## How they share

- **Memory**: all three read/write the shared hub at `~/.zes/memory_hub.sqlite`
  (exposed to agents via the `zes-memory-hub` MCP server).
- **Policy**: public repos ship only installers / safe configs — **never** real
  API keys, bot tokens, or owner IDs. Live credentials live only on-device
  (`~/.secure-credentials/master.env`, `~/.claude`, `~/.codex`).
- **Machine field**: run them on any Termux/Android / Linux / Windows box; the
  public repos are the canonical installers.

See `zes-trinity.json` for the structured machine-readable version.
