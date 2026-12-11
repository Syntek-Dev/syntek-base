# Handoff — PM map resolve pass: start at MAP-INSTRUCTION-DELIVERY — 11/12/2026

## Goal

Resolve every feature map, as far as feasible, **before** the cut plan is updated or any story
is written (P16, `project-management/src/02-STORIES/CUT-PLAN.md`, the `| P16 |` row). Each map is
resolved on its own `pm/resolve-<map>` branch cut from `dev`. A node no session can settle is
parked, and the pass moves on.

## Done

Two maps resolved as far as they can go this pass. Both branches are committed, **not pushed and
not merged**; push, PR and merge each wait on Sam's go-ahead.

- **`pm/resolve-native-mobile-surface`** (4 commits on `dev`, head `2e11c9cc`).
  `MAP-NATIVE-MOBILE-SURFACE.md` reads **17 resolved, 5 open, all blocking, every one waiting on
  another map**:
  - **On MAP-REPLIT-SURFACE N-022:** N-001, N-002 and N-003. S-01 (retire React Native) is held;
    their answers stay on their rows as provisional.
  - **On the uncharted `MAP-FORGE-MIGRATION`:** N-006 and N-007.
  - **Decisions that change other maps:**
    - **React Native is offered on Replit-targeted projects only** (Sam, Q17). It is charted as
      MAP-REPLIT-SURFACE N-022 and S-06. Standing preference 2, the FN D1 edge and the FN
      React Native out-of-scope row are all amended.
    - **The guide families are a shared core plus a file per platform.** This covers tokens,
      accessibility and coding principles. The shared cores ship on Copier's first OR gate,
      `INCLUDE_ANDROID or INCLUDE_IOS`.
  - **Edges recorded:** FN N-038 (the trees are `code/src/kotlin/` and `code/src/swift/`), and
    MAP-MUTATION-TESTING N-040 and N-042 (N-020's test frameworks).
  - **`GAPS.md` entries on this branch:**
    - the forge migration has no map;
    - the orphan audit cannot see `code/src/`.
- **`pm/resolve-bun-topology`** (3 commits on `dev`, head `1904e67f`). `MAP-BUN-TOPOLOGY.md`
  reads **9 resolved, 21 open, 14 blocking**, and the map is **waiting on tracer run 3**:
  - **Resolved:**
    - N-002, the spike bar: all or nothing on Linux.
    - N-003, the parity bar, widened to **six repo checks**.
    - N-004: lands after NATIVE-MOBILE S-01 and REPLIT N-022.
    - N-005: a shared CI action.
    - N-014: the 7-day cooldown.
    - N-019: the pin is `packageManager`, exact.
    - N-008: override parity on the web graph.
    - N-010: the web update path.
  - **Q1's Node boundary was restated:** Node is kept only for React Native on a Replit target.
  - **Tracer runs 1 and 2:** run on Bun 1.4.5, now on the host through nix-config. Each run was
    reviewed by an independent skeptic. Evidence is under the map's _Frontier notes_.
  - **The research note is corrected:** `research/BUN-PACKAGE-MANAGER-CONTRACTS.md` has a new
    _Corrections_ section. Two of its rows are refuted on 1.4.5.
  - **`GAPS.md` entries on this branch:**
    - the web-only `pnpm-lock.yaml` carries a mobile importer;
    - `dependency-drift.sh` gives a false clean on an unparseable `package.json`;
    - the `check-security.sh` severity grep is dead;
    - `v7.7.0-pm-boards` ran twice in one update.

## In-flight

**Nothing is mid-change.** Both branches are clean, and this handoff file is the only new file.

**Two open threads to carry:**

- **Bun tracer run 3** is specified at `project-management/src/01-FEATURE-MAPS/MAP-BUN-TOPOLOGY.md`,
  the _Tracer run 2_ block under _Frontier notes_. It needs:
  - **N-006:** both locks resolved in one sitting.
  - **N-009:** a pnpm control for the peer case.
  - **N-012:** the Bruno suite against the test stack, plus an Ubuntu CI leg. The CI leg needs a
    pushed throwaway branch, on Sam's go-ahead.

  Run it after the pass, or when Sam asks.

- **Merging the two branches into `dev`:**
  - Both append entries to the end of `GAPS.md`, so the second PR will conflict there. Keep both
    sides' entries.
  - NATIVE-MOBILE also edits `MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md`, `MAP-REPLIT-SURFACE.md` and
    `MAP-MUTATION-TESTING.md`. The Bun branch does not touch those files.

**Unchanged from the last handoff:** `pm/framework-neutral-scope` (with its worktree at
`../syntek-base-pm-framework-neutral-scope`) and `pm/replit-hive-compat` are fully merged into
`dev`. Ask Sam before removing either.

## Next

Cut `pm/resolve-instruction-delivery` from `dev`. Re-measure
`project-management/src/01-FEATURE-MAPS/MAP-INSTRUCTION-DELIVERY.md`'s 15 non-blocking nodes,
then run `/wayfinder resolve MAP-INSTRUCTION-DELIVERY`, first batch.

**The remaining P16 order:**

1. INSTRUCTION-DELIVERY, then FRAMEWORK-NEUTRAL-FOUNDATION, then MUTATION-TESTING.
2. NATIVE-DESIGN-TIER, whose N-007 is decided jointly with DESIGN-HANDOFF N-014. Then
   DESIGN-HANDOFF.
3. SCRIPT-GUARDS, then SENTENCE-RULES.
4. The three charting maps: CLIENT-REQUIREMENTS-AND-FEEDBACK, PM-TOOL-NEUTRAL-SYNC and
   REPLIT-SURFACE. REPLIT's N-022 now unblocks NATIVE-MOBILE S-01 and Bun's mobile legs.
5. GENERATION-COVERAGE last.
6. Then the P4 rounds for the `Complete` maps, then the cut-plan update.

`MAP-FORGE-MIGRATION` must be charted after the pass.

## Next skills

- **To resolve:** `wayfinder` (resolve mode), `grill-with-docs` and `grilling`.
- **For unknowns:** `research` and `prototype`.
- **For branch, commit and PR to `dev`:** `git`.
- **For the four defects in `GAPS.md`:** `bugfix`, but only when Sam asks.

## Lessons from this session

- **Scope any row filter to its section.** A frontier-row filter run over the whole map also
  dropped the new Resolved rows. That defect was fixed in `b0224311`.
- **The formatter changes what a regex will match.** It re-pads table rows and wraps long
  paragraphs, so match a run of spaces before each `|` and across lines.
- **`template-update.sh` finds its project root from where the script lives.** Run the
  **generated project's own copy**, never the repo's.
- **A tracer must run against the destination's shape, not today's template.** Have an
  independent skeptic review the verdict before any decision leans on it.

## Artefacts

- **The cut plan:** `project-management/src/02-STORIES/CUT-PLAN.md`. P14 to P16 are the
  `| P14 |` to `| P16 |` rows, and each map's section is headed `## MAP-<NAME>`.
- **The maps:** `project-management/src/01-FEATURE-MAPS/MAP-*.md`. Each map's _Session log_
  records this session's rounds.
- **The research note:** `research/BUN-PACKAGE-MANAGER-CONTRACTS.md`, its _Corrections_ section.
- **Wayfinder's own procedure:** `.claude/skills/wayfinder/SKILL.md` and
  `project-management/workflows/01-feature-map/`.
- **Branch rule:** `project-management/docs/git/BRANCHES-AND-WORKTREES.md`, the `pm/` prefix.
- **Superseded:** `handoffs/HANDOFF-PM-MAP-RESOLVE-PASS-11-12-2026.md`. Prune it once this
  handoff's work resumes.
