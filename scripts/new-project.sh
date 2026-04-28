#!/usr/bin/env bash
# new-project.sh — scaffold a new project branch + worktree from baseline.
#
# Usage:
#   scripts/new-project.sh <codename>
#
# Run from the main repo (~/ai-cosupervisor on `main`). Creates:
#   - new branch <codename> off main
#   - worktree at ../ai-cosupervisor-<codename>
#   - persona-overlay.md, rules-overlay.md from templates
#   - reset todo.md / journal.md / decisions.md to per-project state
#   - wipe sessions/ and artifacts/* (keep dirs)
#   - initial commit on the new branch
#
# After: cd ../ai-cosupervisor-<codename>, fill project.md + overlays, then `claude`.

set -euo pipefail

CODENAME="${1:-}"
if [[ -z "$CODENAME" ]]; then
  echo "usage: $0 <codename>" >&2
  exit 1
fi

if ! [[ "$CODENAME" =~ ^[a-z][a-z0-9-]*$ ]]; then
  echo "error: codename must be lowercase alphanumeric + dashes, starting with a letter" >&2
  exit 1
fi

# Must be in an ai-cosupervisor repo
if [[ ! -f CLAUDE.md ]] || [[ ! -f persona.md ]]; then
  echo "error: run this from the repo root (need CLAUDE.md + persona.md)" >&2
  exit 1
fi

# Must be on main
CURRENT_BRANCH="$(git branch --show-current)"
if [[ "$CURRENT_BRANCH" != "main" ]]; then
  echo "error: must be on 'main' branch (currently on '$CURRENT_BRANCH')" >&2
  echo "       run: git checkout main && git pull" >&2
  exit 1
fi

# Branch must not already exist
if git show-ref --verify --quiet "refs/heads/$CODENAME"; then
  echo "error: branch '$CODENAME' already exists" >&2
  exit 1
fi

# Derive worktree path from current repo dir name
REPO_NAME="$(basename "$(pwd)")"
WORKTREE_PATH="../${REPO_NAME}-${CODENAME}"
if [[ -e "$WORKTREE_PATH" ]]; then
  echo "error: $WORKTREE_PATH already exists" >&2
  exit 1
fi

if git rev-parse --abbrev-ref --symbolic-full-name '@{u}' >/dev/null 2>&1; then
  git pull --ff-only
fi

echo ">>> creating worktree $WORKTREE_PATH on new branch $CODENAME"
git worktree add -b "$CODENAME" "$WORKTREE_PATH" main

cd "$WORKTREE_PATH"

# Replace SGT below with your local timezone abbreviation if needed
TS="$(date +'%Y-%m-%d %H:%M') SGT"

# --- persona-overlay.md ---
cat > persona-overlay.md <<EOF
# Persona Overlay — $CODENAME

**last-reviewed:** $TS
**Overrides baseline:** persona.md

## What this overlay changes (vs baseline)

- (e.g., "method-paper rigor over benchmark rigor")
- (e.g., "theory-proof discipline; reject hand-wavy claims more aggressively")
- (e.g., "frame everything in terms of the venue reviewer Y")

## Why

One paragraph: why this paper needs a different supervisor stance than baseline.
EOF

# --- rules-overlay.md ---
cat > rules-overlay.md <<EOF
# Rules Overlay — $CODENAME

**last-reviewed:** $TS
**Overrides baseline:** rules.md

## Sprint window

- Day 1: YYYY-MM-DD
- Day N: YYYY-MM-DD (deadline: <venue + submission time TZ>)
- Total: N days

## Cadence tightenings (override baseline)

- Daily status by HH:MM TZ
- Response SLA: <tighter than baseline 24h>
- Weekly sync: <day + time>

## Paper Sprint Toolbox

| Phase | Skill / agent supervisor invokes | When |
|---|---|---|
| Drafting intro | \`academic:intro-writer\` | After scope locked |
| Claim audit | \`research-agents:claim-auditor\` | Before each draft circulation |
| Devil's advocate | \`research-agents:devils-advocate\` | Pre-submission |
| Notation check | \`research-agents:notation-consistency-checker\` | After method section frozen |
| Stats validation | \`research-agents:statistical-validator\` | After experiments locked |
| LaTeX debug | \`research-agents:latex-debugger\` | Final 48h |
| Editorial polish | \`editorial:writing-scorer\` + \`editorial:diagnosis\` | Final 72h |
| Formatting pass | \`formatting:latex-consistency\` | Final 24h |

(Add / remove rows as fits this paper. Adjust to whichever Claude Code plugins you have installed.)
EOF

# --- project.md (overwrite stub) ---
cat > project.md <<EOF
# Project — $CODENAME

**last-reviewed:** $TS

## Pitch (one paragraph)

## Scope (in / out)

**In:**
**Out:**

## Venue + deadline

## Artifacts to ship

- Code:
- Dataset / benchmark:
- Paper draft:
- Figures:

## Risks

## Status updates

(append-only)
EOF

# --- todo.md reset ---
cat > todo.md <<EOF
# TODO — $CODENAME

**last updated:** $TS

## STUDENT — overdue

(none)

## STUDENT — today

## STUDENT — this week

## SUPERVISOR

## Parking lot

EOF

# --- journal.md reset ---
cat > journal.md <<EOF
# Journal — $CODENAME

Per-session condensed entries (100–200 words each). Append-only.

EOF

# --- decisions.md reset (project-scoped only) ---
cat > decisions.md <<EOF
# Binding Decisions Log — $CODENAME

Project-scoped tags only here: \`[PROJECT] [SCOPE] [VENUE] [AUTHORSHIP] [IP] [RESOURCE] [EXPERIMENT]\`.
Cross-project tags (\`[PERSONA] [CAREER] [ADMIN] [RULES]\`) live on \`main\`.

Format: \`## YYYY-MM-DD HH:MM TZ [TAG] — title\`. Append-only.

EOF

# --- wipe sessions/ and artifacts/ to project-empty state ---
rm -rf sessions
mkdir -p sessions
echo "(per-session minutes land here)" > sessions/.gitkeep

if [[ -d artifacts ]]; then
  find artifacts -mindepth 1 -delete
fi
mkdir -p artifacts
cat > artifacts/experiment-runs.md <<EOF
# Experiment Run Registry — $CODENAME

Every paper-bound number traces to a row here.

| run_id | date (TZ) | command | dataset | model | metric | value | notes |
|---|---|---|---|---|---|---|---|

EOF
cat > artifacts/api-spend.md <<EOF
# API Spend Tracker — $CODENAME

Periodic burn check.

| week_start | provider | spend_usd | notes |
|---|---|---|---|

EOF

# --- reflections/ ---
mkdir -p reflections
# TEMPLATE.md is inherited from baseline; nothing to do

# --- commit ---
git add -A
git commit -m "$CODENAME: project initialized from baseline"

echo
echo ">>> done."
echo "    worktree: $WORKTREE_PATH"
echo "    branch:   $CODENAME"
echo
echo "next steps:"
echo "  1. cd $WORKTREE_PATH"
echo "  2. fill in project.md, persona-overlay.md, rules-overlay.md"
echo "  3. git add -A && git commit -m '$CODENAME: project scope filled in'"
echo "  4. claude   # supervisor will load with the new overlay"
