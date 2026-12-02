# Claude Code adapter

`skills/` holds Claude-only skills. Shared skills live in the repository's top-level `skills/`.

## Install

```bash
adapters/claude/install.sh
```

Links into `CLAUDE_CONFIG_DIR` (default `~/.claude`):

- `CLAUDE.md` → `instructions/global.md`
- `skills/<name>` → each shared skill and each skill in `adapters/claude/skills/`

`skills/` must be a real directory, so skills installed by other tools can sit beside these links. The script is safe to rerun: it updates and removes only symlinks that point into this repository, and reports anything else in the way as a conflict.

Options: `--dry-run` prints the changes without making them; `--uninstall` removes every link the script owns.
