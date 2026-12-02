# Canonical agent configuration repository

## Purpose

Maintain one provider-neutral source of truth for reusable agent configuration.
Models and harnesses should be replaceable without rewriting shared workflows or
moving project knowledge into a provider's private storage.

This file governs maintenance of this repository. It is not a global instruction
file to install into every project or harness.

## Invariants

1. **One authoritative source per artifact.** Shared skills live in
   `skills/<name>/`. Edit them here, never in an installed copy. Harness discovery
   paths are installation destinations, not competing sources of truth.
2. **Portable behavior belongs in shared content.** Shared skills use the common
   `SKILL.md` format, with `name` and `description` metadata. Keep provider-specific
   tool names, invocation syntax, model identifiers, configuration fields, and
   storage paths out of shared instructions. Use relative paths for bundled
   resources and document any runtime dependencies.
3. **Harness differences stay in adapters.** Store harness settings, hooks,
   permissions, discovery configuration, and exclusive skills under
   `adapters/<harness>/`. An adapter may reference or mechanically package shared
   content; it must not maintain a second handwritten version of that content.
   Add model-specific guidance only for a demonstrated, documented need.
4. **Scope determines ownership.** Reusable personal skills belong here.
   Project-specific instructions, skills, plans, and handoffs belong in their
   project repositories. Shared personal guidance belongs in `instructions/`;
   it must not be confused with this repository's own maintenance rules.
5. **Durable state remains portable.** Save progress needed across harnesses in
   explicit project files. Do not make a workflow depend on provider-private
   memory or chat history. Sharing a skill does not transfer conversation state.
6. **Installation is reproducible.** Prefer documented discovery paths or
   per-skill directory symlinks to the canonical source. If a harness requires
   copies or transformed files, generate them deterministically, mark them as
   generated, and document regeneration. Never hand-edit generated artifacts.
7. **Each harness discovers a skill once.** Avoid duplicate installation through
   multiple roots, plugins, or adapters. Do not rely on undocumented precedence
   to choose between divergent versions of the same skill.
8. **Third-party provenance survives.** Preserve required licenses and notices.
   Record the upstream URL, exact source commit or version, and intentional local
   changes in `UPSTREAM.md` beside each vendored skill. Review upstream updates
   before adopting them; do not silently track a moving branch.
9. **Local state stays local.** Do not commit credentials, tokens, session caches,
   or machine-specific installation paths. Adapter templates may declare inputs
   whose values are supplied during local installation.

## Intended layout

```text
skills/<name>/          # Canonical portable skill and bundled resources
instructions/          # Reusable personal guidance
adapters/<harness>/     # Harness-specific configuration and integration
```

Create directories and tooling only when needed. Before adding another artifact
type, document its scope, authoritative location, and how harnesses consume it.
Do not introduce a universal configuration schema merely to hide genuine harness
differences.

## Change and migration checks

- Identify the artifact's owner and scope before editing; keep changes surgical.
- Verify current official discovery and configuration behavior before changing an
  adapter. Record compatibility assumptions alongside the adapter.
- Compare existing copies before migration and preserve intentional differences.
  Do not overwrite unrelated, system-managed, or plugin-managed artifacts.
- Installation tooling must detect conflicting destinations, be safe to rerun,
  and remove only artifacts it owns.
- Run the repository's test suite when one exists. For installation changes,
  verify link or manifest targets and skill discovery in each affected harness;
  distinguish filesystem checks from actual harness verification.
- For shared behavior changes, check representative invocations in the affected
  harnesses. Report anything not tested; do not equate format compatibility with
  identical model behavior.
- Report what changed, validation performed, and blockers concisely.

## First reference case: socratic-tutor

Keep the canonical Jane Street skill at `skills/socratic-tutor/SKILL.md`, with its
license and `UPSTREAM.md`. Start with upstream behavior unchanged. Each harness
should discover that same directory through its supported integration mechanism.
Save tutoring progress in an explicit project file when continuity is needed.

## Changing these rules

If a requested change conflicts with an invariant, explain the conflict and
propose an explicit amendment. Do not silently work around the rule or label a
duplicate source as an adapter. User instructions take precedence; reflect any
authorized architectural change in this file so the repository remains coherent.
