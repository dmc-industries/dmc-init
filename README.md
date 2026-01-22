# dmc-init

> **Claude Code plugin** for BEADS workflow automation and ZFC architecture guidance.

## Quick Start

```bash
# Use this repo as a plugin
claude --plugin-dir ~/code/dmc-init

# Or add to your settings for permanent use
```

On session start, the plugin automatically runs `/dmc:doctor` to:
- Check plugin sync status
- Verify `bd` CLI availability
- Run BEADS session start (`bd stats && bd ready`)

## Plugin Components

### Commands

| Command | Description |
|---------|-------------|
| `/dmc:doctor` | Health check + BEADS session start (auto-runs on SessionStart) |
| `/dmc:init` | Scaffold new project with CLAUDE.md, BEADS.md, ZFC.md, bd init |
| `/dmc:end` | Full 7-step BEADS completion protocol |

### Skills

| Skill | Triggers On |
|-------|-------------|
| beads-workflow | "BEADS workflow", "bd commands", "session protocol", "issue tracking" |
| zfc-principles | "ZFC", "Zero Framework Cognition", "architecture principles", "AI delegation" |

### Agents

| Agent | Purpose |
|-------|---------|
| zfc-validator | Reviews code for ZFC compliance after significant changes |

### Hooks

| Event | Action |
|-------|--------|
| SessionStart | Auto-runs `/doctor` command |

## Documentation

- [BEADS.md](BEADS.md) - Workflow & issue tracking protocols
- [ZFC.md](ZFC.md) - Zero Framework Cognition architecture principles
- [CLAUDE.md](CLAUDE.md) - Claude Code guidance

## Core Principles

### BEADS Workflow
- **Session start**: `bd stats && bd ready`
- **Session end**: 7-step completion protocol
- **Critical rule**: Work is NOT complete until `git push` succeeds

### ZFC Architecture
- **DO**: IO, schema validation, policy enforcement, mechanical transforms
- **DON'T**: Ranking, scoring, semantic analysis, heuristic classification
- **Delegate ALL reasoning to AI**
