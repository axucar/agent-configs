---
name: commit
allowed-tools: Bash(git add:*), Bash(git status:*), Bash(git commit:*), Bash(git diff:*)
argument-hint: [message]
description: Quick commit with optional message argument
---

## Context

- Current git status: !`git status`
- Current git diff: !`git diff HEAD`
- Current branch: !`git branch --show-current`
- Recent commits: !`git log --oneline -5`

## Your task

Create a single git commit using the context above.

If a message was provided, use it: $ARGUMENTS

Otherwise, follow the system's default commit behavior — it handles message format, Co-Authored-By, and staging.
