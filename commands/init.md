---
description: Initialize a project with BEADS workflow and ZFC architecture patterns
argument-hint: "[target-dir] [--stealth]"
allowed-tools: ["Bash", "Read", "Write", "AskUserQuestion"]
---

# /dmc:init - Full Project Scaffold

Initialize the current project (or specified directory) with dmc plugin patterns.

## What Gets Created

1. **CLAUDE.md** - Claude Code instructions referencing BEADS and ZFC
2. **BEADS.md** - Workflow and issue tracking protocols
3. **ZFC.md** - Zero Framework Cognition architecture principles
4. **bd init** - BEADS issue tracking initialization (`.beads/` tracked in git)
5. **Initial commit** with scaffold including `.beads/`

## Important: .beads/ is tracked in git!

Per Steve Yegge's official guidance, `.beads/` should be **committed to git**, not ignored:
- Issues are "versioned, branched, and merged like code"
- Hash-based IDs prevent merge collisions
- Run `bd export` before committing to sync `.beads/issues.jsonl`

Only use `bd init --stealth` for personal/local tracking without committing.

## Steps

### 1. Determine target directory and mode
- If argument provided, use that path
- Otherwise, use current working directory
- If `--stealth` flag passed, use stealth mode for local-only tracking

### 2. Copy workflow documentation
Copy these files from the plugin to the target:
- `${CLAUDE_PLUGIN_ROOT}/CLAUDE.md` → target/CLAUDE.md
- `${CLAUDE_PLUGIN_ROOT}/BEADS.md` → target/BEADS.md
- `${CLAUDE_PLUGIN_ROOT}/ZFC.md` → target/ZFC.md

Use the Read tool to read each file from the plugin, then Write to create in target.

### 3. Initialize git (if needed)
```bash
git rev-parse --git-dir 2>/dev/null || git init
```

### 4. Initialize BEADS (if bd available)
```bash
# Standard mode (tracked in git):
command -v bd && bd init

# Or stealth mode (local only, if --stealth passed):
command -v bd && bd init --stealth
```

If bd is not installed, skip this step and note it for the user.

### 5. Create initial commit
```bash
git add CLAUDE.md BEADS.md ZFC.md .beads/
git commit -m "Initialize dmc plugin patterns

- Add CLAUDE.md for Claude Code guidance
- Add BEADS.md for workflow protocols
- Add ZFC.md for architecture principles
- Initialize BEADS issue tracking (.beads/)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>"
```

### 6. Summary
Report what was created:
- Files added
- BEADS initialized (yes/no, mode: standard/stealth)
- Git commit created
- Next steps: "Run `bd ready` to find available work"
