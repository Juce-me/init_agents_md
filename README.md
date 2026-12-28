# agents_md

Reusable starter for installing and maintaining a shared `AGENTS.md` instruction file across coding agents.

## Purpose

This project keeps a versioned base `AGENTS.md` template plus compatibility files for tools that read `CLAUDE.md` or `GEMINI.md`. It also includes inherited ontology and design-system rules, supporting guides, and lightweight workflows for agent work artifacts, postmortems, and postsuccess records.

## Install Instructions for New Projects

To install, copy-paste in your vibe-coding environment:

> Install <https://github.com/Juce-me/init_agents_md> into this project.
>
> Fetch <https://raw.githubusercontent.com/Juce-me/init_agents_md/main/AGENTS.md> and save it as `./AGENTS.md` at the project root. If `AGENTS.md` already exists, stop and show the diff before overwriting.
>
> Keep the `Template version:` line intact. Future agent sessions use it to check upstream automatically. Root-only instruction updates may be applied automatically; updates beyond the root file must follow the reviewed [template migration guide](https://raw.githubusercontent.com/Juce-me/init_agents_md/main/docs/template-migrations.md).
>
> Follow the model rule in root `AGENTS.md`. Skip this step if it excludes Superpowers for the current model. Otherwise, if the runtime supports Superpowers, install or enable Superpowers for this project on first start and verify that the `using-superpowers` skill can be invoked. If Superpowers is unavailable, record that limitation in the session and proceed with `AGENTS.md` as the fallback.
>
> Symlink `CLAUDE.md` and `GEMINI.md` to `AGENTS.md` so Claude Code and Gemini CLI read the same file. Use the right command for the OS:
>
> ```bash
> ln -s AGENTS.md CLAUDE.md
> ln -s AGENTS.md GEMINI.md
> ```
>
> If symlinks fail, fall back to copying the file. If `CLAUDE.md` or `GEMINI.md` already exist with content, do not overwrite them. Prepend `@AGENTS.md` as the first line and leave the rest intact.
>
> For every directory-specific `AGENTS.md` copied into a subfolder, create colocated `CLAUDE.md` and `GEMINI.md` symlinks to that local `AGENTS.md`.
> Before copying any auxiliary instruction or index file, or creating any nested symlink, inspect the destination. If it exists, stop and show the diff or symlink target; preserve project-specific content and never overwrite or replace it automatically.
>
> Open the new `AGENTS.md`, find section 10 (`Project context`), and replace the template repository's entries with only what can be verified in the target codebase:
>
> - Stack
> - Build, test, lint, and run commands from `package.json`, `pyproject.toml`, `Cargo.toml`, or `Makefile`
> - Source and test directory layout
> - Tracker and status flow, when the project uses an issue tracker: the tracker, what a work item and a change request are called, the status field and its columns mapped to lifecycle moments (claimed, in progress, in review, merged), who moves status and when, and tracker-specific traps worth recording. When there is no tracker, record that in one line.
>
> Leave anything that cannot be confirmed as `TODO`.
> Remove source-repository entries for files that were not installed, including `presets/`, `scripts/`, and optional documentation workflows.
>
> Fetch the reusable [ontology guide](https://raw.githubusercontent.com/Juce-me/init_agents_md/main/docs/ontology-guide.md) and [design-system guide](https://raw.githubusercontent.com/Juce-me/init_agents_md/main/docs/design-system-guide.md) into `docs/ontology-guide.md` and `docs/design-system-guide.md`. Preflight each destination and preserve existing content; show a diff and ask before replacing or merging a guide. These guides support the root rules; they do not require installing `docs/AGENTS.md` or a tool-specific skill.
>
> Follow root section 1 to derive the target project's ontology from local sources. Never copy this repository's map. For projects with UI, follow section 2 and the design-system guide to map the initial surface and establish its baseline with existing tooling. Ask before adding dependencies.
>
> Keep development and test artifacts inside the project: tests under `tests/`, disposable scratch work under `tmp/`, and command examples using repo-relative paths. Ensure `tmp/` is listed in `.gitignore` before using it.
>
> Do not add project learnings during installation. Preserve section 11 as shipped; add a learning only after a concrete correction in the target project.
>
> Only when root `AGENTS.md` permits Superpowers for the current model and the skills are active, use `writing-plans` for plan creation, then `subagent-driven-development` when the platform supports subagents or `executing-plans` for inline execution.
>
> Copy `docs/postmortem/README.md` into the project if it does not already exist. If the project already has a postmortem index, preserve it and merge in any missing conventions:
>
> - Review relevant postmortems before touching related code.
> - Copy `docs/postmortem/AGENTS.md` so agents have local postmortem-specific instructions.
> - Symlink `docs/postmortem/CLAUDE.md` and `docs/postmortem/GEMINI.md` to `docs/postmortem/AGENTS.md`.
> - Name new postmortems sequentially as `MRTXXX-short-title.md`.
> - Keep postmortems blameless, specific, verified, and action-oriented.
> - Update `docs/postmortem/README.md` whenever adding or renaming a postmortem.
> - Keep `README.md`, `AGENTS.md`, and `docs/postmortem/README.md` aligned when workflow or structure changes.
>
> If the project already records successes elsewhere, keep that location and its index authoritative, offer to merge in missing conventions there, record the location in the section 10 layout, and do not create `docs/postsuccess/`. Otherwise, copy `docs/postsuccess/README.md` and `docs/postsuccess/AGENTS.md` into the project if they do not already exist, then:
>
> - Reset the copied `Postsuccess List` to its single `TODO` row; never copy this repository's own records.
> - Symlink `docs/postsuccess/CLAUDE.md` and `docs/postsuccess/GEMINI.md` to `docs/postsuccess/AGENTS.md`.
> - Record successes the user nominates; propose exceptional measured improvements and wait for agreement.
> - Name new records sequentially as `WINXXX-short-title.md` and update `docs/postsuccess/README.md`.
> - Review relevant records before planning related improvements.
>
> Copy `docs/AGENTS.md` into the project if the team wants agents to keep work artifacts. Store real files under direct classification folders: `docs/agents/features/`, `docs/agents/prompts/`, `docs/agents/bugfixes/`, or `docs/agents/reviews/`. Name artifacts as `STATUS-summary.md` (or `STATUS-YYYY-MM-DD-summary.md` when the creation date carries meaning), where `STATUS` is one of `PLANNED`, `IN-PROGRESS`, `EXECUTED`, `OBSOLETE`. Set `Author` to the non-empty output of `git config user.name`; if it is unset, ask the user instead of inventing an identity. On completion, update the artifact status/outcome plus the implementation plan, `README.md`, and affected docs. Do not create empty placeholder directories.
>
> Symlink `docs/CLAUDE.md` and `docs/GEMINI.md` to `docs/AGENTS.md`.
>
> Check whether the project matches an optional preset. Currently available: `python-web-app` for Python back-ends with server-rendered templates or front-end assets. If it matches, ask before installing it. On yes, fetch <https://raw.githubusercontent.com/Juce-me/init_agents_md/main/presets/python-web-app.md> and copy the complete marked preset block into section 10 `Conventions`. If a named block already exists, follow the preset's version and collision rules; never append a duplicate or downgrade a newer block.
>
> When done, tell the user to restart the session so the file loads.

## Updating Existing Installations

Root-only instruction changes may update automatically while preserving sections 10 and 11. Before any update that moves files, replaces auxiliary instructions, changes symlinks, or cleans up preserved sections, fetch the [template migration guide](https://raw.githubusercontent.com/Juce-me/init_agents_md/main/docs/template-migrations.md), preflight every destination, and show the migration plus diff for approval. Legacy `postmortem/` installations remain supported and must not be moved silently.

For the ontology and design-system guides, follow the [2026-12-12.1 migration](docs/template-migrations.md#2026-12-121-ontology-and-design-system-guides). Derive project maps locally; keep existing equivalent documents in place. Root rules remain effective when supporting guides have not been installed.

For postsuccess records, follow the [2026-12-28 migration](docs/template-migrations.md#2026-12-28-postsuccess-records).

## Current Files

- `AGENTS.md`: Versioned base agent instructions with project context in section 10.
- `CLAUDE.md`: Symlink to `AGENTS.md`.
- `GEMINI.md`: Symlink to `AGENTS.md`.
- `docs/AGENTS.md`: Rules for agent work artifacts, naming, status, and source of truth.
- `docs/CLAUDE.md`: Symlink to `docs/AGENTS.md`.
- `docs/GEMINI.md`: Symlink to `docs/AGENTS.md`.
- `docs/ontology-guide.md`: Reusable ontology bootstrap, entry schema, and maintenance loop.
- `docs/design-system-guide.md`: Reusable element map, style baseline, write contracts, and verification rules for UI projects.
- `docs/ontology.md`: Verified map of this template repository; never copy it as a target project's ontology.
- `docs/template-migrations.md`: Collision-safe upgrade notes for structural and preserved-section changes.
- `docs/postmortem/AGENTS.md`: Directory-specific instructions for postmortem creation and updates.
- `docs/postmortem/CLAUDE.md`: Symlink to `docs/postmortem/AGENTS.md`.
- `docs/postmortem/GEMINI.md`: Symlink to `docs/postmortem/AGENTS.md`.
- `docs/postmortem/README.md`: Reusable postmortem index and template.
- `docs/postsuccess/AGENTS.md`: Directory-specific instructions for recording successes as reusable patterns.
- `docs/postsuccess/CLAUDE.md`: Symlink to `docs/postsuccess/AGENTS.md`.
- `docs/postsuccess/GEMINI.md`: Symlink to `docs/postsuccess/AGENTS.md`.
- `docs/postsuccess/README.md`: Reusable postsuccess index and template.
- `presets/python-web-app.md`: Optional hygiene preset for Python web apps, offered (never auto-applied) at install time.
- `scripts/validate-template.sh`: Repository structure, symlink, version, link, ontology heading and shell function validator.
- `README.md`: This project guide and install checklist.

## Validation

Stage the intended template changes, then run `scripts/validate-template.sh` before committing. The validator checks both the index and working tree.
