# Handoff — PM map resolve pass: start at MAP-NATIVE-MOBILE-SURFACE — 11/12/2026

## Goal

Resolve every feature map, as far as feasible, **before** the cut plan is updated or any story
is written (P16, `project-management/src/02-STORIES/CUT-PLAN.md`, the `| P16 |` row). Cutting
then resumes at RULE-OWNERSHIP S-02 (US015), one story at a time under P1.

## Done

- **Archive readiness (P15), all on `dev` and pushed:**
  - `fe9f423e`: `sprint_members()` reads the `US### ✓` tick, and an unread row blocks the archive.
  - `9a48707f`: `pm-archive.sh` keeps a folder's name when re-pointing a link to it.
  - `7f05f6b5`: `pm-board.sh --check` admits an elided path's archive rewrite.
  - Records for all three are in `project-management/src/21-BUGS/BUG-PM-*-11-12-2026.md`. The
    first is `Verified`; the other two stay `Fixed` until CI passes on `dev`.
  - `5542cfa9`: the Owed edits to US007 and SPRINT-05/06.
  - `d3053a9f`: US001 to US014 archived with their story plans.
  - `8d7790bb`: SPRINT-01 to SPRINT-08 archived with their sprint plans.
- **P16, the resolve pass, settled across two grilling rounds:** `79eacfe9`, plus the branch rule
  in this handoff's commit.
  - **Scope:** every open node, plus one P4 round per `Complete` map, at the end.
  - **Charting maps:** the three still `Charting` are charted, resolved and appended to the cut plan.
  - **INSTRUCTION-DELIVERY:** its 15 non-blocking nodes are resolved too.
  - **Unsettleable nodes:** sent to `/prototype` or `/research`, and the map is marked waiting on them.
- **Memory:** Sam is the client, so client decisions are asked in grilling and never through
  `/to-questionnaire` (`.claude/MEMORY.md`, Project State).

## In-flight

**Nothing is mid-change.** The pass has not started.

**The order (P16):**

1. **First chain:** NATIVE-MOBILE-SURFACE → BUN-TOPOLOGY → INSTRUCTION-DELIVERY →
   FRAMEWORK-NEUTRAL-FOUNDATION → MUTATION-TESTING.
2. **Second chain:** NATIVE-DESIGN-TIER, its N-007 decided jointly with DESIGN-HANDOFF N-014 →
   DESIGN-HANDOFF.
3. **Then:** SCRIPT-GUARDS, SENTENCE-RULES.
4. **Then the three charting maps:** CLIENT-REQUIREMENTS-AND-FEEDBACK, PM-TOOL-NEUTRAL-SYNC,
   REPLIT-SURFACE.
5. **GENERATION-COVERAGE last.** PM-TOOL-NEUTRAL-SYNC N-004 and REPLIT-SURFACE N-015 re-key its
   72-case matrix.
6. **Then:** the P4 rounds for the `Complete` maps, then the cut-plan update. Both go on a branch
   of their own.

**Open counts, measured 11/12/2026 (Blocking / Frontier):**

| Map                          | Blocking | Frontier |
| ---------------------------- | -------- | -------- |
| NATIVE-MOBILE-SURFACE        | 9        | 21       |
| BUN-TOPOLOGY                 | 21       | 29       |
| INSTRUCTION-DELIVERY         | 0        | 15       |
| FRAMEWORK-NEUTRAL-FOUNDATION | 28       | 43       |
| MUTATION-TESTING             | 17       | 28       |
| NATIVE-DESIGN-TIER           | 12       | 15       |
| DESIGN-HANDOFF               | 14       | 27       |
| SCRIPT-GUARDS                | 2        | 2        |
| SENTENCE-RULES               | 4        | 4        |
| CLIENT-REQUIREMENTS          | 19       | 27       |
| PM-TOOL-NEUTRAL-SYNC         | 9        | 17       |
| REPLIT-SURFACE               | 12       | 20       |
| GENERATION-COVERAGE          | 5        | 8        |

**Cross-map edges** (lookup of 11/12/2026, each cited in the maps):

- **Blocking:**
  - MUTATION-TESTING N-042 waits on NATIVE-MOBILE N-020.
  - FRAMEWORK-NEUTRAL N-037 waits on BUN-TOPOLOGY N-003 and N-006.
  - FRAMEWORK-NEUTRAL N-038 waits on NATIVE-MOBILE N-008.
  - FRAMEWORK-NEUTRAL N-021 waits on INSTRUCTION-DELIVERY.
  - Seven DESIGN-HANDOFF nodes wait on NATIVE-DESIGN-TIER nodes (`MAP-DESIGN-HANDOFF.md:234-246`).
- **Holds on `Complete` maps' slices:**
  - BUN-TOPOLOGY holds 7 (`MAP-BUN-TOPOLOGY.md:235-237`).
  - NATIVE-MOBILE holds 5: ABSENCE S-04 and S-05, PIN-DETECT-MOVE S-09, UPSTREAM-TRACKING's mobile legs.

**Two things to watch:**

- **NATIVE-MOBILE's blocking count contradicts itself:** 9 in the header and gate (`:6`, `:246`), 11
  `yes` in the frontier, and 13 `⛔` in the slice table. The cut plan's section says to settle it at
  the map's next sitting. Do that first.
- **Old `pm/` branches:** `pm/framework-neutral-scope` (with a worktree at
  `../syntek-base-pm-framework-neutral-scope`) and `pm/replit-hive-compat` are fully merged into
  `dev`. They have nothing ahead and are not the branches for this pass. Ask Sam before removing
  either.

## Next

Cut `pm/resolve-native-mobile-surface` from `dev`. Reconcile
`project-management/src/01-FEATURE-MAPS/MAP-NATIVE-MOBILE-SURFACE.md`'s blocking count. Then run
`/wayfinder resolve MAP-NATIVE-MOBILE-SURFACE`, first batch.

## Next skills

- **To resolve:** `wayfinder` (resolve mode), `grill-with-docs` and `grilling`.
- **For unknowns:** `prototype` or `research`.
- **For branch, commit and PR to `dev`:** `git`. Push only on Sam's go-ahead.

## Artefacts

- **The cut plan:** `project-management/src/02-STORIES/CUT-PLAN.md`.
  - P14 to P16 are the `| P14 |` to `| P16 |` rows.
  - Each map's section is headed `## MAP-<NAME>`.
  - Archive readiness, now settled, is the `## Archive readiness — 10/12/2026` section.
- **The maps:** `project-management/src/01-FEATURE-MAPS/MAP-*.md`.
- **Wayfinder's own procedure:** `.claude/skills/wayfinder/SKILL.md` and
  `project-management/workflows/01-feature-map/`.
- **Branch rule:** `project-management/docs/git/BRANCHES-AND-WORKTREES.md`, the `pm/` prefix.
