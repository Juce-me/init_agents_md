# Template Migrations

Use this guide when a newer `Template version` requires changes beyond a root-only text update, including path moves, auxiliary instruction updates, symlink changes, or cleanup inside preserved sections 10 and 11.

Apply entries newer than the local template version in date order, then by numeric revision. A bare date precedes its same-day revisions. For example, installations at `2026-12-12` must apply `2026-12-12.1`. Before changing anything:

1. Read section 10 of the local `AGENTS.md`; it records the project's actual layout and may intentionally differ from this repository.
2. Check every source and destination. If both exist, stop and show their contents and Git history; never merge directories or choose a winner automatically.
3. Show the proposed moves and instruction-file diffs. File-layout changes and edits to preserved sections require approval.
4. Preserve project-specific content and use repository-relative paths. Do not overwrite local instructions with the template copy.
5. Verify moved files, references, and symlinks before updating the local `Template version`.

## 2026-07-10: Optional Postmortem Relocation

Current new installations use `docs/postmortem/`. Legacy installations using `postmortem/` remain supported, so no move is required merely to adopt the newer root template.

If the user chooses to migrate:

1. If only `postmortem/` exists, preflight that `docs/postmortem/` does not exist, then move the tracked directory with Git.
2. If both paths exist, stop. Show the diff and ask which location is authoritative; do not merge or delete either directory automatically.
3. If the local project already has `docs/AGENTS.md`, compare it with the current template and incorporate the explicit `docs/postmortem/` schema delegation without discarding project-specific rules. Do not install `docs/AGENTS.md` solely for this migration.
4. Compare the moved postmortem instructions and index with the current `docs/postmortem/` templates. Preserve local postmortems and index entries.
5. Confirm `docs/postmortem/CLAUDE.md` and `docs/postmortem/GEMINI.md` are symlinks to the colocated `AGENTS.md`.
6. Update verified path references in section 10, the project README, and affected docs. Search for stale `postmortem/` references and inspect each match rather than replacing blindly.
7. Run the project's documentation checks and confirm the worktree contains only the reviewed migration.

Agent work artifacts remain in the collision-resistant `docs/agents/<class>/` namespace. Do not flatten them into generic `docs/features/`, `docs/prompts/`, `docs/bugfixes/`, or `docs/reviews/` directories.

## 2026-07-10: Section 11 Cleanup

Earlier templates placed two reusable-template rules in section 11 even though that section is preserved for project learnings. If either line below is still present exactly as written, show the cleanup diff and remove it after approval; an edited line may be project-specific and must not be removed automatically.

```text
- Use each project's pinned local runtime manager for project commands: `.venv` for Python, Volta for Node/npm when configured.
- When changing this template, update `Template version` in `AGENTS.md` to the change date.
```

The runtime rule now lives in section 5, where verified project tooling takes precedence. Template-maintenance rules belong in section 10 of the template source and should not be copied into a target project's learnings.

## 2026-07-23: Optional Tracker and Status Flow Context

The root template now ends section 10 with a `Tracker and status flow` subsection, and section 6 references it when one is defined. Automatic root-only updates preserve section 10, so existing installations do not gain the subsection automatically; the conditional section 6 rule stays inert until the subsection exists.

If the project uses an issue tracker and the user wants its workflow captured:

1. Append a `### Tracker and status flow` subsection at the end of section 10 containing only verified values: the tracker, what a work item and a change request are called, the status field and its columns mapped to lifecycle moments (claimed, in progress, in review, merged), who moves status and when, and tracker-specific traps worth recording.
2. Use the project's real tracker vocabulary; do not copy the template repository's stub values.
3. Preserved sections are never edited automatically: show the section 10 addition and apply it only after approval.

If the project has no tracker, no action is needed beyond the root-only text update.

## 2026-08-28: Git Author Identity and Instruction Cleanup

Template version `2026-08-28` uses the configured Git author name for agent artifact ownership, requires agents to discover instructions along the target file's path, makes obsolete-artifact deletion proposal-only, clarifies that branch-readiness verification applies to every installed project, and removes reusable guidance duplicated inside section 10.

The automatic root-only update applies the privacy and instruction-discovery wording but preserves sections 10 and 11 and does not replace auxiliary files. For existing installations, inspect each applicable change and apply it only after approval:

1. If `docs/AGENTS.md` is installed, change the artifact header to `Author: <git-user-name>` and source it from the non-empty output of `git config user.name`. If the value is unset, require the agent to ask instead of inferring a name or hosting-account handle.
2. Replace any automatic instruction to delete obsolete artifacts with a proposal-only rule. Deletion remains subject to the user's requested scope.
3. If section 11 contains the exact earlier branch-readiness learning, clarify that it applies in every installed project without changing its verification requirements.
4. In section 10, remove reusable hierarchy, compatibility-symlink, and artifact-schema rules only when they duplicate the current root guidance exactly. Preserve project-specific conventions and edited local variants.
5. Update an installed copy of the template README only when it is intentionally used as local installation documentation; do not overwrite a project's own README.

## 2026-09-08: Project Ontology

The root navigation rules now require a separate, project-specific ontology. The root-only instruction update preserves sections 10 and 11; ontology content must be derived from the target repository rather than copied from this template.

1. Look for an existing equivalent in the project's documentation and reuse it in place. Do not move or rename existing documentation merely to adopt the default path.
2. If no equivalent exists, inspect `docs/ontology.md` before creating it. If that path contains unrelated content, stop and ask for a destination rather than overwriting it.
3. Populate the ontology using the root rules, beginning with verified project entry points and the current work area. State coverage and unknowns; keep it as maintained project documentation outside the status-prefixed work artifact schema.
4. Verify referenced paths, symbols, and relationships against the repository. No auxiliary instruction replacement, symlink change, or edit to preserved sections is required.

## 2026-12-12.1: Ontology and Design-System Guides

The root template extends the existing ontology rules and adds design-system rules inherited by child instructions. Supporting guides describe how to derive and maintain project-specific maps, style baselines, and checks. The template repository's own ontology is an example of verified local content, not an installable map.

1. Apply the root-only text update while preserving sections 10 and 11. The root rules remain effective without the guides; do not replace existing ontology or design-system documents during this update.
2. Offer `docs/ontology-guide.md` and `docs/design-system-guide.md` as supporting files. Before copying either, inspect the destination, show the proposed additions or diffs, and obtain approval for the auxiliary-file installation. Preserve local customizations; stop on unrelated content or conflicting equivalents. Do not change symlinks or install a tool-specific skill.
3. If `docs/AGENTS.md` is installed, show its clarification that maintained ontology/design-system docs and their guides live outside the status-prefixed artifact schema. Apply that auxiliary instruction update only after approval; do not install the artifact workflow solely for these guides.
4. Reuse existing project maps in place. Populate missing ontology entries from current sources following root section 1 and the ontology guide if installed. Never copy this repository's `docs/ontology.md`. Record coverage, per-entry verification dates, and unknowns.
5. For a project with a UI, inspect existing design documentation and tooling before deriving its element map and measured baseline. Preserve existing exceptions and contrast debt with reasons. Do not introduce a dependency or change an established design contract without approval. Projects without a UI need no UI scaffolding.
6. Run the target project's ontology checks and the checks relevant to any UI inventory or contracts added during migration. Report actual results and unresolved coverage. Keep existing project commands and local documentation layout; no edit to preserved sections is required.

## 2026-12-28: Postsuccess Records

Section 9 of the root template now covers recording exceptional improvements and user-nominated successes as reusable patterns. The supporting workflow lives in `docs/postsuccess/`, alongside `docs/postmortem/`.

1. Apply the root-only text update while preserving sections 10 and 11. Without the supporting files or an existing equivalent, agents ask where to record a success.
2. Look for an existing equivalent, such as a wins log or pattern library. If one exists, keep it in place, offer only the missing conventions, and skip steps 3-5.
3. Otherwise, offer `docs/postsuccess/AGENTS.md` and `docs/postsuccess/README.md`. Inspect every destination, show the proposed additions, and obtain approval before copying. Reset the copied `Postsuccess List` to its single `TODO` row; never copy the template repository's own records. Stop on unrelated content or collisions.
4. After approval, symlink `docs/postsuccess/CLAUDE.md` and `docs/postsuccess/GEMINI.md` to the colocated `AGENTS.md`.
5. If `docs/AGENTS.md` is installed, show the added `docs/postsuccess/` schema delegation and apply it after approval. Do not install `docs/AGENTS.md` solely for this migration.
6. Offer to record the location in use, whether existing or new, in the section 10 layout. Do not backfill records from memory; add past successes only when the user nominates them, and mark missing evidence as `unknown`.

## 2026-12-28.1: Understanding First and Delegated Runs

The first rule in section 0 now requires every agent, including one directing others, to confirm the intended outcome, and the facts the work depends on, from the request and current sources before editing, delegating, or reporting success. The other section 0 rules move down by one, and section 1 is renamed `Before starting`. Section 6 now separates main-session duties from subagent duties and defines how questions, approvals, constraints, and results pass between agents. The Superpowers model rule now states that it refers to the model reading it.

1. Before applying the root update, check sections 10 and 11 and child `AGENTS.md` files for existing delegation rules. Keep them, show any conflict with the new root rules, and ask which should apply.
2. Apply the root-only text update while preserving sections 10 and 11. The root rules are effective without any auxiliary change. Search local documents for references to section 0 rule numbers or the `Before editing` heading, and show the corrections before applying them.
3. If `docs/AGENTS.md` is installed, show the subagent sentence added to its introduction and apply it after approval. Do not install `docs/AGENTS.md` solely for this migration.
