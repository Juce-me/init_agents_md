# Design-System Guide

A design-system map records the canonical implementation, styling, interaction, and write boundary for each UI element kind. One kind has one component, one registered styling hook, one look, and one interaction language, with explicit variants. Reuse comes first. A new hook for an existing kind needs an approved, registered exception, because parallel variants are how UI drift starts.

This guide supports the inherited root rules. Use it with the [ontology guide](ontology-guide.md): the ontology maps domain concepts and dependencies; the design-system map specifies how their UI is built. Both are maintained documentation outside `docs/agents/`.

## Detect and bootstrap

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

Populate one row for each kind that exists, linking source and symbols. Include passive/non-interactive cards when present: they have no hover and no write. Record legacy alternatives as retained debt with a consolidation target; do not invent a canonical implementation or migrate every surface during documentation bootstrap.

### Measured style inventory

Record the generator command, date, inputs, exclusions, JSON baseline location, and measured counts with offender identities. For CSS, include file counts, hover selector counts, distinct font-family/font-size/radius values, and their source selectors/declarations. Record stacking and sticky-layer tokens. A count alone cannot detect one violation replacing another.

### Hover vocabulary and retained exceptions

List the actual ring, tint, underline, or equivalent feedback patterns and their token bindings. Every exception needs a concrete reason and source identity. Retain tooltip placement and z-index lifts explicitly; they are distinct from movement effects. Preserve existing exceptions during bootstrap instead of deleting them to obtain zero violations.

### Write ownership and effect inventory

Include this section only when UI controls mutate data. Explain in prose what each writer may touch, and store a machine-readable JSON inventory. An empty inventory has this shape:

```json
{
  "writers": []
}
```

Every real writer entry records repository-relative source paths, exact writer symbols, UI hosts, call-site bindings, registered class hooks or native equivalents, and the expression selecting its allowed entity key. Define a concrete schema matching the actual stack. Hosts identify the component/control containing the writer, not an inferred owner or a production hostname.

Before implementing a new write path, register its contract and pin its actual call site in a test. Test that the writer updates its own entity key and cannot update a sibling entity through that control. Check the JSON against current source so moved symbols, missing hosts/hooks, changed bindings, or unregistered writers fail. An existing multi-entity contract needs explicit review before its boundary changes.

## Foundation rules

- Hover and focus consume foundation tokens such as `--hover-ring`, `--hover-overlay`, and `--motion-hover`, or the repository's verified equivalents. Preserve visible keyboard focus.
- Hover changes color and border only, so controls stay put under the pointer: avoid transforms in `:hover` or `:active`, layout or size changes, and `transition: all`. Record justified existing exceptions; do not silently spread them.
- Interactive elements receive feedback; passive rows/cards do not. Selected states preserve fill and ink and add only a ring. Disabled and pending states receive no hover delta.
- Aim for at least 4.5:1 contrast for ordinary text and 3:1 for rings, card boundaries, and glyph-only icons. Measure actual painted foreground/background states. Record existing contrast debt as deferred; do not report it fixed without measurement.
- New font families/sizes, radius values, or pill/chip/badge/button hooks require a reasoned allowlist entry before implementation. Register new control hooks and variants in the element map. New foundation tokens also require review against the existing vocabulary.
- Reuse shared components with their documented hooks. Do not override their `display`, `flex-wrap`, or `height` locally to reconstruct the same element.
- Use an existing element as the trigger where it already serves the action; avoid parallel redundant controls. Do not reserve width with magic-number `min-width` or permit overflowing `white-space: nowrap` text.

## Baseline and ratchet checks

Use the target repository's language and test conventions. Suggested roles are `scripts/generate_design_system_baseline.*` and `tests/test_design_system_ratchets.*`; reuse existing checks instead of creating duplicates.

The generator reports measurements; it does not silently accept them. Ratchets compare the current identities and values with the reviewed baseline and reasoned allowlist. Fail on stale entries, unregistered additions, changed values, and new violations of foundation rules. Existing debt can only shrink: remove resolved entries and reasons, and do not widen its baseline to absorb regressions. A justified new design value belongs in the reviewed allowlist, separately from existing debt.

Pin the measurement scope so deleting an input, excluding a surface, or skipping an unsupported syntax cannot masquerade as an improvement. Keep write-contract checks conditional on actual writers. Do not add fake inventory entries or empty tests to claim enforcement.

## During UI work

1. Read relevant ontology entries, the element map, foundation rules, and write contracts before changing UI or a cross-module dependency that affects it. Verify the linked sources.
2. Reuse the canonical element and its registered hook/variant. Register an approved exception or new kind before implementation; do not bypass a shared component with a local layout override.
3. Treat a reported bug as a class of bug: inspect every sibling control of that kind on the affected surface and add an element-level assertion for each before declaring the surface fixed.
4. Update the map, affected ontology entries, baseline, allowlist, and tests in the same change as the UI. When commits are authorized, keep them in the same commit. Report retained debt and verification limits.

## Element-level verification

Use the project's existing browser runner or native UI equivalent. Add coverage only for control kinds and states that exist. A new runner or dependency requires approval.

- Wait until transitions and animations settle before measuring. Assert the settled box stays in place and dimensions, radius, border geometry, and font stay consistent while the intended ring, tint, or underline is actually painted.
- Exercise default, hover/focus, selected, disabled, and pending states where present. Assert passive elements have no hover delta and writers respect their entity boundary.
- Measure painted ink, clipping, and contrast on mounted controls. Container boxes alone cannot detect overflowing `nowrap` text or prove that feedback is visible.
- For emoji/glyph controls in a frame, verify painted-ink centering in every browser engine the team reviews. Use an emoji font stack; do not tune padding to one engine.
- Capture and inspect before-and-after screenshots as well as element assertions. Describe the visible change; a passing geometry assertion alone does not establish visual correctness.

Run the generator in comparison mode, ratchet and applicable write-contract checks, element-level checks, and the ontology link/symbol check. Report the actual commands and results. If tooling cannot measure a requirement yet, state the gap and any manual evidence; never present an unmeasured requirement as passed.
