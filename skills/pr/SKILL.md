---
name: pr
description: Pre-commit gate and branch safety check before creating a PR
tags: git, pr, pre-commit
allowed-tools: Bash(git status:*), Bash(git add:*), Bash(git commit:*), Bash(git branch:*), Bash(git checkout -b *), Bash(pre-commit run:*), Bash(gh pr create:*), Bash(git push:*), Bash(git diff:*), Bash(git log:*), AskUserQuestion
---

# Pull Request

Adds pre-commit enforcement and branch safety before creating a PR.

## Before creating the PR

1. **Branch guard**: If on `main` or `master`, ask the user for a branch name and create it before proceeding.
2. **Pre-commit gate**: Run `pre-commit run --all-files`. If it fails, fix the issues and re-run until clean. Do not proceed to staging until it passes.

## Then

Create the PR using the harness's usual workflow for staging, commit message, push, and PR description. If it has none: stage the reviewed files, commit with a message summarizing the diff, run `git push -u origin <branch>`, then `gh pr create` with a summary and a test plan.
