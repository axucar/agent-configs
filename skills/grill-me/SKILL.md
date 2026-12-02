---
name: grill-me
description: Interview the user relentlessly about a plan or design until reaching shared understanding, resolving each branch of the decision tree. Use when user wants to stress-test a plan, get grilled on their design, or mentions "grill me".
license: MIT
tags: planning, design, review
allowed-tools: AskUserQuestion, Read, Grep, Glob, Bash(git log*), Bash(git diff*)
---

Interview me relentlessly about every aspect of this plan until
we reach a shared understanding. Walk down each branch of the design
tree resolving dependencies between decisions one by one.

If a question can be answered by exploring the codebase, explore
the codebase instead.

For each question, provide your recommended answer.

## Interview Style
- Ask questions **one at a time** (sequential, not batched)
- This creates a clean interview-style UI flow where each decision is resolved before moving to the next
- Include your recommendation and reasoning in the question description
- Only batch multiple questions when they are truly independent and won't affect each other's answers
