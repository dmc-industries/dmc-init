# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Required Protocols

### Session Workflow (BEADS.md)
Uses `bd` CLI for issue tracking.
- **Session start**: Run `bd stats` and `bd ready`
- **Session end**: Commit, push, verify `git status` shows "up to date with origin"
- Work is NOT complete until `git push` succeeds

### Architecture Principles (ZFC.md)
Follow Zero Framework Cognition when writing code:
- **DO**: Pure orchestration, IO, schema validation, policy enforcement, mechanical transforms
- **DON'T**: Local heuristics, ranking/scoring, semantic analysis, plan composition, quality judgment
- Delegate ALL reasoning to AI; build thin deterministic shells

## Repository Overview

Claude Code plugin providing BEADS workflow automation and ZFC architecture guidance.

## Usage

```bash
# Use as a Claude Code plugin
claude --plugin-dir /path/to/dmc-init

# Or add to settings for permanent use
```

## Plugin Components

- **Commands**: `/dmc:doctor`, `/dmc:init`, `/dmc:end`
- **Skills**: beads-workflow, zfc-principles
- **Agents**: zfc-validator
- **Hooks**: SessionStart auto-runs diagnostics
