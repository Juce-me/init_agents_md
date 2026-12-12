# Project Ontology Guide

An ontology is a compact navigation map of concepts, their implementation entry points, and their relationships. It describes verified current behavior. It does not override `AGENTS.md`, contracts, or architectural decisions, and it is not a work plan or a status-prefixed artifact.

This guide is reusable. Build each project's map from that repository; never copy another project's entries. Use it with the root ontology rules and the [design-system guide](design-system-guide.md) for changes that affect UI concepts.

## Bootstrap

1. Look for an existing equivalent, including `docs/ontology.md`, `DOMAIN_ONTOLOGY.md`, a domain glossary, or architecture documentation. Preserve and extend the authoritative map in place. Link complementary documents instead of duplicating them; ask when competing maps make authority unclear.
2. If none exists, inspect the destination before creating `docs/ontology.md`. Stop on unrelated content or a collision (in unattended runs, pause that part and report it as a blocker, per root section 6). Do not move existing documents to impose this default path.
3. Start from verified entry points and the current task: application/server entry, route registry, schema/models, configuration loader, or their actual equivalents. In a documentation-only repository, start with installation instructions, instruction hierarchy, and validation scripts. Map only the areas inspected.
4. Open with a Coverage paragraph listing mapped areas and the date each was verified. Include: "Other application areas remain unmapped." For a repository without an application, use "Other repository areas remain unmapped" and state that there is no application.
5. Add concise entries using the schema below. Mark unverified claims `unknown`; do not invent paths, symbols, aliases, relationships, or owners. A verification stamp means the stated evidence was checked on that date, not that every project area was audited.

## Entry schema

Use a heading for the canonical concept name and include:

| Field | Required content |
| --- | --- |
| Meaning | One sentence describing the current concept. |
| Aliases | Terms actually found in documentation, symbols, schemas, or tests, with evidence; use `unknown` when unverified. |
| Entry points | Repository-relative links, resolved relative to the map, plus exact symbol names or documentation section headings. |
| Contracts and tests | Links and identifiers that constrain behavior; distinguish an absent check from an unverified one. |
| Relationships | Only `depends on`, `produces`, or `consumes`, followed by a mapped concept or a verified linked source. |
| Ownership | Documented owner and evidence such as `CODEOWNERS`; otherwise `ownership: unknown`. |
| Verification | `Verified on YYYY-MM-DD`, using the project's local date. |

Link to existing contracts and decisions rather than copying them. Record proposed behavior in a separate linked design; do not present it as implementation. Keep the entry's evidence close to the claim it supports.

## Before editing

1. Read the relevant entries and follow the instruction chain to the target files.
2. Translate the user's terms through verified aliases. Search those aliases when language differs. A similar filename does not establish equivalence or responsibility.
3. Open the linked sources and trace callers, dependencies, data flow, contracts, and tests. Verify dependency direction and ownership from evidence.
4. Repair missing or stale entries before relying on them. Report material conflicts between the map and code and resolve the disputed claim from current evidence; ask when resolution requires a design decision.

For UI work, also consult the element map and write contracts described in the design-system guide. An ontology locates a concept; the design-system map identifies how its controls must be implemented.

## After editing

- Update entries affected by added, renamed, moved, or removed concepts, aliases, entry points, or relationships. Fix incoming links to renamed entries.
- Verify the touched entries against the final source and tests, then refresh their dates and the corresponding Coverage dates. Do not re-stamp untouched areas.
- Check that every referenced path and symbol in touched entries resolves. Check relationship targets and documentation headings too; file existence alone does not prove a symbol exists or a relationship is correct.
- Use the project's existing documentation/source checks where they cover this. Otherwise add a small stack-native `scripts/check_ontology_links.*` check for its actual map format and symbol kinds. Do not install a parser or runtime without approval. Record any semantics that still require manual source tracing.
- Run the link/symbol check and relevant behavioral tests. Report the command and real result, including missing tooling or unchecked areas. Keep the map and implementation in the same change.

## Completion check

Coverage and entry dates match the inspected areas; terms, links, and symbols resolve; relationships match the implementation; undocumented ownership remains `unknown`; intended behavior stays in a separate design. The map is useful for navigation without claiming completeness.
