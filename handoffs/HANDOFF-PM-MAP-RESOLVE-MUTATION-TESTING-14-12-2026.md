# Handoff — PM map resolve pass: MUTATION-TESTING, after FN N-037 and Bun N-012/N-015 — 14/12/2026

## Goal

Resolve every feature map, as far as feasible, before the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md`, the `| P16 |` row). This session
finished MAP-FRAMEWORK-NEUTRAL-FOUNDATION's blocking nodes, settled two Bun nodes, and took
MAP-MUTATION-TESTING from 28 open / 17 blocking to 22 open / 6 blocking.

## Done

**Branches (all pushed unless noted):**

- `pm/resolve-framework-neutral-foundation` at `79eb6421`: Sam said it is finished.
  - `3ec7b9d7` — `GAPS.md`: the pre-PR gate checks the session's checkout, and fires on text.
  - `79eb6421` — **FN N-037 settled.** JavaScript offers Bun, pnpm and npm; one neutral
    supply-chain policy per ecosystem; a verb-based helper library;
    `package_manager_<ecosystem>` keys. **FN has 0 blocking nodes.**
- `pm/resolve-bun-topology` at `870aa747`: FN merged in at `b18cb2b3`.
  - `0b13bbc2` and `02d9cfe6` — **Bun N-012 settled:** Linux parity holds, and the call sites
    go to S-02.
  - **Bun N-015 settled:** a root `supply-chain/` directory, one TOML file per ecosystem, with a
    drift gate.
  - `870aa747` — `GAPS.md`: `shipped-readme.sh` counts a directory holding only ignored files.
  - Bun map: 18 open, 11 blocking. Nothing is takeable until MAP-REPLIT-SURFACE N-022.
- `pm/resolve-mutation-testing`: branched from the Bun branch and **checked out here**.
  - `90bb0429`, `8f10aee9`, `d2b70af1` and `2053f0ea` carry the MUTATION-TESTING settlements
    and a `GAPS.md` entry: `server.sh` has no `.example` fallback, so an AI tracer cannot run
    it.

**MUTATION-TESTING settled this session** (rows under `## Resolved decisions`,
`project-management/src/01-FEATURE-MAPS/MAP-MUTATION-TESTING.md:125`):

- **Every maintained profile gets a leg:** N-005 amended, and N-043 adds C/C++. There is one
  slice per language, S-07 to S-11, with build nodes N-045 to N-049.
- **N-019, the contract:** exit 0 means pass or not-applicable, 1 fail, 2 could-not-look. The
  report uses the Stryker schema. The verbs are `run`, `report` and `show`; there is no `apply`.
- **N-030, N-024, N-025, N-026, N-028 and N-029.**
- **N-042 and N-044, the tools:** Gremlins, Infection, StrykerJS, Mull, mutflow and Muter.
- **N-015, by tracer:** the config lives in `code/src/django/setup.cfg`.
- **N-041:** the Rust leg unsets `CARGO_TARGET_DIR`.
- **N-016 and N-017, by tracer:** imports are fixed in `setup.cfg` alone, and each child gets its
  own test database.
- **N-020: cosmic-ray replaces mutmut,** and mutmut stays as the interim leg. This opened N-050
  to N-053 and S-12.
- **N-021:** all tests run against every mutant. Bruno and Playwright run only in the scheduled
  full run.
- The FN N-018 row now has a mutation-leg row, recorded as an edge from MUTATION-TESTING N-043.

**Evidence (outside the repo):** `~/.local/share/syntek-base-evidence/14-12-2026/`, folders
`n015`, `n041`, `n016-n017` and `n050`, each with a `-skeptic` twin.

## In-flight

- **Uncommitted:** the N-050 settlement in `MAP-MUTATION-TESTING.md`. It covers the N-050
  Resolved row (after N-020), the 14/12 N-050 session-log row (`:309` onward), and the header
  counts (22 open, 6 blocking, 31 resolved). Lint passes. Commit it first.
- **A round is out and unanswered:**
  - **N-052** (`:234`). Q1 is cosmic-ray's verdict mapping; the recommendation is the
    phase-hook mapping with its run guards. Q2 is what "proven" means before mutmut retires;
    the recommendation is all four: verdict parity in a generated tree, the guards, the runtime
    budget, and N-028's proof.
  - **N-022** (`:215`). Q3 is the cache; the recommendation is no persistent cache. mutmut's
    runner deletes `mutants/` and `norecursedirs` guards against it; cosmic-ray's store lives
    in a per-run directory.
  - **Call made, not objected to:** cosmic-ray's worker count defaults to the CPU count, each
    worker with its own copy, port and absolute database name.
- **Waiting on that round:** N-023 (`:216`), diff scoping, which depends on N-022.
- **Tracers still to run:** N-051 (`:233`) and N-018 (`:214`). N-027 (`:217`) waits on N-018.
- **Not done:** pruning `handoffs/HANDOFF-PM-MAP-RESOLVE-FRAMEWORK-NEUTRAL-13-12-2026.md`.
  Its work has resumed, so it can go.

## Next

Commit the N-050 recording to `pm/resolve-mutation-testing` and push. Then put the N-052 Q1/Q2
and N-022 Q3 round back to Sam, verbatim from the last message, and record the answers.

**After that, the MUTATION-TESTING order:**

1. N-023, diff scoping. For mutmut, mutant-name globs come from the diff; for cosmic-ray, from
   `cr-filter-git`. An empty diff is not-applicable with a reason.
2. N-051 tracer: Bruno and Playwright against cosmic-ray mutants.
3. N-018 tracer: runtime. It is likely PARTIAL, because no realistic generated project exists
   (SL-1).
4. N-027: what replaces the score.
5. Advance the map status, then run `pm-board.sh --write`.

**Then the P16 order:**

1. NATIVE-DESIGN-TIER (its N-007 with DESIGN-HANDOFF N-014), then DESIGN-HANDOFF.
2. SCRIPT-GUARDS, then SENTENCE-RULES.
3. The three charting maps.
4. GENERATION-COVERAGE.
5. The P4 rounds.
6. The cut-plan update.

## Next skills

- **To resolve:** `wayfinder` (RESOLVE), `grill-with-docs` and `grilling`.
- **For tracers:** run them as a Workflow, one tracer agent plus an independent skeptic, using
  the briefs in the scripts under `~/.claude/projects/.../workflows/scripts/`. Their rules are
  scratch copies via `git archive`, compose defaults (no env file), and spike scripts for every
  docker or test invocation.
- **For commits:** `git`.
- Section 2.6 handoff thresholds apply.

## Artefacts

- **Maps:** `project-management/src/01-FEATURE-MAPS/MAP-MUTATION-TESTING.md`,
  `MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md` (N-018 and N-037), and `MAP-BUN-TOPOLOGY.md` (N-012,
  N-015 and the edges).
- **Research:** `research/MUTATION-TESTING.md`. Its PY section is pinned to mutmut 3.8.0; the
  lock is 3.8.1 and the latest is 3.10.0.
- **Registers:** `GAPS.md` entries of 14/12/2026:
  - the pre-PR gate checks the wrong tree and fires on text;
  - a directory of ignored files counts as shipping;
  - `server.sh` has no `.example` fallback.
- **Environment notes:**
  - Live env files sit untracked in `code/src/env/`; they came from the FN env move.
  - `gh` needs `GH_TOKEN="$(gh auth token --user Syntek-Studio)"` for PR commands.
  - Sam's dev stack (`project_slug-dev-*`) is running; never touch it.
