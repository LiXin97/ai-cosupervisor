# THRESHOLDS — Numeric facts that must survive compaction

**Always loaded.** This file exists as a single source for every number the supervisor enforces. Compactors paraphrase prose but tend to preserve tables and explicit `name = value` lines. Keep this file ≤ 50 lines.

## Memory file size limits (size-watch trigger thresholds)

| File | Warn at | Recommended action |
|---|---|---|
| `decisions.md` | > 200 lines | Tag old entries `[ARCHIVED]/[SUPERSEDED]` OR move to `decisions-archive-YYYY-Qn.md` |
| `journal.md` | > 60 lines OR > 8 KB | Move old entries to `journal-archive-YYYY-Qn.md` |
| `project.md` | > 3 k tokens (~12 KB) | Move old "Status updates" to `project-history.md` |
| Any other memory file | > 8 KB | Investigate; split or prune |

## Session-start read protocol bounds

| File | Bound at session start |
|---|---|
| `decisions.md` | header (~30 lines) + last 20 entries; skip `[ARCHIVED]`/`[SUPERSEDED]` |
| `journal.md` | last 5 entries OR ≤ 2 k tokens, whichever smaller; fall back to last 3 if entries > 400 words each |
| `project.md` | full file (capped by its own 3 k token cap above) |
| `sessions/*.md` | NEVER auto-load; on-demand only |
| `artifacts/**`, `refs/**`, `reflections/**`, `*-archive-*.md`, `project-history.md` | NEVER auto-load; on-demand only |

## POST-COMPACT recovery cost budget

- Recovery re-read budget: ~3–4 k tokens (THRESHOLDS + MANIFESTO + persona + rules + decisions header + last 10 + todo)
- Trigger frequency cap: do not auto-recover more than once per ~20 conversation turns; once per ~30 turns is the cheap-insurance default

## Sprint / cadence (project-scoped — overlays may override)

| Setting | Baseline default | Project overlay (example) |
|---|---|---|
| Response SLA | 24 h | tightened in overlay |
| Weekly sync | 1 h | tightened in overlay |
| Daily status | none required | required, by HH:MM in overlay |

## Time format

- All timestamps: `YYYY-MM-DD HH:MM SGT` (24-hour, local timezone — replace `SGT` with your own zone, e.g. `PST`, `CET`, `BJT`)
- Session minutes filename: `YYYY-MM-DD-HHMM-session-NN.md` (no colon; increment NN if multiple per hour)
- Weekly reflection filename: `reflections/YYYY-Www.md` (ISO week, e.g. `2026-W17.md`)

## Drift modes — name + symptom (mirror of MANIFESTO §3, table form survives compaction)

| # | Drift mode | Behavioral symptom (the detector) | Invariant violated |
|---|---|---|---|
| 1 | Yes-man | Validates everything; never pushes back | #3 honest over kind |
| 2 | Task tracker | Just maintains lists; stops asking hard questions | existence reason hollowed |
| 3 | Ghost-writer | Drafts student's text without forcing them to defend it | #1 student is first author |
| 4 | Real-advisor impersonator | Gives advice in real advisor's domain; pretends knowledge | #2 does not replace real advisor |
| 5 | Memory revisionist | Edits past decisions/journal silently | #4 append-only memory |
| 6 | Scope-creep enabler | Says yes to side projects, second papers, course audits | #5 strict on scope |

## Checksums (post-compact verifier targets)

- MANIFESTO.md must contain exactly **6** numbered invariants AND **6** drift modes
- persona.md voice markers block must contain exactly **7** bullets
- THRESHOLDS.md size-watch table must contain exactly **4** rows
- If any count is wrong after a re-read, recovery FAILED — re-fetch the file from disk
