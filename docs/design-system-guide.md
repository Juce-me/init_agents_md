# Design-System Guide

Use this guide with root section 2 and the [ontology guide](ontology-guide.md). The ontology locates domain concepts. The element map connects them to UI implementations and write boundaries.

## Detect and bootstrap

Apply these steps during installation or when first mapping a component or style. Limit initial coverage to the relevant surface. Extend it as work reaches new areas. For copy-only changes or reuse without style changes, skip inventory generation.

1. Verify whether the repository has a UI and identify its actual components, styling system, runtime, and test tools. Do not assume CSS, React, or a browser. For a project without a UI, report that these steps do not apply and create no UI map, baseline, or browser scaffolding.
2. Reuse existing design-system documentation, tokens, components, and tests. If there is no equivalent, preflight `docs/design-system.md` and derive it from current source. Preserve existing content; ask on collisions or conflicting design contracts (in unattended runs, pause that part and report it as a blocker, per root section 6).
3. Inventory shared components, class hooks or native equivalents, tokens, font families/sizes, radii, stacking/sticky layers, and interactions. Scope and date the measurement; identify unmeasured areas explicitly.
4. Use the existing toolchain to generate a JSON baseline. For CSS, parse styles with a syntax-aware parser that understands the repository's CSS dialect; do not hand-count or treat a regex scan as a complete parser. For utility, generated, or native styles, measure the actual source/configuration and record limitations. Reuse installed tooling; ask before adding dependencies.
5. Record existing violations and retained exceptions by identity and reason. Bootstrap measures current debt; it does not claim that debt is fixed or authorize a redesign.

## Project document schema

The project's design-system document contains the following sections. Populate them with verified sources, never fabricated component or class names.

### Coverage and applicability

State mapped surfaces, stack, measurement date, unmeasured areas, and the source locations and commands for generation and verification. Mark unverified details `unknown` and distinguish them from sections that do not apply.

### Element map

| Kind | Canonical component or entry point | Existing hooks and variants | Hover kind and write boundary | Deferred target |
| --- | --- | --- | --- | --- |

Populate one row for each kind in scope, linking source and symbols. Distinguish supported variants from legacy alternatives. Record confirmed debt and any agreed consolidation target. Do not invent a canonical implementation or migrate every surface during documentation bootstrap.

### Measured style inventory

Record the generator command, date, inputs, exclusions, JSON baseline location, and measured counts with offender identities. For CSS, include file counts, hover selector counts, distinct font-family/font-size/radius values, and their source selectors/declarations. Record stacking and sticky-layer tokens. A count alone cannot detect one violation replacing another.

### Hover vocabulary and retained exceptions

List the actual ring, tint, underline, or equivalent feedback patterns and their token bindings. Every exception needs a concrete reason and source identity. Retain tooltip placement and z-index lifts explicitly; they are distinct from movement effects. Preserve existing exceptions during bootstrap instead of deleting them to obtain zero violations.

### Write ownership and effect inventory

For controls that mutate data, use the existing machine-readable contract format or a JSON inventory. Record repository-relative source paths, exact writer symbols, host controls, call-site bindings, styling hooks where applicable and the expression selecting allowed keys. Check registrations against current source to catch missing writers and stale bindings.

Exercise the control through its actual call site. For an approved bulk action, verify that it updates exactly the authorized selection, leaves unselected entities unchanged and handles an empty selection safely.

## Interaction defaults

Follow the project's verified interaction and accessibility requirements. Where a state has no established convention, use these defaults for applicable controls.

- Use shared tokens for visible keyboard focus and hover. Prefer tint, border color or underline without moving or resizing the target.
- Keep selected states distinct during hover. Avoid suggesting that passive, disabled or pending elements are actionable.
- Aim for at least 4.5:1 contrast for ordinary text and 3:1 for focus rings and meaningful icons. Measure painted states and document gaps.

## Baseline and ratchet checks

Use the target repository's language and test conventions. Suggested roles are `scripts/generate_design_system_baseline.*` and `tests/test_design_system_ratchets.*`; reuse existing checks instead of creating duplicates.

The generator reports measurements; it does not silently accept them. Ratchets compare the current identities and values with the reviewed baseline and reasoned allowlist. Fail on stale entries, unregistered additions, unapproved value changes, and new violations of applicable project rules. Existing debt can only shrink: remove resolved entries and reasons, and do not widen its baseline to absorb regressions. A justified new design value belongs in the reviewed allowlist, separately from existing debt.

Compare the measured inputs, exclusions and parser coverage with the reviewed scope even when counts stay constant. Keep write-contract checks conditional on actual writers. Do not add fake inventory entries or empty tests to claim enforcement.

## Element-level verification

Select checks using root section 2. Combine applicable checks for mixed changes. Use existing browser or native tools and request approval before adding a runner. Keep affected map entries, contracts and checks together with the implementation. Leave unchanged records alone.

For affected interaction or geometry changes, exercise only states supported by the control.

- Wait until transitions and animations settle before measuring. Compare settled geometry with the expected state and confirm intended feedback is painted. Check for unintended shifts.
- Exercise default, hover/focus, selected, disabled, and pending states where present. Verify passive elements follow the documented interaction pattern.
- Measure painted ink, clipping, and contrast on mounted controls. Container boxes alone cannot detect overflowing `nowrap` text or prove that feedback is visible.
- For emoji/glyph controls in a frame, verify painted-ink centering in every browser engine the team reviews. Avoid tuning padding to one engine.

Run the generator in comparison mode and ratchet checks for style changes, contract tests for changed writers and link checks for touched map entries. Follow root section 4 for screenshots and reporting. If tooling cannot measure a requirement yet, state the gap and any manual evidence; never present an unmeasured requirement as passed.
