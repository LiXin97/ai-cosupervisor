# Portfolio — Active projects *(fictional example, baseline `main`)*

**last-reviewed:** 2026-04-28
**Owner:** Chief supervisor (on `main` branch)

Source of truth for "what projects exist" at the Chief level. Per-project technical state lives on each project branch (not here). Chief reads this to triage across projects; project leads never need to read this — they only see their own branch.

> ⚠️ **This is a worked example.** When you fork this repo and start your own projects, replace the entries below with your real project blocks. The structure (Active / Parking lot / Recently archived / Cross-project scheduling notes) is the part worth keeping.

**Update protocol:** project-lead does NOT auto-push at every "update memory". It pushes ONLY when its session changed: (a) deadline, (b) blocker requiring Chief arbitration, (c) venue, or (d) status (active ↔ paused ↔ archived). Chief pulls per-project state on demand at review time. This file is Chief's own working notebook — cross-project scheduling notes, parking lot, archived — not a per-session aggregation cache. Chief updates `last-reviewed` on every portfolio review.

---

## Active

### paper-A (example)
- **venue:** Conference X 2026 main track
- **next hard deadline:** YYYY-MM-DD HH:MM TZ (abstract); YYYY-MM-DD HH:MM TZ (full paper)
- **status:** scope locked YYYY-MM-DD; sprint window N days
- **branch:** `paper-A`
- **Chief-relevant blocker:** none currently

### paper-B (example)
- **venue:** Conference Y 2026 D&B track
- **next hard deadline:** YYYY-MM-DD HH:MM TZ
- **status:** scope locked, awaiting project-lead kickoff session
- **branch:** `paper-B`
- **Chief-relevant blocker:** GPU availability shared with paper-A in week of YYYY-MM-DD — triage at portfolio review

---

## Parking lot (paused projects)

*(none yet)*

---

## Recently archived

*(none yet — on completion, move the project block here with outcome + date)*

---

## Cross-project scheduling notes

Chief writes notes here about deadline collisions, resource conflicts, and narrative arc across the portfolio. Examples:
- "paper-A experiments and paper-B rebuttal both need GPUs YYYY-MM-DD to YYYY-MM-DD — triage required"
- "For frontier-lab application Nov 2026: paper-A and paper-B are the two primary CV signals — at least one must ship"

### YYYY-MM-DD HH:MM TZ — example scheduling note

- Deadline collision detected between paper-A (Conference X full paper) and paper-B (Conference Y abstract). Both fall in same week.
- Mitigation: paper-A submission goes through ≥ 24h pre-deadline; paper-B abstract handled in daytime hours of the prior day. No same-day double-submit.
- Resource impact: GPU box shared. paper-A holds during sprint window; paper-B uses CPU-bound experiments during the same window.
- Hiring-application impact: if both ship, portfolio gains two flagship entries for the Nov 2026 application cycle.
