# Handoff — MAP-NATIVE-DESIGN-TIER resolve: N-007 settled, next round N-008 to N-010 — 21/12/2026

## Goal

Resolve every feature map, as far as feasible, before the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md:90`). The current map is
MAP-NATIVE-DESIGN-TIER. Its batch 1 opened with N-007, settled jointly with N-014 on
MAP-DESIGN-HANDOFF; the rest of batch 1 (N-008, N-009, N-010) is next.

## Done

- **Branch `pm/resolve-native-design-tier`**, cut from `dev` at `14d22426`, carrying one commit
  (round 1, below) and pushed. Both maps and this handoff are in it.
- **Host (20/12):** `~/.cache/cargo-target` and `~/.cache/cargo-target-fresh-20-12` were deleted on
  Sam's word, so the next Rust build is cold. Sam said not to delete the merged branches. A
  measurer's `nix-store --query --roots` pruned dangling auto-GC-root links (no store paths
  deleted); this was disclosed to Sam.
- **RESOLVE Step 1 (re-measure)**, done 20/12. The evidence is kept outside the repo at
  `~/.local/share/syntek-base-evidence/20-12-2026/`:
  - `REMEASURE-NATIVE-DESIGN-TIER-SUMMARY.txt`;
  - `REMEASURE-NATIVE-DESIGN-TIER-journal.jsonl`.
- **Grilling round 1 was answered and recorded on 21/12.** Answers: Q1 = 2, Q2 = 1, Q3 = 1,
  Q4 = 2, Q5 = 1, Q6 = 1.
  - **N-007 resolved** (`MAP-NATIVE-DESIGN-TIER.md:215`). MAP-CLAUDE-DESIGN-HANDOFF retires by a
    new `Superseded` map status, then archive. S-01's story adds the value to the completion
    skill, `pm-lib.sh` `MAP_STATUSES` and `pm-archive.sh` / `pm-board.sh --check`, then archives
    the map. No ADR is amended.
  - **Carry-over.** MAP-DESIGN-HANDOFF adopts N-004, N-005, N-007, N-012, N-014, N-015, N-017 and
    N-023. N-006 passes to N-014 on this map and N-016 to N-016 on this map; the rest are void.
  - **Reversals.** The generator Out row rides S-03; the `08-wireframes/STEPS.md:79-80` start
    rides S-04.
  - **Citation repair** covers only what misleads, `CUT-PLAN.md` and MAP-DESIGN-HANDOFF. It is
    part of S-01's acceptance.
  - **Twin N-014 resolved** (`MAP-DESIGN-HANDOFF.md:182`).
  - **The Playwright blocker retired** on N-013 here and on N-018 on MAP-DESIGN-HANDOFF.
    `render-slop.sh --self-test` passed on 1.64.0 / Chromium 1248.
  - **Re-measured facts applied** to both maps: the register count, D50 shipped, the GitHub
    identity facts, MUTATION/FN cross-references, F-08, the obsolete index-row note, and line
    drifts.
  - **Counters.** MAP-NATIVE-DESIGN-TIER is at 14 open / 11 blocking / 13 resolved, recorded as
    RESOLVE sitting 2. MAP-DESIGN-HANDOFF is at 26 / 13 / 15, recorded as sitting 1. Both maps
    are still `Resolving`.
  - **Session logs:** `MAP-NATIVE-DESIGN-TIER.md:366` and `MAP-DESIGN-HANDOFF.md:353`.
- **`pm-board.sh --check` passes:** all 8 boards are current, so no `--write` was needed.

## In-flight

- **Nothing is half-edited.** Round 1 is recorded, committed and pushed to
  `origin/pm/resolve-native-design-tier` (no PR raised yet).
- **Known stale text, held by P16.** These are deliberately not repaired now, because the repair
  is S-01's acceptance and P16 holds CUT-PLAN edits until the maps resolve:
  - `CUT-PLAN.md:773` (the S-01 row) still says S-01 amends the ADR;
  - `CUT-PLAN.md:537-540` still frames `Superseded` as a "may".
- **Map anchors:**
  - MAP-NATIVE-DESIGN-TIER: Resolved `:200`, Slices `:225`, Frontier `:249`, batches `:255`,
    N-008 `:262`, N-009 `:263`, N-010 `:264`, Session log `:357`, Gate to stories `:370`.
  - MAP-DESIGN-HANDOFF: Frontier `:221`, batches `:227`, Session log `:344`.

## Next

Open grilling round 2 on MAP-NATIVE-DESIGN-TIER, covering N-008, N-009 and N-010
(`MAP-NATIVE-DESIGN-TIER.md:262-264`). First re-check each node's cells against the tree, then ask
the whole round at once, opening with Settled lines. Sam answers by number.

## Next skills

- `wayfinder` (RESOLVE Steps 3-6), `grill-with-docs` and `grilling`.
- `git` for the commit and PR. Commit and push only on Sam's word.
- Earlier notes still hold:
  - `gh` PR commands need `GH_TOKEN="$(gh auth token --user Syntek-Studio)"`; the default login
    is now `SamBailey6194`;
  - stacked PRs need their base switched to `dev` before they merge;
  - a fresh worktree needs its own `.venv` and `node_modules` until FN N-073 ships.

## Open questions

- Raise again: is S-17 (FN N-073, interim worktree provisioning) an exception to P16's hold on
  story cutting?

## Artefacts

- **Maps:** `project-management/src/01-FEATURE-MAPS/MAP-NATIVE-DESIGN-TIER.md`,
  `MAP-DESIGN-HANDOFF.md` and `MAP-CLAUDE-DESIGN-HANDOFF.md` (stays `Complete` until S-01 ships);
  the board is `FEATURE-MAPS-BOARD.md`.
- **Plan:** `project-management/src/02-STORIES/CUT-PLAN.md`.
- **ADRs:** `project-management/src/15-DECISIONS/ADR-US010-REGISTER-INDEXES-ARE-GENERATED-BOARDS-19-11-2026.md`;
  the superseded one is `15-DECISIONS/archive/ADR-US010-MAP-STATUS-IS-AN-ENUM-PREFIX-21-09-2026.md`.
- **Status vocabulary:** `.claude/skills/completion/SKILL.md:98-103`;
  `project-management/src/00-ASSETS/scripts/pm-lib.sh:65`; `pm-archive.sh`.
- **Evidence:** `~/.local/share/syntek-base-evidence/20-12-2026/` (this re-measure) and
  `17-12-2026/` (the MUTATION-TESTING tracers).
- **Environment:** Sam's dev stack (`project_slug-dev-*`) is running; never touch it. Never read
  the live env files in `code/src/env/`.
