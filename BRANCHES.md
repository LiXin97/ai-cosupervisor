# Branch-per-project workflow

This repo holds the supervisor's persistent memory across sessions. **Each PhD project / paper lives on its own git branch.** `main` is a clean baseline template; project branches inherit from baseline and overlay project-specific persona, rules, and content.

## Mental model

```
main (baseline)                         ← persona, student profile, baseline rules, BRANCHES.md, README
  ├── paper-A                           ← Paper 1 / target venue
  │     + persona-overlay.md            ← project-specific stance (e.g. "benchmark-paper rigor")
  │     + rules-overlay.md              ← sprint window, daily cadence, Paper Sprint Toolbox
  │     + project.md (filled in)
  │     + todo.md, journal.md, decisions.md, sessions/, artifacts/   ← all project-scoped
  │
  ├── paper-B                           ← Paper 2
  │     + persona-overlay.md            ← different stance (e.g. "RL-from-scratch defense lens")
  │     + rules-overlay.md              ← different deadline / cadence / toolbox
  │     ...
  │
  └── <next-project>
```

## What lives where

| File / dir | Baseline `main` | Project branch |
|---|---|---|
| `persona.md` | Stable supervisor persona | Inherited |
| `persona-overlay.md` | Absent | Project-specific persona adjustments (can override any field) |
| `student.md` | Authoritative | Inherited (rarely diverges) |
| `rules.md` | Baseline rules only (identity, append-only memory, default SLA) | Inherited |
| `rules-overlay.md` | Absent | Sprint window, deadlines, daily cadence, **Paper Sprint Toolbox** |
| `project.md` | Empty template | Filled in: pitch, scope, venue, artifacts, risks |
| `todo.md` | Cross-project parking lot | Live action items for this paper |
| `journal.md` | Cross-project meta-sessions only | Per-session entries |
| `decisions.md` | Only `[PERSONA] [CAREER] [ADMIN] [RULES]` tags | All other tags (`[PROJECT] [SCOPE] [VENUE] [AUTHORSHIP] [IP] [RESOURCE] [EXPERIMENT]`) |
| `sessions/` | Empty (cross-project sessions are rare) | All project sessions |
| `artifacts/` | Empty | Per-paper benchmarks, drafts, figures, run registry, spend tracker |
| `refs/` | Stable cross-project reading list | Project-specific related-work notes layered on top |

## How CLAUDE.md loads it

On session start, CLAUDE.md reads in this order:
1. `persona.md`
2. `persona-overlay.md` if present (can override any field)
3. `student.md`
4. `project.md`
5. `rules.md`
6. `rules-overlay.md` if present (can override any field)
7. `decisions.md`, `journal.md` (last 5), `todo.md`

Then runs `git branch --show-current` and mentions the branch in the standup. If on `main` with no overlays, asks the student which project branch to switch to before doing the standup.

## Starting a new project

**Fast path (recommended):**

```bash
cd ~/ai-cosupervisor && git checkout main && git pull
scripts/new-project.sh <codename>      # e.g., scripts/new-project.sh paper-A
```

This creates the branch + worktree, scaffolds overlay/project/todo/journal/decisions templates, wipes sessions/artifacts to per-project state, and makes the initial commit. Then `cd ../ai-cosupervisor-<codename>` and fill in the templates.

**Manual path:**

```bash
git checkout main
git pull
git checkout -b <project-codename>     # e.g., paper-A
```

Then in this order:
1. Fill in `project.md` (pitch, scope, venue, deadlines, artifacts, risks).
2. Create `persona-overlay.md` — what does the supervisor emphasize differently for *this* paper? (e.g., "method-paper rigor over benchmark rigor", "theory-proof discipline", "internship-deliverable framing")
3. Create `rules-overlay.md` — sprint window (Day 1, Day N, deadlines), daily cadence, **Paper Sprint Toolbox** mapping phases → which skills/agents the supervisor invokes when.
4. Reset `todo.md`, `journal.md`, `decisions.md` to per-project state. (`decisions.md` should only contain entries with project-scoped tags here; baseline `[PERSONA]/[CAREER]/[ADMIN]/[RULES]` decisions stay on `main`.)
5. Wipe `sessions/` and `artifacts/` to project-empty state.
6. Commit. First commit message convention: `<branch>: project initialized from baseline`.

## Switching projects mid-life

```bash
# end-of-meeting on current project
git add -A && git commit -m "<branch>: session NN update"
git push

# switch
git checkout <other-project>
git pull
claude   # CLAUDE.md auto-loads with the other project's overlay
```

## Persona overlay strength

Overlays may override **any** field of the baseline persona / rules — voice, values, what-the-supervisor-does, what-the-supervisor-does-NOT-do. This is chosen over a "lightweight emphasis-only" model because some projects need fundamentally different stances (benchmark paper vs theory paper vs internship-deliverable). Discipline lives in the overlay file itself: keep it short, name what it overrides, give a one-line reason.

## Multi-machine + single-instance

- Always `git pull` before starting a session.
- Cross-machine: still single-instance (one supervisor session worldwide on a given branch). Worktrees solve same-machine parallelism, not cross-machine.
- After "update memory", commit + push so other machines can pull.

## Multiple projects in parallel — git worktree workflow

`git worktree` lets you check out **multiple branches simultaneously** into different directories, all sharing one `.git`. This is how you run more than one project on the same machine without clobbering each other.

### Layout

```
~/ai-cosupervisor/                       ← main repo, parked on `main` (baseline). You rarely cd here.
~/ai-cosupervisor-paper-A/               ← worktree on `paper-A` branch
~/ai-cosupervisor-paper-B/               ← worktree on `paper-B` branch
~/ai-cosupervisor-<next>/                ← ...
```

Each worktree is a real, independent working directory. `cd` into one, run `claude`, and CLAUDE.md auto-loads with that branch's overlay.

### Daily commands

```bash
# list all worktrees and which branch each is on
git worktree list

# add a worktree for an existing branch
cd ~/ai-cosupervisor
git worktree add ../ai-cosupervisor-paper-A paper-A

# add a worktree AND create a new branch off main (new project)
cd ~/ai-cosupervisor
git worktree add -b paper-B ../ai-cosupervisor-paper-B main
# then cd into the new worktree and follow "Starting a new project" above (6 steps)

# remove a worktree (does NOT delete the branch)
git worktree remove ../ai-cosupervisor-paper-A

# delete the branch too, only when the project is truly archived
git branch -d paper-A
```

### Concurrency rules with worktrees

1. **One supervisor Claude session per worktree** at a time. Two Claudes editing the same `decisions.md` on the same branch will still race.
2. **Different worktrees can run in parallel** — they're on different branches, so no file-level conflict.
3. **Cross-machine still single-instance per branch.** Worktrees only solve same-machine parallelism. If you have `paper-A` open on Machine 1, do NOT also open `paper-A` on Machine 2.
4. **Push from each worktree as you go.** `git push` works from any worktree; the shared `.git` tracks all branches.

### Recommended setup on a fresh machine

```bash
git clone <your-fork-remote> ~/ai-cosupervisor
cd ~/ai-cosupervisor
# main repo stays on `main` (baseline) — used as a hub, not for actual work
# create one worktree per active project:
git worktree add ../ai-cosupervisor-paper-A paper-A
# (repeat for any other branch you're actively working on)
```

When you finish a project (paper submitted, dataset released):

```bash
git worktree remove ../ai-cosupervisor-<project>
# leave the branch alive on the remote as an archive, or delete it
```

## Paper Sprint Toolbox (lives in each project's rules-overlay.md)

Each project branch's `rules-overlay.md` contains a Paper Sprint Toolbox table mapping the paper's phases (drafting → claim audit → adversarial review → notation check → statistical validation → LaTeX debug → editorial pass → submission) to specific skills/agents the supervisor proactively invokes. The student does **not** have to remember tool names — supervisor calls them.

Examples of skills/agents commonly invoked (assuming you have the corresponding Claude Code plugins installed):

- `research-paper-writing` skill — ML/CV/NLP writing skill
- `academic` plugin — paper writing skills (intro, abstract, references, exp, discussion, review, OpenReview submission)
- `research-agents` plugin — `devils-advocate`, `claim-auditor`, `proof-auditor`, `latex-debugger`, `statistical-validator`, `notation-consistency-checker`, `counterexample-searcher`, …
- `editorial` plugin — writing quality scoring, diagnosis, register translation
- `formatting` plugin — LaTeX consistency, TikZ

Adapt this list to whichever skills/plugins you have available.
