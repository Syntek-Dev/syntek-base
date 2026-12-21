# Handoff — MAP-NATIVE-DESIGN-TIER Complete; next, MAP-DESIGN-HANDOFF — 21/12/2026

## Goal

Resolve every feature map, as far as feasible, before the cut plan is updated or any story is
written (P16, `project-management/src/02-STORIES/CUT-PLAN.md:90`). MAP-NATIVE-DESIGN-TIER is now
`Complete`. The next map is MAP-DESIGN-HANDOFF.

## Done

- **MAP-NATIVE-DESIGN-TIER is `Complete`.** Its frontier and fog are empty: 31 nodes resolved, 6
  slices (`project-management/src/01-FEATURE-MAPS/MAP-NATIVE-DESIGN-TIER.md:6`, `:13`). It took
  RESOLVE sitting 2, grilling rounds 1 to 11 on 21/12/2026, five batches, each re-measured by
  read-only agents first. The commits on `pm/resolve-native-design-tier`:
  - `fea5ed0e` — batch 2: N-011, N-013, N-015, N-016, and S-06 (the external store);
  - `1fc1b31e` — the `graph-update.sh` bug report set to `Fixed`, after PR #54 merged;
  - `d7c9ef58` — batch 3: N-012, N-014, and **N-030, the toolkit is syntek-design, a Rust tool**;
  - `7327d597` — batch 4: N-017, N-018, N-019 (approval is a security-key signature with touch
    and PIN);
  - `8039d8c6` — batch 5: N-026, N-027, N-031; fog emptied; status `Complete`.
- **Two throwaway probes ran outside the repo:** the seed vocabulary (`:::` containers won) and
  Chromium PDF (adopted, with conditions). Their files are in `/tmp/ndt-probe-0WOy` and
  `/tmp/ndt-probe-qd5P`; the evidence is cited in N-012 and N-014.
- **PR #54 and PR #55 merged into `dev`.** #55 moved the Playwright pin from 1.64.0 to 1.65.3
  (Chromium 1255), matching the host's nix-config.
- **Updated alongside (twins and carries):**
  - **MAP-DESIGN-HANDOFF:** N-023 resolved; N-012, N-013, N-016, N-017, N-018, N-019, N-020 and
    N-024 lost blockers or gained inputs; N-008 superseded in part.
  - **MAP-FRAMEWORK-NEUTRAL-FOUNDATION:** N-052 amended (the PDF builders' job goes to
    syntek-design); S-05 carries F-08.
  - **MAP-NATIVE-MOBILE-SURFACE:** S-03 carries F-03.
- **`GAPS.md` gained six entries, all dated 21/12/2026:**
  - `export-pm-files.sh`;
  - the `gh` token and SSH keys in agents' reach;
  - F-01, the ERD-against-models comparison;
  - F-02, the component gallery;
  - F-07, design apps over MCP;
  - the untested 360 px minimum width.
- **Project memory** (`.claude/MEMORY.md`, Feedback): a design scopes and agrees the work, and the
  build may differ, so a design-versus-built check reports differences as information.
- **The previous handoff was pruned;** its work has resumed and finished.

## In-flight

- **Nothing is half-edited.** Every commit is pushed. A PR into `dev` carries this branch's five
  commits plus this handoff.
- **S-05 waits on provisioning, not on a decision**, carried at `MAP-NATIVE-DESIGN-TIER.md:301`. It
  needs a FIDO2 key for Sam (none is on this host), its public key in a committed
  `allowed_signers`, and three hardware probes run when S-05's story is written.
- **Stale text deliberately left (P16):** `CUT-PLAN.md` still records MAP-NATIVE-DESIGN-TIER as 5
  slices with 15 open nodes. The cut plan is updated only once the maps resolve.
- **Open on MAP-DESIGN-HANDOFF:** 25 open, 13 blocking, 16 resolved, 4 slices. Anchors in
  `MAP-DESIGN-HANDOFF.md`: Frontier `:222`, Proposed batches `:228`, Fog `:294`, Session log `:344`,
  Gate `:363`. N-035 carries a re-measure flag: the `claude-design` server now says Claude Code
  cannot reach standalone projects, so the 15/10 "403" fact is dated.
- **The repin worktree** `.claude/worktrees/deps-playwright-1-65` is clean and merged, and can be
  removed (its branch stays; Sam said not to delete merged branches).

## Next

Open RESOLVE on MAP-DESIGN-HANDOFF with batch 1, "what a choice ships" (N-009, N-010, N-012).
Re-measure each node's cells against the tree with read-only agents first, then ask the whole round
at once, opening with Settled lines. Sam answers by number.

## Next skills

- `wayfinder` (RESOLVE), `grill-with-docs` and `grilling`; `prototype` when a node needs a spike.
- `git` and `pr` for commits and PRs. Commit and push only on Sam's word.
- Working notes that still hold:
  - Markdown table cells must not contain a literal `|`, even in backticks. Run
    `code/src/scripts/syntax/lint.sh --file-type markdown --path <file>` before committing.
  - The pre-push leg takes about 2.5 minutes; give `git push` a 10-minute timeout.
  - `gh` PR commands need `GH_TOKEN="$(gh auth token --user Syntek-Studio)"`.

## Open questions

- Raise again: is S-17 (FN N-073, interim worktree provisioning) an exception to P16's hold on
  story cutting?

## Artefacts

- **Maps:** `project-management/src/01-FEATURE-MAPS/MAP-NATIVE-DESIGN-TIER.md` (Complete),
  `MAP-DESIGN-HANDOFF.md` (next), `MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md`,
  `MAP-NATIVE-MOBILE-SURFACE.md`; the board is `FEATURE-MAPS-BOARD.md`.
- **Plan:** `project-management/src/02-STORIES/CUT-PLAN.md` (P16 at `:90`).
- **Research:** `research/NATIVE-DESIGN-TIER-TOOLING.md`, `research/DESIGN-HANDOFF-TARGETS.md`,
  `research/ARTCRAFT-APPS-DESIGN-TIER.md` (addendum "re-inventory, 21/12/2026").
- **Bug:** `project-management/src/21-BUGS/BUG-US013-GRAPH-UPDATE-SHADOW-PATH-BREAKS-DELEGATING-RM-21-12-2026.md`
  (`Fixed`; `Verified` once it reaches `main`).
- **Environment:** Sam's dev stack (`project_slug-dev-*`) is running; never touch it. Never read the
  live env files in `code/src/env/`.
