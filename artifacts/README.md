# Artifacts — shared working files for the active project

This folder holds concrete working artifacts (run logs, drafts, figures, registries) for whichever project is on the current branch.

> **Empty on `main` (baseline).** Populated on each project branch with the artifacts that paper needs.

## Conventional structure (set up when the project branch starts)

- `experiment-runs.md` — **MANDATORY** run registry. Every paper-bound run gets a row. If a number appears in the paper, it must trace back to a run_id here.
- `api-spend.md` — API cost tracker. Updated per-run; weekly burn check (cadence set in `rules-overlay.md`).
- `drafts/` — paper drafts in progress (e.g., `intro-v1.md`, `paper-v1.tex`)
- `figures/` — plots, diagrams; provenance logged in `experiment-runs.md` "Derived artifacts map"
- `<project-specific>/` — e.g., `dsl-spec/`, `preliminary-results/`, `theorems/`, depending on the paper

## Conventions

- Always version-stamp (v1, v2, v3); never overwrite
- File timestamp prefix `YYYY-MM-DD-HHMM-` (no colon)
- Student drops raw data; supervisor and student both edit drafts
