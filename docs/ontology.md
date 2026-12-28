# Template Repository Ontology

Coverage: installation, inherited instructions, project maps, agent artifacts, template migrations, and template validation were verified on 2026-12-12. Shared instructions, installation, and artifact planning were reviewed again on 2026-12-14. Postsuccess records and the entries they affect were verified on 2026-12-28. This repository contains documentation and POSIX-shell validation, with no application. Optional preset internals and postmortem internals remain unmapped.

This map describes this repository, not a target installation. Do not copy it as another project's ontology. Follow the [ontology guide](ontology-guide.md) to derive that project's map. Root instructions and current contracts remain authoritative.

## Shared instructions

- Meaning: the versioned operating rules inherited by projects and directory-specific instructions.
- Aliases: "base agent instructions" in [the install guide](../README.md); `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md` identify the shared root content through compatibility symlinks.
- Entry points: [root instructions](../AGENTS.md), sections `1. Before starting`, `2. Implementation scope`, and `3. Files and instruction hierarchy`; [documentation instructions](AGENTS.md) for the child scope.
- Contracts and tests: [root instructions](../AGENTS.md), sections `0. Non-negotiables`, `4. Verification`, `6. Git and session hygiene` (retry limit and unattended-run blockers), `Delegated runs`, `8. When to ask`, `9. Durable learning`, and `10. Project context`; [validator](../scripts/validate-template.sh) functions `check_symlink` and `version_value`.
- Relationships: consumes Template migrations; produces Project maps.
- ownership: unknown.
- Verified on 2026-12-28.

## Installation

- Meaning: the documented process for installing shared rules while preserving the target project's content and context.
- Aliases: "Install Instructions for New Projects" and "Updating Existing Installations" in [the install guide](../README.md).
- Entry points: [install guide](../README.md), sections `Install Instructions for New Projects` and `Updating Existing Installations`.
- Contracts and tests: destination preflight and section 10 customization in the install guide; [migration preflight](template-migrations.md). The validator checks guide/rule references; no automated end-to-end installer exists.
- Relationships: consumes Shared instructions; consumes Template migrations; produces Project maps.
- ownership: unknown.
- Verified on 2026-12-28.

## Project maps

- Meaning: maintained project documentation connecting concepts to source and, where a UI exists, element kinds to canonical implementations and checks.
- Aliases: "Project ontology and navigation" and "Design system and UI consistency" in [root instructions](../AGENTS.md).
- Entry points: [ontology guide](ontology-guide.md), sections `Bootstrap` and `Entry schema`; [design-system guide](design-system-guide.md), sections `Detect and bootstrap` and `Project document schema`; this map is the repository's ontology.
- Contracts and tests: the guides' maintenance and verification loops; [validator](../scripts/validate-template.sh) checks supporting documents and their local link targets. UI inventory, write-contract, and browser tests do not apply here because this repository has no UI; no design-system map is needed here.
- Relationships: depends on Shared instructions; consumes Template validation.
- ownership: unknown.
- Verified on 2026-12-12.

## Agent work artifacts

- Meaning: status-prefixed plans and work records kept separate from current project documentation.
- Aliases: "agent-created work artifacts" and "agent work artifacts" in [documentation instructions](AGENTS.md).
- Entry points: [documentation instructions](AGENTS.md), sections `Plan Requirements`, `Directory Rules`, `File Naming`, `Required Header`, and `Source Of Truth`.
- Contracts and tests: [documentation instructions](AGENTS.md), sections `Maintenance Rules` and `Doc Review Criteria`; [validator](../scripts/validate-template.sh) checks the `docs/agents/` namespace. Ontology/design-system maps and their guides are outside the artifact schema.
- Relationships: depends on Shared instructions; consumes Template validation.
- ownership: unknown.
- Verified on 2026-12-28.

## Postsuccess records

- Meaning: evidence-backed records of exceptional improvements or user-nominated successes, written as reusable patterns.
- Aliases: "postsuccess workflow" in [root instructions](../AGENTS.md); "successes" in [the install guide](../README.md); `WINXXX` record IDs in [postsuccess instructions](postsuccess/AGENTS.md).
- Entry points: [postsuccess instructions](postsuccess/AGENTS.md), sections `When to create a postsuccess`, `Required content`, and `Status`; [index and template](postsuccess/README.md), sections `Postsuccess List` and `Postsuccess Template`.
- Contracts and tests: [root instructions](../AGENTS.md), sections `9. Durable learning`; [validator](../scripts/validate-template.sh) checks required files, symlinks, delegation, and local links. Record contents are not validated automatically.
- Relationships: depends on Shared instructions; consumes Template validation.
- ownership: unknown.
- Verified on 2026-12-28.

## Template migrations

- Meaning: collision-safe upgrade instructions for changes beyond automatic root-only updates.
- Aliases: "template migration guide" in [the install guide](../README.md).
- Entry points: [migration guide](template-migrations.md), sections `Template Migrations`, `2026-12-12.1: Ontology and Design-System Guides`, `2026-12-28: Postsuccess Records`, and `2026-12-28.1: Understanding First and Delegated Runs`.
- Contracts and tests: preserve sections 10/11 and project-specific content; require approval for auxiliary-file replacements and layout changes. [Validator](../scripts/validate-template.sh) checks required migration entries.
- Relationships: depends on Shared instructions; consumes Template validation.
- ownership: unknown.
- Verified on 2026-12-28.

## Template validation

- Meaning: the repository's POSIX-shell check for required files, compatibility symlinks, versions, artifact paths, and documentation invariants.
- Aliases: "Test" command in [project context](../AGENTS.md); "Validation" in [the install guide](../README.md).
- Entry points: [validation script](../scripts/validate-template.sh), functions `require_file`, `version_value`, `check_symlink`, `check_local_links`, and `check_ontology_references`.
- Contracts and tests: checks that required files are tracked or staged, inspects the index and working tree, and runs `git diff --check` plus `git diff --cached --check`. It checks local link paths and the backtick lists of sections and functions following source links. Symbol meanings and relationships still require source review. No separate test runner or package manager exists.
- Relationships: consumes Shared instructions; consumes Project maps; consumes Template migrations.
- ownership: unknown.
- Verified on 2026-12-28.
