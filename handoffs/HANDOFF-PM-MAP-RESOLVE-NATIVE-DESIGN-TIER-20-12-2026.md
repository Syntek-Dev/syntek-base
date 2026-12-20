# Handoff — PM map resolve pass: three maps merged, NATIVE-DESIGN-TIER next — 20/12/2026

## Goal

Resolve every feature map, as far as feasible, before the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md:90`). FRAMEWORK-NEUTRAL-FOUNDATION,
BUN-TOPOLOGY and MUTATION-TESTING are resolved and merged into `dev`. The next map is
MAP-NATIVE-DESIGN-TIER.

## Done

**Everything is on `dev` at `0f0935dc`. No PR is open.**

- **#50 `fix/pr-gate-baseline`** cleared the pre-PR gate's failures that stood on `dev`:
  - `semver` floored per major in `pnpm-workspace.yaml` (GHSA-rfgr-cjwv-66j6);
  - the yanked `owned_ttf_parser` 0.25.1 → 0.25.3, with `ab_glyph` 0.2.32 → 0.2.33 alongside
    (0.25.3 makes a field private that 0.2.32 reads);
  - `doc-references.sh` findings in `pm-boards.sh` and `pm-lib.sh`;
  - `check-template-parsers.sh` now reports a tool that is installed but will not run as "could not
    look", with its own footer, and still fails.
- **#51, #52 and #53** merged the three resolve branches in stack order, after each was rebased
  onto the new `dev`. Two merge commits that the rebase had to replay conflicted (`CHANGELOG.md`:
  both sides kept; `GAPS.md`: the original merge's resolution reused, after checking that neither
  side had changed since).
- **FN N-072 settled** (Sam, 20/12/2026: a, a, a with b, a, a). A worktree's env files are built
  from `code/src/env/.env.*.example`:
  - secrets are random per worktree; names, hosts and ports come from the slug and story number;
  - an existing file is never overwritten, only its missing keys added, listed by name;
  - each key's recipe is declared in the profile manifest; the interim script hard-codes Django's;
  - one verb provisions any checkout.

  It opened **N-073** (the interim Django script under `code/src/scripts/development/`) and
  **S-17** (Interim worktree provisioning). The FN map now reads 22 open, 0 blocking, 51 resolved,
  17 slices.

- **Host repairs:**
  - Both rustup toolchains were reinstalled: their binaries pointed at a glibc path a Nix garbage
    collection had removed. Nightly's `llvm-tools`, `rust-docs` and the `x86_64-pc-windows-msvc`
    target were restored; the old component list was cut off, so others may be missing.
  - Sam's dev stack was rebuilt and now runs Django 6.1.4.

## In-flight

Nothing on a branch. Housekeeping Sam has not yet ruled on:

- **`~/.cache/cargo-target`** still holds build scripts linked against the removed glibc, so any
  Rust build using it fails with "could not execute process … build-script-build". Clearing it is
  Sam's call (the Nix source policy: remove target artefacts only when authorised). Until then, run
  Rust scripts with `CARGO_TARGET_DIR="$HOME/.cache/cargo-target-fresh-20-12"`, the directory the
  20/12 runs used.
- **Merged branches still exist** locally and on origin:
  - `fix/pr-gate-baseline`, `pm/resolve-framework-neutral-foundation`, `pm/resolve-bun-topology`
    and `pm/resolve-mutation-testing`;
  - plus older local `pm/resolve-instruction-delivery` and `pm/resolve-native-mobile-surface`.

  The repository has "delete branch on merge" off. Delete them only on Sam's word.

## Next

Cut `pm/resolve-native-design-tier` from `dev` and start RESOLVE on MAP-NATIVE-DESIGN-TIER:
re-measure first (wayfinder RESOLVE Step 1), then take N-007 jointly with MAP-DESIGN-HANDOFF N-014.

- **MAP-NATIVE-DESIGN-TIER:** `Resolving`, 15 open, 12 blocking, 12 resolved, 5 slices. N-007 is at
  `project-management/src/01-FEATURE-MAPS/MAP-NATIVE-DESIGN-TIER.md:243`. It covers retiring
  MAP-CLAUDE-DESIGN-HANDOFF into MAP-DESIGN-HANDOFF. Its target ADR moved: the ADR it names is
  archived and frozen, so amend its successor,
  `ADR-US010-REGISTER-INDEXES-ARE-GENERATED-BOARDS-19-11-2026.md`.
- **MAP-DESIGN-HANDOFF:** `Resolving`, 27 open, 14 blocking. N-014, the carry-over of
  MAP-CLAUDE-DESIGN-HANDOFF's 23 decisions, is at
  `project-management/src/01-FEATURE-MAPS/MAP-DESIGN-HANDOFF.md:236`. Its leaning disagrees with
  NATIVE-DESIGN-TIER's on some items; settle them in the joint sitting.
- P15 (`CUT-PLAN.md:89`) deferred CLAUDE-DESIGN-HANDOFF's retirement route to this joint
  N-007 / N-014 sitting.

Line numbers were measured before #51 to #53 merged; re-grep the anchors.

**After that, the P16 order:**

1. DESIGN-HANDOFF.
2. SCRIPT-GUARDS, then SENTENCE-RULES.
3. The three charting maps.
4. GENERATION-COVERAGE.
5. The P4 rounds.
6. The cut-plan update.

S-17 (FN N-073) is cuttable now, but P16 holds story cutting until the maps are resolved. Raise
with Sam whether S-17 is an exception, because every new worktree hits the gaps it closes.

## Next skills

- **To resolve:** `wayfinder` (RESOLVE), `grill-with-docs` and `grilling`. Ask the whole frontier
  in one round, opening with `Settled` lines. Sam answers by number.
- **For tracers:** run them as a Workflow, one tracer plus an independent skeptic, one after the
  other. Use scratch copies via `git archive` and compose defaults (no env file), and put every
  docker or test call in a spike script. Check the host is quiet first.
- **For commits:** `git`. Commit and push only when Sam says so.
- **For PRs:** the pre-PR gate runs on the session's checkout. A fresh worktree needs its own
  `.venv` (`install-backend.sh --sync`) and `node_modules` before `gh pr create` passes, until
  N-073's script exists.
  - Stacked PRs: with "delete branch on merge" off, GitHub never retargets them, so each one's base
    is switched to `dev` before it merges.
- Section 2.6 handoff thresholds apply.

## Artefacts

- **Maps:** `MAP-NATIVE-DESIGN-TIER.md`, `MAP-DESIGN-HANDOFF.md` and
  `MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md` (N-072 resolved, N-073 and S-17 open), all in
  `project-management/src/01-FEATURE-MAPS/`; the board is `FEATURE-MAPS-BOARD.md` in the same
  folder.
- **Plan:** `project-management/src/02-STORIES/CUT-PLAN.md` (P15 `:89`, P16 `:90`).
- **Evidence (outside the repo):** `~/.local/share/syntek-base-evidence/17-12-2026/`
  (MUTATION-TESTING tracers).
- **Environment notes:**
  - `gh` needs `GH_TOKEN="$(gh auth token --user Syntek-Studio)"` for PR commands.
  - Sam's dev stack (`project_slug-dev-*`) is running; never touch it without his word.
  - Live env files sit untracked in `code/src/env/`; never read them.
