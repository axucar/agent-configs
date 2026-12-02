---
name: handoff
description: Save session state to HANDOFF.md in the project so the next session can pick up exactly where you left off. Use before clearing or ending a session with unfinished work, or when context is getting long and you want to reset without losing fidelity. The template is embedded below — fill in every section honestly.
tags: context, handoff, reset, planning
allowed-tools: Read, Write, Edit
---

Write the current session's handoff state to the project's `HANDOFF.md` so the next session can resume without losing fidelity, in any harness.

## Where to write

Target path: `HANDOFF.md` at the project root (the repository root, or the working directory if there is no repository).

Do not write it to harness-private memory or settings directories.

## What to write

Use this 5-section template. Every section gets real content. Blank sections defeat the purpose — the template is a forcing function for the things you'd otherwise forget to capture.

```markdown
# Handoff — <YYYY-MM-DD HH:MM>

## Goal

One sentence. What are we trying to accomplish overall? Not the immediate next step — the destination.

## State

Bullets. What's done, what's half-done, what's broken. Include anything we tried that didn't work and why, so the next session doesn't repeat the attempt. Be brutally honest about failures.

## Next action

One paragraph. The very next thing the next session should do — the next keystroke, not the roadmap. Be specific about files, functions, or commands.

## Load-bearing assumptions

Bullets. Decisions we made or facts we verified that aren't obvious from reading the code. If the next session doesn't know these, it will re-investigate or make the wrong call.

## Files touched

Bullets. Paths modified this session, with one word on what changed in each. Format: `path/to/file.py — modified: short description`.
```

## After writing

Make sure the next session will find it: if the project's agent instruction file (for example `AGENTS.md`) does not already say so, ask the user whether to add this line to it:

```
- If `HANDOFF.md` exists at the project root, read it before starting work.
```

Do not commit `HANDOFF.md` unless the user asks. To keep it out of commits without changing the repository, suggest adding `HANDOFF.md*` to `.git/info/exclude`.

## Guidance

- Write what's actually true, not what's aspirational. If we gave up on an approach, say so in State.
- Don't pad. If a section is legitimately short ("Load-bearing assumptions: none — trivial task"), that's fine. Never leave it blank.
- Overwrite any existing `HANDOFF.md` — there's only ever one active handoff per project.
- When the user says the handoff's work is done, rename the file to `HANDOFF.md.done` or delete it.
- After writing, confirm the file path to the user so they can reset the session with confidence.
