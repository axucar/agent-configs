---
name: push-branch
description: Stage, commit, and push a feature branch with pre-push safety scanning. Refuses to operate on main/master.
tags: git, commit, push, safety
allowed-tools: Bash(git add:*), Bash(git status:*), Bash(git commit:*), Bash(git push), Bash(git push -u origin *), Bash(git push --force-with-lease), Bash(git diff:*), Bash(git log:*), Bash(git branch:*), Bash(git pull --rebase), AskUserQuestion, Grep
---

# Push Branch

One-shot commit and push for feature branches, with an enforced safety scan before anything is staged.

**This skill refuses to operate on main or master. If the current branch is main or master, stop immediately and tell the user to create a feature branch first. Do not offer to continue.**

Staging, the commit message, and the push follow the harness's usual conventions (fallback in step 2). This skill adds a structured pre-flight check that catches things the defaults don't.

## 1. Pre-flight Safety Scan

Run these checks BEFORE staging anything. If any check fails, report the findings and stop.

### Branch gate

Run `git branch --show-current`. If the result is `main` or `master`, **stop immediately**. Tell the user to create a feature branch. Do not proceed to any other step.

### Blocked file scan

Run `git add -A --dry-run` to get the list of files that would be staged. Reject any matching:

- Secrets: `.env*`, `*.key`, `*.pem`, `credentials.json`, `secrets.yaml`, `id_rsa`, `*.p12`, `*.pfx`, `*.cer`
- Wallet/key stores: `*.keystore`, `*.jks`, `*.wallet`, `wallet.json`
- Large files: >10MB without Git LFS
- Build artifacts: `node_modules/`, `dist/`, `build/`, `__pycache__/`, `*.pyc`, `.venv/`
- Temp files: `.DS_Store`, `thumbs.db`, `*.swp`, `*.tmp`
- Local handoff notes: `HANDOFF.md`, `HANDOFF.md.done`

If blocked files are found, list them and ask the user whether to skip them and continue or abort entirely.

### Secret content scan

Search all modified/added files for the patterns below. If ANY match is found, report the file, line, and matched pattern. Hard stop — do not ask to continue.

**API key prefixes:**
- AWS: `AKIA`, `ASIA` (access key IDs)
- Stripe: `sk_live_`, `sk_test_`, `pk_live_`
- OpenAI: `sk-proj-`
- GitHub: `ghp_`, `gho_`, `github_pat_`
- GitLab: `glpat-`
- Slack: `xox[bpras]-`

**Key/credential assignments:**
- Any `*_API_KEY=`, `*_SECRET=`, `*_SECRET_KEY=`, `*_TOKEN=`, `*_PASSWORD=` where the value is not a placeholder (`your-api-key`, `xxx`, `placeholder`, `<your-key>`, `${VAR}`, empty)

**Private key material:**
- PEM headers: `-----BEGIN (RSA |EC |DSA |OPENSSH |)PRIVATE KEY-----`
- Hex private keys: 64-character hex strings preceded by `0x` or assigned to a variable containing `private`, `secret`, or `key`
- Mnemonic seed phrases: 12+ words matching BIP-39 word patterns (e.g., `abandon ability able ...`) on a single line

**AWS-specific:**
- 40-character base64 strings assigned to `AWS_SECRET_ACCESS_KEY`, `aws_secret_access_key`, or `SecretAccessKey`

### Merge conflicts

If `git status` shows unmerged paths, report them and stop.

## 2. Execute

If all checks pass, present a one-line summary of what will be staged (file count, insertions/deletions, branch) and ask the user for approval before continuing.

Then stage, commit, and push using the harness's usual conventions; do not override its commit message format or staging preferences. If it has none: stage the reviewed files, commit with a concise message summarizing the diff, and run `git push -u origin <branch>`.

## Hard constraints

- `git push --force-with-lease` and `git pull --rebase` are allowed on feature branches. Ask before using either.
- NEVER use `git push --force` or `git push -f` (bare force). Only `--force-with-lease`.
- NEVER amend a previous commit. Always create a new commit.
- NEVER operate on main or master. This is the first check and is non-negotiable.
