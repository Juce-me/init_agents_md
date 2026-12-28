# docs/postsuccess/AGENTS.md

Directory-specific instructions for creating and updating postsuccess records: exceptional improvements worth reusing as patterns.

## When to create a postsuccess

- **User-nominated**: when the user asks to record something as a success, create the record. No metric threshold applies.
- **Agent-proposed**: when completed work shows an exceptional measured improvement, propose a record and create it only after the user agrees. Examples: faster deploys or page loads, higher feature usage, lower cost, or fewer errors.

An improvement is exceptional when it clearly exceeds the project's stated target or normal variation and the approach could apply elsewhere. Routine completed work does not qualify; recording it would bury the useful patterns.

Before planning related improvements, review the index and relevant records. Check that a pattern's conditions match the current case before reusing it.

## File naming

- Use `WINXXX-short-title.md`, starting at `WIN001`.
- Number records sequentially in creation order, oldest first.
- Keep titles short, lowercase, and hyphen-separated after the ID.

## Required content

Follow the template in [README.md](README.md). Each record must include:

- Outcome and who nominated it (`user` or `agent`)
- Evidence: baseline, result, measurement method, period, and source
- What changed and why it worked
- Reusable pattern: when to apply it, steps, and when not to apply it
- Tradeoffs and guardrails
- References to commits, files, dashboards, issues, or PRs when available

## Evidence rules

- Never estimate or reconstruct a missing number. Write `unknown`, or `not measured` for a qualitative success.
- Compare like with like: same metric, environment, and measurement method. State any difference.
- Separate measured results from explanations. When other changes could account for the result, name them and mark the cause as a hypothesis.
- Keep secrets, personal data, and production identifiers out of records. Use aggregated metrics.

## Status

- `Observed`: recorded, but the result or its cause is not confirmed. Use this for unmeasured successes.
- `Validated`: the result was measured against a baseline and the evidence supports the stated cause.
- `Reused`: the pattern was applied again successfully; link that work under `Reuse Log`.
- `Retired`: the gain did not last or the pattern no longer applies; state why.

When a pattern is reused, add the outcome to its `Reuse Log`, including failed attempts, and refine its conditions.

## Index maintenance

When adding, renaming, or deleting a record, or changing its status, update `docs/postsuccess/README.md`. Keep entries in creation order.

## Relationship to other records

- Failures and regressions belong in the project's postmortems. Link the two when a success resolves an earlier incident.
- A success does not become a mandatory rule automatically. Propose an addition to root `AGENTS.md` section 11 only when it meets the criteria in root section 9.
