---
description: |
  This skill should be used when the user asks about "BEADS workflow", "bd commands",
  "issue tracking", "session start protocol", "session end protocol", "work completion",
  "git push workflow", mentions the bd CLI tool, or asks about tracking work across
  sessions. Provides comprehensive guidance on Steve Yegge's BEADS methodology.
---

# BEADS Workflow Methodology

BEADS is a git-backed issue tracker designed for AI coding agents, created by Steve Yegge. It solves the "50 First Dates" problem - agents wake up with no memory of previous sessions.

Reference: [steveyegge/beads](https://github.com/steveyegge/beads)

## Core Philosophy

**Work is NOT complete until `git push` succeeds.**

Unlike markdown TODOs, BEADS provides:
- **Structured data** - JSON, not text to parse
- **Git-versioned** - `.beads/` is committed, merges like code
- **Hash-based IDs** - `bd-a1b2` format prevents merge collisions
- **Dependency tracking** - Work happens in the right order

## The bd CLI

| Command | Purpose |
|---------|---------|
| `bd ready` | Find unblocked work (use `--json` for agents) |
| `bd stats` | Check project health metrics |
| `bd show <id>` | View issue details |
| `bd create "title" -t type -p priority` | Create issue |
| `bd update <id> --status in_progress` | Claim work |
| `bd close <id> --reason "Done"` | Complete issue |
| `bd dep add <id1> <id2> --type blocks` | Link dependencies |
| `bd export` | Export to `.beads/issues.jsonl` |
| `bd sync` | Sync with git |

## Git Integration

**`.beads/` is tracked in git**, not ignored:

```bash
# Before committing:
bd export
git add .beads/
git commit -m "Your changes"
```

Only use `bd init --stealth` for personal/local tracking without committing.

## Session Start Protocol

```bash
bd stats    # Check project health
bd ready    # Show unblocked work
```

## Session End Protocol

1. **File discovery issues** - Bugs/work found during session
2. **Link discoveries** - `bd dep add <new> <parent> --type discovered-from`
3. **Run quality gates** - Tests, linters, builds
4. **Close completed work** - `bd close <id> --reason "Done"`
5. **Export and push**:
   ```bash
   bd export
   git add .beads/
   git pull --rebase
   git commit -m "Update beads" --allow-empty
   git push
   git status  # MUST show "up to date with origin"
   ```
6. **Verify** - All changes committed AND pushed
7. **Hand off** - Context for next session

## Init Modes

| Mode | Command | Use Case |
|------|---------|----------|
| Standard | `bd init` | Shared project, `.beads/` committed |
| Stealth | `bd init --stealth` | Personal tracking, not committed |
| Contributor | `bd init --contributor` | OSS fork workflow |
| Team | `bd init --team` | Branch-based collaboration |

## Dependency Types

- `blocks` - Hard dependency, affects `bd ready` queue
- `related` - Soft link, informational
- `parent-child` - Hierarchy for epics/subtasks
- `discovered-from` - Audit trail for bugs found during work

## Critical Rules

- **NEVER** stop before pushing - work gets stranded locally
- **NEVER** say "ready to push when you are" - YOU must push
- If push fails, resolve and retry until it succeeds
- Always use `--json` for agent integrations
- Claim work before starting: `bd update <id> --status in_progress`

## Best Practices

1. **Claim before working** - Prevents multi-agent collisions
2. **Create discovery issues** - File bugs found during other work
3. **Link everything** - Use `discovered-from` for audit trail
4. **Export before commit** - Ensures `.beads/issues.jsonl` is current
5. **Use JSON output** - `bd ready --json` for agents
6. **Periodically clean** - Delete old closed issues, they stay in git history
