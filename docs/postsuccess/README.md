# Postsuccess Index

This directory records exceptional improvements and the reusable patterns behind them. A record can come from a measured gain, such as deploy speed, page load time, or feature usage, or from anything the user nominates as a success.

Postsuccess records serve to:

- Capture what improved, by how much, and how it was measured.
- Explain why it worked and under which conditions.
- Give future work a pattern to reuse, with known limits.

See [AGENTS.md](AGENTS.md) for creation criteria, evidence rules, and status definitions.

## Postsuccess List

Add entries here in creation order:

| ID | Title | Date | Area | Result | Pattern | Status |
| --- | --- | --- | --- | --- | --- | --- |
| TODO | TODO | TODO | TODO | TODO | TODO | TODO |

## Postsuccess Template

Each record should follow this structure:

```markdown
# Postsuccess WINXXX: [Title]

**Date**: YYYY-MM-DD
**Area**: [Delivery/Performance/Adoption/Reliability/Cost/Quality/Other]
**Status**: [Observed/Validated/Reused/Retired]
**Nominated by**: [user/agent]
**Author**: [Name]

## Summary
What improved and why it matters.

## Evidence

| Metric | Baseline | Result | Change | Method and period | Source |
| --- | --- | --- | --- | --- | --- |
| [Metric and unit] | [Value] | [Value] | [Absolute and %] | [How and when measured] | [Link or command] |

For a qualitative success, write `not measured` and describe what was observed.

## What Changed
The specific changes that preceded the result.

## Why It Worked
The supported cause. Mark hypotheses and name other possible contributors.

## Reusable Pattern
- **Apply when**: conditions that must hold
- **Steps**: the smallest repeatable approach
- **Do not apply when**: known limits
- **Verify by**: the metric and check that would confirm it worked again

## Tradeoffs and Guardrails
Costs, risks, and metrics that must not regress.

## Reuse Log
- YYYY-MM-DD: [where applied, result, link]

## References
Commits, files, dashboards, issues, PRs, or related postmortems.
```

## Contributing

When creating a new record:

1. Confirm that the user nominated it or agreed to the proposal.
2. Name it sequentially as `WINXXX-short-title.md`, oldest first.
3. Fill in the evidence from actual measurements; mark anything missing as `unknown` or `not measured`.
4. Write the pattern so someone without the original context can decide whether it applies.
5. Update this README with the new entry.
