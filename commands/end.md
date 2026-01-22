---
description: Complete BEADS session with full 7-step completion protocol
argument-hint: ""
allowed-tools: ["Bash", "Read", "Write", "Grep", "Glob", "AskUserQuestion"]
---

# /dmc:end - BEADS Session Completion Protocol

Execute the full 7-step session completion protocol from BEADS.md. Work is NOT complete until `git push` succeeds.

## Critical Rules

- Work is NOT complete until `git push` succeeds
- NEVER stop before pushing - that leaves work stranded locally
- If push fails, resolve and retry until it succeeds

## The 7 Steps

### Step 1: File issues for remaining work
Ask the user if there's any remaining work that needs follow-up issues:
- Incomplete features
- Known bugs
- Technical debt
- Future improvements

If yes, create issues using `bd add`:
```bash
bd add "Issue title" --priority <priority>
```

### Step 2: Run quality gates (if code changed)
Check if code was modified in this session:
```bash
git diff --name-only HEAD~5 2>/dev/null | head -20
```

If code changed, ask user which quality gates to run:
- Tests (npm test, pytest, etc.)
- Linter (eslint, ruff, etc.)
- Build (npm run build, etc.)
- Type check (tsc, mypy, etc.)

Run the appropriate commands and ensure they pass.

### Step 3: Update issue status
Check for in-progress issues:
```bash
bd list --status in_progress
```

For each in-progress issue:
- If completed, close it: `bd close <id>`
- If not completed, update with progress notes

### Step 4: Export and push (MANDATORY)
This is the critical step. Execute in order:
```bash
# Export beads to JSONL (tracked in git)
bd export

# Stage beads and any other changes
git add .beads/
git add -A

# Pull, commit, push
git pull --rebase
git commit -m "Session work + beads update" --allow-empty
git push
```

If push fails:
1. Diagnose the error
2. Fix the issue (merge conflicts, auth, etc.)
3. Retry until push succeeds

After push, verify:
```bash
git status
```
Must show "Your branch is up to date with 'origin/...'"

### Step 5: Clean up
```bash
# Clear any stashes
git stash list
# If stashes exist, ask user if they should be dropped

# Prune remote branches
git remote prune origin
```

### Step 6: Verify
Final verification checklist:
- [ ] All changes committed
- [ ] All changes pushed
- [ ] git status shows clean state
- [ ] No uncommitted files that should be tracked

```bash
git status
git log --oneline -3
```

### Step 7: Hand off
Provide context for the next session:
- What was accomplished
- What's in progress (bd list --status in_progress)
- What's ready for work (bd ready)
- Any blockers or notes

## Completion Criteria

The session is complete when:
1. `git status` shows "up to date with origin"
2. No uncommitted changes (or user confirmed they should stay)
3. All completed work has closed issues
4. Handoff context provided

Only after ALL criteria are met, confirm: "Session complete. All work pushed to origin."
