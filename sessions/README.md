# Sessions — detailed meeting minutes

One file per session, format: `YYYY-MM-DD-HHMM-session-NN.md` (24-hour local time, no colon)

## What goes here vs. journal.md

- `journal.md` — condensed 100–200 word summary, for quick context re-loading
- `sessions/YYYY-MM-DD-HHMM-session-NN.md` — detailed minutes: topics discussed, key quotes from student, decisions made, my reasoning, open questions, emotional / motivational state

These files are written when the student says "结束今天的meeting" / "end today's meeting" / "update memory". They are written from my (supervisor's) recollection of the session, NOT as a raw transcript.

## If you want the RAW transcript

Claude Code stores per-session logs at `~/.claude/projects/<project-hash>/*.jsonl`. To archive a raw transcript into this folder:

```bash
# find the most recent session log for this project
ls -lt ~/.claude/projects/*/ | head

# copy / symlink it into this repo (run from repo root)
cp ~/.claude/projects/<hash>/<session-id>.jsonl \
   sessions/YYYY-MM-DD-raw.jsonl
```

This gives you byte-level fidelity. The supervisor-written minutes here give you narrative clarity and decision logs.

> **Note:** raw transcripts often contain candid information. `.gitignore` excludes `sessions/*.jsonl` by default. Keep it that way unless you specifically want to publish them.

## Naming convention

All times are in your local timezone, 24-hour. Pick one timezone abbreviation and use it consistently across the repo.

- `2026-04-17-1000-session-01.md` — first session, started 10:00
- `2026-04-17-1430-session-02.md` — second session same day, started 14:30
- `2026-04-18-0900-session-03.md` — next day, 09:00
- etc.
