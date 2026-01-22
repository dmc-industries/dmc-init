#!/bin/bash
# SessionStart hook - runs bd stats/ready if available

echo "=== dmc plugin session start ==="

# Check plugin sync (if in a git repo)
if [ -d "${CLAUDE_PLUGIN_ROOT}/.git" ]; then
  cd "${CLAUDE_PLUGIN_ROOT}"
  git fetch --quiet 2>/dev/null
  status=$(git status -sb 2>/dev/null | head -1)
  if echo "$status" | grep -q "behind"; then
    echo "⚠️  Plugin has updates: git -C ${CLAUDE_PLUGIN_ROOT} pull"
  fi
fi

# Check bd and run session start if available
if command -v bd &>/dev/null; then
  echo ""
  echo "📊 bd stats:"
  bd stats 2>/dev/null || echo "  (not in a BEADS project)"
  echo ""
  echo "📋 bd ready:"
  bd ready 2>/dev/null || echo "  (not in a BEADS project)"
else
  echo "ℹ️  bd CLI not installed - BEADS commands unavailable"
fi

echo "=================================="
