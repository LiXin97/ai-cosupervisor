# ai-cosupervisor

A persistent, opinionated **AI co-supervisor** for PhD students, built as a Claude Code workspace. It is a stateful coaching layer for the gap your real advisor doesn't cover (e.g., a frontier-AI / alignment / industry-track concern when your real advisor is in a different subfield).

This repo is a **template**. It ships with a fully designed memory system (manifesto / persona / rules / decisions log / per-session minutes / weekly reflections) and a worked example using a fictional student. Fork it, replace `student.md` and `portfolio.md` with your own profile, and start working.

---

## Why this exists

Three alternatives are usually rejected when adopting this:

- **Plain LLM prompt every session** — no memory, no continuity, every session re-explains context, drifts to generic advice.
- **Ask your real advisor for everything** — outside their expertise for some questions; wastes their time and produces low-signal advice.
- **Find a human mentor in the gap area** — often does not exist accessibly, or not at session-level cadence.

This system fills the gap none of the above covers: a **persistent, stateful, opinionated co-mentor** for the specific career arc you're aiming at, shaped by your specific trajectory.

It is **not** a replacement for your real advisor. The MANIFESTO has six invariants — invariant #2 explicitly forbids the supervisor from impersonating your real advisor.

---

## What you get

- **Layered identity.** `MANIFESTO.md` (invariants) > `persona.md` (voice) > `rules.md` (behavior) > project-scoped overlays.
- **Append-only decision log.** `decisions.md` records binding decisions; never silently rewritten.
- **Per-session minutes.** `sessions/YYYY-MM-DD-HHMM-session-NN.md` written on every "update memory" trigger.
- **Branch-per-project workflow.** `main` is the Chief supervisor (portfolio-level triage); each paper lives on its own branch with a project-specific persona overlay and sprint rules.
- **Auto-loading via Claude Code.** `CLAUDE.md` boots silently when you `cd` into the repo and run `claude`.
- **Post-compaction recovery.** When Claude Code auto-compacts the conversation, the supervisor re-anchors via checksums on MANIFESTO / persona / THRESHOLDS so the voice doesn't drift into generic-assistant mush.
- **Progressive disclosure.** Bounded session-start reads (~8k tokens) regardless of how big `decisions.md` / `journal.md` grow.

---

## Quick start

**Requirements:** [Claude Code](https://docs.anthropic.com/claude-code) installed.

```bash
# fork this repo on GitHub, then:
git clone https://github.com/<you>/ai-cosupervisor ~/ai-cosupervisor
cd ~/ai-cosupervisor

# (1) replace student.md with your own profile
$EDITOR student.md

# (2) replace portfolio.md with your own active projects (or leave the fictional example)
$EDITOR portfolio.md

# (3) launch — CLAUDE.md auto-loads
claude
```

The supervisor will boot silently, internalize your profile, and greet you with a standup-style reorientation.

To start your first project sprint:

```
kickoff paper-A
```

inside the Claude Code session. The supervisor runs a structured scope-elicitation interview, scaffolds a new branch + worktree at `../ai-cosupervisor-paper-A/`, fills in templates, and hands off to the project-lead persona.

See `BRANCHES.md` for the multi-project / multi-branch workflow.

---

## Files

**Core memory (flat files):**

- `CLAUDE.md` — auto-loaded by Claude Code; boots persona + reads all below silently
- `LOAD.md` — fallback manual bootstrap (when cwd is not this folder)
- `MANIFESTO.md` — invariants (highest layer; 6 invariants, 6 drift modes, with verifier checksums)
- `THRESHOLDS.md` — numeric facts that survive compaction (size limits, time formats, recovery budget)
- `persona.md` — supervisor voice & values (baseline)
- `persona-overlay.md` — project-specific persona adjustments (project branches only)
- `student.md` — student profile (replace with your own)
- `project.md` — current active project state (template on `main`, filled in on project branches)
- `portfolio.md` — Chief-level cross-project view (`main` only)
- `rules.md` — non-negotiable working rules (baseline)
- `rules-overlay.md` — project-specific tightenings + Paper Sprint Toolbox (project branches only)
- `decisions.md` — binding decisions log (append-only)
- `journal.md` — condensed per-session log (append-only)
- `todo.md` — live action items (rewritten each session)
- `BRANCHES.md` — branch-per-project workflow

**Folders:**

- `sessions/` — detailed per-session minutes (one file per session, 300–1000 words)
- `artifacts/` — shared working files: run registry, spend tracker, drafts, figures
- `refs/` — related work notes and citation list
- `reflections/` — weekly reflections (`YYYY-Www.md`, ISO week)
- `scripts/` — `new-project.sh` to scaffold a new project branch + worktree

---

## How a session looks

You: `cd ~/ai-cosupervisor && claude`

Supervisor (silently): reads MANIFESTO, THRESHOLDS, persona, student, project, rules, decisions (last 20 entries), journal (last 5), todo. Then opens with a standup:

> Picking up from 2026-04-25 22:14, ~2 days ago. Branch: `paper-A`. Day 9 of 17-day sprint, ends 2026-05-07 19:59.
>
> **Todo roll-call:**
> - (overdue) commit ablation v3 — was due 2026-04-26. Status?
> - (today) draft Method §3.2 — on track?
> ...
>
> **Risk scan:** 9 days to abstract deadline; daily status missed yesterday — flagging rule violation.
>
> **Supervisor side:** Related Work draft v2 ready in `artifacts/drafts/related-work-v2.md` for your review.

Then it answers whatever you actually asked. At end of session you say `update memory` and it appends to `decisions.md` + `journal.md`, writes a session-minutes file, rewrites `todo.md`.

---

## Customizing the persona

The shipped persona is "industry-turned-academic, frontier-AI gap, strict but not cruel." That's one stance. Other stances that have worked:

- **Theory-paper supervisor** — proof-discipline emphasis, rejects hand-wavy claims
- **Benchmark-paper supervisor** — reviewer-first, 3-tier framing discipline
- **Internship-deliverable supervisor** — ship-date emphasis, scope-cut bias
- **Quals-prep supervisor** — Socratic, won't give answers, only force defenses

Edit `persona.md` to change the baseline. Use `persona-overlay.md` on a project branch to override per-paper. Persona overlays may override **any** field except the MANIFESTO invariants — those are the floor.

---

## Acknowledgments

This template is an extracted, anonymized version of a working supervisor system used by a real PhD student. Fictional content (`student.md`, `portfolio.md`) is illustrative only. Architectural patterns (layered persona, append-only decisions, post-compact recovery, progressive disclosure, branch-per-project) generalize.

---

## License

MIT — see `LICENSE`.
