# Handoff — MAP-DESIGN-HANDOFF batches 1 and 2 settled; next, batch 3 (N-011) — 21/12/2026

## Goal

Resolve every feature map, as far as feasible, before the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md:90`). MAP-DESIGN-HANDOFF is the map in
hand, on branch `pm/resolve-design-handoff` (cut from `dev` at `8eeeead8`, after PR #56 merged).

## Done

- **Batch 1 — N-009, N-010, N-012** (`60a28c7e`). Re-measured by three read-only agents, plus a
  `${VAR}` probe in an isolated HOME. The outcomes:
  - "narrowly" is a role-and-direction rule; the narrow tools are out only;
  - N-006 is amended: Claude Design and Adobe Express become "other", so N-022 and N-035 are void
    and F-05 is cleared;
  - the copier wiring: `[none]`, floor 9.8.0, two renders plus a negative one;
  - the guides live in `how-to/src/DESIGN-HANDOFF/`, on the house spine.
- **`GAPS.md` in the same commit:** three entries appended, two re-measured.
- **Batch 2 — N-013** (`4213c70b`):
  - the register is a shipped skeleton, `how-to/src/DESIGN-HANDOFF/REGISTER.md`, gated row-free in
    syntek-base;
  - row states are owned by the `completion` skill;
  - the scratch folder is `returns/`; F-01 is answered;
  - comment decisions go into the `*-CONSOLIDATED` record;
  - an edge to MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK N-014 and N-015 is recorded on both maps.
- **Both commits are pushed.** The merged repin worktree `deps-playwright-1-65` was removed; its
  branch was kept.
- **The previous handoff was pruned** in this change.

## In-flight

- **Nothing is half-edited.** The map stands at 19 open, 8 blocking, 20 resolved
  (`project-management/src/01-FEATURE-MAPS/MAP-DESIGN-HANDOFF.md:11`).
- **Takeable now:** N-011, N-015, N-019, N-021, N-024, N-037 (`MAP-DESIGN-HANDOFF.md:267`).
  Remaining batches are listed at `:238`.
- **No PR is open** for `pm/resolve-design-handoff`. Raise it into `dev` when the map is resolved,
  or when Sam asks.
- **Stale text left deliberately (P16):** `CUT-PLAN.md` still shows DESIGN-HANDOFF's old counts.

## Next

Open batch 3 on MAP-DESIGN-HANDOFF with N-011 (settings posture, `MAP-DESIGN-HANDOFF.md:247`). First
re-measure `.claude/settings.json` (`DesignSync` deny `:170`, `disableBundledSkills` `:279`,
`disableArtifact` `:280`, `ClaudeDesign` not denied) with read-only agents, then ask the whole round
at once, opening with Settled lines. Claude Design is no longer offered (N-009), so only the
repository's own keys remain.

## Next skills

- `wayfinder` (RESOLVE), `grilling` and `grill-with-docs`; `prototype` for any probe.
- `git` for commits. Commit and push only on Sam's word.
- Working notes that still hold:
  - a markdown table cell must never contain a literal `|`;
  - match a table's column count; MD056 blocked one commit this session;
  - lint each file with `code/src/scripts/syntax/lint.sh --file-type markdown --path <file>`;
  - give `git push` a 10-minute timeout;
  - `gh` needs `GH_TOKEN="$(gh auth token --user Syntek-Studio)"`.

## Open questions

- Raise again: is S-17 (FN N-073, interim worktree provisioning) an exception to P16's hold on
  story cutting?

## Artefacts

- **Maps:**
  - `project-management/src/01-FEATURE-MAPS/MAP-DESIGN-HANDOFF.md` — session log rows for batches 1
    and 2;
  - `MAP-NATIVE-DESIGN-TIER.md` (Complete);
  - `MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK.md` (Charting; edge in Notes);
  - `MAP-CLAUDE-DESIGN-HANDOFF.md` (Complete; its N-017 amended from here).
- **Research:** `research/DESIGN-HANDOFF-TARGETS.md`, `research/NATIVE-DESIGN-TIER-TOOLING.md`.
- **Re-measure reports:** run journals for `wf_8dd3abf3-21a` (batch 1) and `wf_42c073a5-ff3`
  (batch 2), under this session's workflow directory.
- **Environment:** Sam's dev stack is running; never touch it. Never read the live env files in
  `code/src/env/`.
