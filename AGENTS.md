# Repository rules

- Keep this file brief: lasting rules only, no plans or examples.
- Shared skills live in `skills/<name>/SKILL.md` and stay provider-neutral.
- Harness-specific configuration lives in `adapters/<harness>/`.
- Maintain one source per artifact. Harnesses reference it; required copies are generated, never edited independently.
- Keep project-specific instructions and durable progress in the project, not provider-private storage.
- Preserve upstream licenses and record source versions for imported skills.
- Keep secrets and machine-local configuration out of Git.
