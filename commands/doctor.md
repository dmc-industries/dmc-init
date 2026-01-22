---
description: Health check and diagnostics for dmc plugin
argument-hint: "[--fix]"
allowed-tools: ["Bash", "Read"]
---

# /dmc:doctor - Plugin Health Check

Diagnose issues with the dmc plugin and BEADS setup. Use this for troubleshooting.

For starting a work session, use `/dmc:start` instead.

## Checks

### 1. Plugin sync status
```bash
git -C "${CLAUDE_PLUGIN_ROOT}" fetch --quiet 2>/dev/null
git -C "${CLAUDE_PLUGIN_ROOT}" status -sb
```
- If behind origin: "Plugin has updates available."
  - With `--fix`: Run `git -C "${CLAUDE_PLUGIN_ROOT}" pull`
- If ahead of origin: "Plugin has unpushed local changes."
- If up to date: OK

### 2. bd CLI availability
```bash
command -v bd && bd --version
```
- If not found: "bd CLI not installed. Install from https://github.com/steveyegge/beads"
- If found: Show version

### 3. BEADS project status
```bash
ls -la .beads/ 2>/dev/null
```
- If `.beads/` exists: "BEADS initialized"
- If not: "Not a BEADS project. Run `/dmc:init` or `bd init` to set up."

### 4. Git hooks check
```bash
ls -la .git/hooks/ 2>/dev/null | grep -E "pre-commit|post-commit"
```
Check if beads hooks are installed (if applicable).

### 5. Workflow files check
Verify expected files exist:
```bash
ls CLAUDE.md BEADS.md ZFC.md 2>/dev/null
```
Report which workflow files are present/missing.

### 6. Git remote status
```bash
git remote -v
git status -sb
```
- Check if remote is configured
- Check if branch is ahead/behind

## Summary

Report a health summary:
- Plugin: up-to-date / needs update / has local changes
- bd CLI: installed (version) / missing
- BEADS: initialized / not initialized
- Workflow files: all present / missing: [list]
- Git: clean / uncommitted changes / ahead/behind remote

If issues found and `--fix` passed, attempt automatic fixes where safe.
