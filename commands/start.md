---
description: Start a BEADS session with project status and available work
argument-hint: "[--verbose]"
allowed-tools: ["Bash", "Read"]
---

# /dmc:start - Begin BEADS Session

Quick session initialization showing project status and available work.

## Steps

### 1. Check bd CLI
```bash
command -v bd >/dev/null 2>&1
```
If bd is not available, report: "bd CLI not installed. Install from https://github.com/steveyegge/beads"

### 2. Show project status
```bash
bd stats
```
This shows open/closed/blocked issue counts.

If this fails with "not in a BEADS project", suggest: "Run `/dmc:init` to set up BEADS tracking."

### 3. Show available work
```bash
bd ready
```
Lists issues ready to work on (no blockers).

### 4. Show in-progress work (if any)
```bash
bd list --status=in_progress 2>/dev/null
```
If there's in-progress work, highlight it - this is what to resume.

### 5. Brief summary
Report:
- Project health (X open, Y in progress, Z blocked)
- Ready to work: list top 3-5 ready issues
- In progress: any claimed work to resume

If `--verbose` passed, also show recent git activity:
```bash
git log --oneline -5
```

Keep output concise. The goal is: "What should I work on?"
