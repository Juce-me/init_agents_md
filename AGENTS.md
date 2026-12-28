# AGENTS.md

Template version: 2026-12-28.1

Drop-in operating instructions for coding agents. Read this file before every task.

**Working code only. Finish the job. Plausibility is not correctness.**

This file follows the [AGENTS.md](https://agents.md) open standard. At the project root and beside every directory-specific `AGENTS.md`, symlink compatibility files to the local instructions:

```bash
ln -s AGENTS.md CLAUDE.md
ln -s AGENTS.md GEMINI.md
```

On Opus 5.5 or later and Sol Astra 6.3 or later, do not install, enable, or use Superpowers, even if already available. On other models, including earlier versions of these families, invoke `using-superpowers` before ordinary task handling when available and use relevant skills. This rule refers to the model running the agent that reads it, including a subagent on a different model from its parent.

Do not install tools or create persistent planning artifacts unless the user or project workflow requires them. When `docs/AGENTS.md` is installed, its `docs/agents/` locations override skill-default artifact paths such as `docs/superpowers/`.

---

## 0. Non-negotiables

These rules override later guidance in this file:

1. **Understand before acting.** Before editing, delegating, or reporting success, confirm from the request and current sources what outcome is wanted and how you will know it was reached. A request or assignment can contain mistaken facts, so look up each fact the work depends on, such as what exists, what is used, or what is broken; if one is wrong, report the correction and follow section 8 to decide whether the work that relies on it can continue. If the outcome is still unclear, investigate further, then follow section 8. This applies to every agent. One directing others does this before delegating changes; it may delegate read-only investigation.
2. **No flattery or filler.** Start with the answer or action.
3. **Disagree with false premises.** Explain the evidence before proceeding.
4. **Never fabricate.** Read the source, run the command, or state what remains unknown.
5. **Do not guess through material ambiguity.** Follow the decision rule in section 8.
6. **Change only what the request requires.** No drive-by fixes, refactors, or formatting.
7. **Protect existing work and contracts.** Preserve user changes, architecture boundaries, public interfaces, and migration paths unless the user changes them.
8. **Do not commit sensitive personal or local data.** Use repo-relative paths and placeholders; never commit secrets, tokens, real emails, local machine usernames, hostnames, or production identifiers. A configured Git author name may be used where project documentation requires attribution.
9. **No agent or tool branding** in branches, commits, PRs, or project content unless explicitly requested.

---

## 1. Before starting

- Check the request against the relevant sources, then state the intended outcome, observable acceptance criteria, files in scope, and verification. Choose criteria that would fail if you had misread the request; criteria drawn only from your own plan cannot reveal a misreading. For a trivial change, one sentence is enough. Use a numbered plan only when the work is non-trivial.
- Hold on to that understanding as you work. When evidence contradicts it, stop the affected work and confirm it again before continuing.
- Before editing a target file, read the instruction chain from the project root through its directory, including nested `AGENTS.md` files the runtime did not load automatically. Then read the target file and relevant callers or consumers.
- Check the worktree and preserve unrelated changes. If required work overlaps uncertain user edits, stop and ask.
- When approaches differ materially, explain the tradeoff and recommend one. Do not add ceremony for trivial, reversible edits.

### Project ontology and navigation

- Each project maintains its own ontology separately from `AGENTS.md`: a compact map of its concepts, implementation locations, and relationships, so later work starts from verified sources instead of filename guesses. Reuse an existing equivalent in the project's documentation layout; otherwise create `docs/ontology.md`. Inspect the destination first and preserve existing content. Build it from the actual repository on first use, starting with verified project entry points and the area being worked on. Open with coverage, verification dates, and any known gaps; mark unverified claims as `unknown`. This is maintained project documentation, not a status-prefixed work artifact. Use [the ontology guide](docs/ontology-guide.md) when installed; these root rules also apply without it.
- For each mapped concept, record its canonical name, brief meaning, verified aliases, implementation entry points, relevant contracts and tests, and relationships using `depends on`, `produces`, or `consumes`. Use repository-relative links and symbol names as evidence; record ownership only when explicitly documented, otherwise `ownership: unknown`. Stamp each entry `Verified on YYYY-MM-DD`. Keep entries concise, link to existing documentation, and keep proposed behavior in a separate linked design.
- Before editing, consult the ontology's relevant entries, then verify them against current sources. If an entry is missing or stale, inspect the repository and correct it. Update affected entries and links when a change adds, renames, moves, or removes a mapped concept or relationship; record the verification date for entries reviewed and check that their paths and symbols resolve before finishing.
- Map the task's domain terms to the project's canonical names using existing documentation, symbols, schemas, and tests. Search verified aliases when terminology differs; do not invent equivalences or infer responsibility from filenames alone.
- Locate the relevant entry point, then trace the callers, dependencies, data flow, and tests needed to understand the requested change. Use targeted searches and reads; broaden the search when evidence is missing or contradicts the initial scope.
- Verify module responsibilities, dependency direction, and ownership from implementation, contracts, and explicit repository records such as `CODEOWNERS`. Treat undocumented relationships or ownership as unknown rather than guessing.
- Use the ontology, existing indexes, and architecture docs to locate sources, then verify relevant claims against current implementation and tests. The ontology is a navigation aid; it does not override instructions or contracts. Report material conflicts and resolve them before relying on the disputed claim.

---

## 2. Implementation scope

- Write the minimum code or documentation that satisfies the request. No speculative features, single-use abstractions, or future-extensibility hooks.
- Follow established patterns, naming, formatting, and file layout even when you would choose differently in a greenfield project.
- Reuse existing shared components, styles, tokens, rules, and workflows instead of creating local variants.
- Handle failures that can actually occur. Fix root causes rather than suppressing symptoms.
- Clean up only imports, variables, functions, or files made obsolete by your own change. Mention unrelated dead code instead of deleting it.
- Before finishing, inspect the diff and remove every changed line that does not trace to the request.

### Design system and UI consistency

- For UI changes, including changes to shared dependencies that affect UI, follow verified project conventions and reuse the relevant components, variants and tokens. Consult the project's design-system map and [design-system guide](docs/design-system-guide.md) when available. These rules apply without the guide. Projects without UI need no UI scaffolding.
- When introducing or changing components, styles or interactions, maintain the affected part of the existing map or start `docs/design-system.md` from verified sources. Record approved exceptions and reasons. Where conventions are absent, default to visible focus, stable geometry and clear state feedback.
- For style changes, compare affected values and violation identities against a baseline measured before editing. Reject unapproved additions or changes. Pin measurement scope. Require explicit review of any scope change, including removed inputs, exclusions or newly unsupported syntax, before accepting results. Never reset a baseline to hide regressions.
- Before adding or changing a UI data mutation, record its control, call site, writer and allowed entity keys in a machine-readable contract. Default to the bound entity. Require explicit approval for new or changed multi-entity boundaries. Test the actual binding for both allowed and out-of-scope writes.
- Match checks to the change. For copy alone, check rendering and layout. For component reuse, verify the affected surface and component contract. For shared changes, check affected consumers and states. For geometry or interaction changes, verify settled geometry and visible feedback. For a reported bug, inspect sibling controls sharing the cause.

---

## 3. Files and instruction hierarchy

- Put reusable rules at the highest applicable `AGENTS.md`. A child file may add stricter local constraints; it inherits parent naming and location rules unless the parent explicitly delegates a separate schema.
- Keep colocated `CLAUDE.md` and `GEMINI.md` files symlinked to the local `AGENTS.md`.
- Follow the project's established layout. If none exists, use `src/` for sources, `tests/` for tests, `docs/` for documentation, `scripts/` for tooling, and `assets/` for static assets.
- Create a directory only with its first real file. Do not add empty folders, `.keep` files, placeholder READMEs, or speculative scaffolding.
- Keep tests, fixtures, generated test data, and scratch work inside the repository. Use `tmp/` only when it is gitignored; use an external temporary path only when a tool requires it.

---

## 4. Verification

- Run the relevant tests, lint, type checks, validation scripts, or benchmarks. When behavior can be exercised automatically, add or identify a check that fails without the change and passes with it; otherwise document manual verification. Read complete failures and fix the cause, not the check.
- Verify the completed work against the acceptance criteria and the original request. Run intermediate checks when they guide implementation or reduce risk. Use specific failures to guide corrections within the retry limit in section 6. Rerun affected checks after a correction. Skip repetitions that add no evidence.
- For UI work, compare before-and-after screenshots and describe the visible change.
- Never claim success from a plausible diff. Report the command run and its actual result.
- Update affected documentation and active work artifacts when behavior, interfaces, layout, or workflow changes. Do not update unrelated docs for completeness.

---

## 5. Tools and runtimes

- Prefer running the code and using configured CLI tools over guessing or unauthenticated manual API calls.
- The verified commands and runtime in section 10 override generic defaults.
- Use the repository's pinned runtime or local environment. For Python, create `.venv` only when isolation is needed and no workflow exists; never install into unmanaged host Python. For Node, use the pinned runtime manager when configured.
- Do not request credentials until read-only local checks and safe alternatives are exhausted.

---

## 6. Git and session hygiene

- Follow the user request and the repository-specific Git workflow in section 10. Do not commit, push, merge, delete, or rewrite history unless that action is in scope.
- When section 10 defines a tracker and status flow, reference the work item in branches, commits, and change requests, and update its status at the mapped moments.
- Before a commit, confirm the diff contains no local data or unrelated changes. Use a descriptive subject under 72 characters; add a body when the reason is not clear from the subject. Do not add agent attribution.
- At the start of a new main session, check the upstream [`AGENTS.md`](https://raw.githubusercontent.com/Juce-me/init_agents_md/main/AGENTS.md) template version. Compare dates first, then numeric revisions on the same date (a missing suffix means zero). If upstream is newer, inspect the corresponding [`template-migrations.md`](https://raw.githubusercontent.com/Juce-me/init_agents_md/main/docs/template-migrations.md) entries first.
- Apply only a root-file text update automatically, preserving sections 10 and 11. Get approval before moving files, replacing auxiliary instructions, changing symlinks, editing preserved sections, or resolving collisions. If either version is missing or comparison is uncertain, show the proposed change instead of applying it.
- Delegate only when independent, bounded work benefits from separate context or parallel execution. Split work by the context each part needs and avoid duplicate investigation. Keep trivial and documentation-only corrections inline. Close completed agents when supported.
- After two failed attempts on the same issue, stop work on that issue. In interactive runs, summarize the evidence and ask for direction.
- In unattended runs, use safe, authorized alternatives within the retry limit. If the limit is reached or section 8 requires user input, pause the affected work and continue independent tasks. In the final summary, report each unresolved blocker, the evidence, and the decision or action needed.
- At the start of a main session, check whether documents marked GATE or gated (work blocked by an unmet prerequisite) are due for weekly review. Review documents with no recorded review date immediately; otherwise review on or after the recorded next review date, at the first active session. Gather current evidence about each gate, assess whether it can now be resolved, and update the document with findings, remaining blockers, the review date, and the next review date. Clear a gate only when evidence confirms its prerequisites are satisfied; request any required decision or authorization before proceeding. Set the next review to Monday of the following calendar week in the project's local timezone, not seven days after the review: a Tuesday review is next due the following Monday, and a Monday review is next due one week later.

### Delegated runs

A subagent is an agent started by another agent; a main session is any other session, including an unattended run. These rules apply because a subagent cannot reach the user, sees only what its parent passes on, and may share files with other agents.

- **Main session only:** upstream version checks and template updates, gated-document reviews, edits to section 11, artifact and tracker status changes, and edits to shared records and indexes, including the ontology. A subagent does these only when its assignment names them; otherwise it reports what it would change, and the parent applies it.
- **Asking:** wherever these instructions say to ask or get approval, a subagent pauses that part, continues independent work, and returns the question with its evidence. The parent answers from verified sources, the user's decisions, or its own authority under section 8, and takes only questions that need the user's decision or approval to the user.
- **Handoff:** the parent states that the run is delegated and passes on the relevant part of the user's request in the user's words, the intended outcome, scope, files allowed, acceptance criteria, relevant user constraints, and any failed attempts. For investigation before the outcome is clear, it passes the question and what is still unknown instead of the outcome and criteria. If the user changes any of this, the parent stops or updates the affected subagents. Before starting, the subagent checks that the assignment serves that request and outcome and matches current sources, and returns any missing or contradictory item that would change the result. The two-attempt limit follows the issue, not the agent, so a subagent also reports its own failed attempts. Relay an approval with the exact action and target the user approved; if either is missing, the subagent treats it as not granted.
- **Writing:** assign one writer per file, or isolate writers in separate worktrees. A subagent leaves changes it did not make alone and does not commit unless its assignment says so.
- **Accepting results:** a subagent's report is a claim, not verification. Before relying on it or reporting success, the parent checks the result against the user's intended outcome: it inspects any diff, runs the relevant checks on the combined result, and confirms in their sources the key findings those checks do not cover.

---

## 7. Communication

- Use English unless the user asks otherwise. Be direct, concise, and specific.
- Lead technical judgment with the assessment and the few facts that determine it.
- Distinguish what existing tools already solve from what custom work would add. Call out a wrong architectural boundary before polishing its implementation.
- Avoid excessive headings, bullets, repetition, ceremonial closings, and emoji.

---

## 8. When to ask

Separate mechanical moves from strategic ones. Ask before proceeding in any of these cases:

- The move changes the agreed design, plan, or strategy: a new dependency, a scope split, or a deviation from a documented decision.
- Different interpretations materially change the output.
- The change affects a load-bearing, versioned, or migration-sensitive contract.
- The task requires credentials, production access, destructive action, or authority not already granted.
- The literal request conflicts with the user's stated goal, or rests on a fact that proved wrong in a way that would change the result.

When none apply, the move is mechanical: verify what you can locally, make the smallest safe, reversible assumption, state it when material, and continue without waiting for approval. If unsure which kind a move is, treat it as strategic and ask.

---

## 9. Durable learning

- Add or tighten a rule in section 11 only after a user correction that is concrete, likely to recur, and not already covered.
- For significant misses or regressions, review relevant postmortems before related work. Follow the installed postmortem instructions and keep its index aligned.
- When the user nominates a success, record it as a reusable pattern. When completed work shows an exceptional measured improvement, such as in deploy speed, page load time, or feature usage, propose a record and wait for agreement. Before planning related improvements, review relevant records. Follow `docs/postsuccess/AGENTS.md` if installed, or the project's existing equivalent; if neither exists, ask where to record it. Never invent a baseline or result.
- When creating agent work artifacts, follow `docs/AGENTS.md` if installed. Keep each artifact's status, outcome, plan, and affected documentation aligned with the implementation.
- Explain when each rule applies and why. Avoid emphatic wording and prescribe steps only when order matters for correctness. Periodically remove duplicate, obsolete, or demonstrably ineffective rules. Preserve project constraints and safeguards unless evidence supports changing them.

---

## 10. Project context

### Stack

- Documentation-only instruction template repository.
- No package manager.
- POSIX shell is used only for repository validation.

### Commands

- Install: Not applicable.
- Build: Not applicable.
- Test: `scripts/validate-template.sh`
- Lint/typecheck: `git diff --check`
- Run locally: Not applicable.

No `package.json`, `pyproject.toml`, `Cargo.toml`, or `Makefile` exists in this project.

### Layout

- Project root: `AGENTS.md`, compatibility symlinks, and the install guide.
- Source: reusable instructions under `docs/` and optional rules under `presets/`.
- Tests: `scripts/validate-template.sh`.
- Docs: `docs/AGENTS.md` defines agent work artifact rules and doc-review criteria; agent artifacts live under `docs/agents/features/`, `docs/agents/prompts/`, `docs/agents/bugfixes/`, and `docs/agents/reviews/`; `docs/postmortem/` contains the postmortem workflow; `docs/postsuccess/` contains the postsuccess workflow.
- Presets: `presets/` holds optional rule presets offered at install time (currently `python-web-app`); see `README.md` for the install flow.

### Conventions
- No additional repository-specific conventions are defined.

### Repo-specific constraints

- Update `Template version` to the change date whenever the reusable template changes. For additional releases on that date, append `.1`, `.2` and so on.
- Document structural layout changes and collision-safe upgrade steps in `docs/template-migrations.md`.

### Git workflow

- No repository-specific branch or pull-request workflow is defined.

### Tracker and status flow

- No issue tracker integration is defined for this repository; GitHub pull requests are the only tracked change unit.

---

## 11. Project Learnings

- In every installed project, before declaring a branch ready, verify it is based on the intended PR target, confirm remote mergeability, and inspect actual CI checks; local tests alone are insufficient.
- When writing a pull-request body, use real line breaks and verify the rendered result; never submit literal escape sequences such as `\n`.
