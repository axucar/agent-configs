# Repository rules

- These rules govern this repository only; do not install this file as global instructions.
- Keep this file brief: lasting rules only, no plans or examples.
- Shared skills live in `skills/<name>/SKILL.md`; frontmatter `name` matches `<name>`, and bundled files use relative paths.
- Shared skill instructions contain no harness tool names, invocation syntax, model IDs, or storage paths. Harness-specific frontmatter such as `allowed-tools` is allowed as metadata other harnesses ignore; a skill must still work without it.
- Harness settings, hooks, and harness-only skills live in `adapters/<harness>/`.
- Shared personal guidance lives in `instructions/` and is linked into each harness's global instructions file.
- One source per artifact. Installs link to it; required copies are generated, marked as generated, and rebuilt by a documented command, never hand-edited.
- Each harness should discover each skill only once.
- Install tooling is safe to rerun, detects conflicts, and removes only what it owns.
- Project-specific instructions and durable progress belong in that project's repository, not here and not in provider-private memory. Session handoff notes such as `HANDOFF.md` stay in the project's working tree and are never committed.
- Imported skills keep their upstream license. An `UPSTREAM.md` with source URL, commit, and local changes is optional.
- No secrets, tokens, session caches, or machine-specific paths in Git.
- If a request conflicts with these rules, explain the conflict and propose an amendment; don't work around it.
