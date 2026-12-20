# Handoff — PM map resolve pass: MUTATION-TESTING done, NATIVE-DESIGN-TIER next — 20/12/2026

## Goal

Resolve every feature map, as far as feasible, before the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md:90`). MAP-MUTATION-TESTING reached
`Blockers Clear` this session; the next map is MAP-NATIVE-DESIGN-TIER.

## Done

**Branch `pm/resolve-mutation-testing` at `ae16f3e7`, pushed.** It sits on top of
`pm/resolve-bun-topology`, which sits on `pm/resolve-framework-neutral-foundation`. **None of the
three is merged into `dev`, and no PR is raised for any of them.**

- `1910370f` — N-050 (tracer), N-052 (cosmic-ray verdict mapping, four switch criteria), N-022 (no
  persistent cache), N-023 (one changed-line scope, computed by the runner against the merge-base);
  adds the 14/12 handoff.
- `0e50b01b` — N-051 by tracer (Bruno and Playwright run against cosmic-ray mutants, one fresh
  server per mutant); N-054 opened; `GAPS.md` 17/12/2026: the first page added to `OVERFLOW_PAGES`
  breaks e2e collection.
- `ae16f3e7` — N-018 by tracer (runtime; cosmic-ray's cost follows the suite's length); N-027 (no
  score; full run 120 min, diff 15 min); N-054 (which mutants the served suites get, and what
  counts as a kill there; amends N-052 for them). **Status `Blockers Clear`: 16 open, 0 blocking,
  38 resolved; every slice S-01 to S-12 can be cut.** Board regenerated.
- Map: `project-management/src/01-FEATURE-MAPS/MAP-MUTATION-TESTING.md` (Resolved decisions from
  `:125`; session log near the end; `## Gate to stories` all ticked).
- Pruned `handoffs/HANDOFF-PM-MAP-RESOLVE-FRAMEWORK-NEUTRAL-13-12-2026.md` and
  `handoffs/HANDOFF-PM-MAP-RESOLVE-MUTATION-TESTING-14-12-2026.md`, both resumed and finished.

**Evidence (outside the repo):** `~/.local/share/syntek-base-evidence/17-12-2026/` — `n051/`,
`n051-skeptic/`, `n051-results.jsonl`, `n018/` (with `RESUME.md` and the full harness in
`spike-scripts/`), `n018-skeptic/`, `workflow-script.js`.

## In-flight

- **Merging.** Sam's rule (P16 branches, `CUT-PLAN.md:90`): each map is resolved on its own
  `pm/resolve-<map>` branch, cut from `dev` and merged back by PR. FN, Bun and MUTATION-TESTING
  are stacked and unmerged; whether to raise one PR per branch in order or to merge them some
  other way is Sam's call, not yet asked.
- Nothing else is open on MUTATION-TESTING. Its 16 remaining nodes are build nodes.

## Next

Ask Sam how the three stacked branches reach `dev`. Then cut `pm/resolve-native-design-tier` from
`dev` and start RESOLVE on MAP-NATIVE-DESIGN-TIER: re-measure first (wayfinder RESOLVE Step 1), then
take N-007 jointly with MAP-DESIGN-HANDOFF N-014.

- **MAP-NATIVE-DESIGN-TIER:** `Resolving`, 15 open, 12 blocking, 12 resolved, 5 slices. N-007 at
  `project-management/src/01-FEATURE-MAPS/MAP-NATIVE-DESIGN-TIER.md:243`, which covers retiring
  MAP-CLAUDE-DESIGN-HANDOFF into MAP-DESIGN-HANDOFF. Its target ADR moved: the ADR it names is
  archived and frozen, so its successor
  `ADR-US010-REGISTER-INDEXES-ARE-GENERATED-BOARDS-19-11-2026.md` is the one to amend.
- **MAP-DESIGN-HANDOFF:** `Resolving`, 27 open, 14 blocking. N-014, the carry-over of
  MAP-CLAUDE-DESIGN-HANDOFF's 23 decisions, is at
  `project-management/src/01-FEATURE-MAPS/MAP-DESIGN-HANDOFF.md:236`. Its leaning disagrees with
  NATIVE-DESIGN-TIER's on some items; settle them in the joint sitting.
- P15 (`CUT-PLAN.md:89`) deferred CLAUDE-DESIGN-HANDOFF's retirement route to this joint N-007 /
  N-014 sitting.

**After that, the P16 order:**

1. DESIGN-HANDOFF.
2. SCRIPT-GUARDS, then SENTENCE-RULES.
3. The three charting maps.
4. GENERATION-COVERAGE.
5. The P4 rounds.
6. The cut-plan update.

## Next skills

- **To resolve:** `wayfinder` (RESOLVE), `grill-with-docs` and `grilling`. Ask the whole
  frontier in one round, opening with `Settled` lines.
- **For tracers:** run them as a Workflow, one tracer plus an independent skeptic, one after the
  other. Use scratch copies via `git archive` and compose defaults (no env file), and put every
  docker or test call in a spike script.
  - Check the host is quiet first. Sam's other Playwright work skewed N-018 on 17/12.
  - Expect long runs: N-018 took two sittings, one of them overnight.
- **For commits:** `git`. Commit and push only when Sam says so; he answers grilling rounds by
  number and gives the commit go-ahead separately.
- Section 2.6 handoff thresholds apply.

## Artefacts

- **Maps:** `MAP-MUTATION-TESTING.md`, `MAP-NATIVE-DESIGN-TIER.md` and `MAP-DESIGN-HANDOFF.md`,
  all in `project-management/src/01-FEATURE-MAPS/`; the board is `FEATURE-MAPS-BOARD.md` in the
  same folder.
- **Plan:** `project-management/src/02-STORIES/CUT-PLAN.md` (P15 `:89`, P16 `:90`).
- **Research:** `research/MUTATION-TESTING.md`.
- **Registers:** the `GAPS.md` entries of 14/12/2026 (three) and 17/12/2026 (`OVERFLOW_PAGES`).
- **Environment notes:**
  - `gh` needs `GH_TOKEN="$(gh auth token --user Syntek-Studio)"` for PR commands.
  - Sam's dev stack (`project_slug-dev-*`) is running; never touch it.
  - Live env files sit untracked in `code/src/env/`; never read them.
