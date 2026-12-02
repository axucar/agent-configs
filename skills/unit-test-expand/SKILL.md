---
name: unit-test-expand
description: Coverage-driven test expansion using pytest --cov to target specific uncovered lines
tags: testing, coverage, pytest, python
allowed-tools: Bash(pytest:*), Bash(python:*), Read, Edit, Write, Grep, Glob
---

# Expand Unit Tests

Coverage-driven test expansion for Python/pytest. Targets specific uncovered lines rather than guessing.

## 1. Measure

Run `pytest --cov=<module> --cov-report=term-missing` on the target module. Record the current coverage percentage and the specific missing line ranges.

If no target module is obvious from the user's request, infer it from recent git changes or ask.

## 2. Target

Read the source files at the uncovered lines from step 1. Prioritize:
- Uncovered branches with real consequences (error handling, data mutation, external calls)
- Uncovered lines that are part of public API

Skip trivial uncovered lines (logging, repr, pass-through properties) unless coverage is already high (>90%).

## 3. Write

Add tests to existing test files. Follow the existing patterns exactly.

Prefer:
- `@pytest.mark.parametrize` for boundary/multi-value coverage over duplicate test functions
- `monkeypatch` over `mock.patch`
- Fixtures from `conftest.py` when they exist

## 4. Verify

Run `pytest --cov=<module> --cov-report=term-missing` again. Report before/after coverage and which previously-missing lines are now covered.
