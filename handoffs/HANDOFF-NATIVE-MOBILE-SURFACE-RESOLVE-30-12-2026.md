# Handoff — MAP-NATIVE-MOBILE-SURFACE resolve next — 30/12/2026

## Goal

Resolve the last two blocking nodes on `MAP-NATIVE-MOBILE-SURFACE`, N-006 and N-007, so its S-03
(Android) and S-04 (iOS) can be cut. This continues the `CUT-PLAN.md` P16 pass: every map is resolved,
as far as feasible, before any story is cut.

**Read this first:** both nodes are recorded as waiting on `MAP-FORGE-MIGRATION`, which has never been
charted. **Sam settled the route on 30/12/2026: re-open standing preference 3**, because Forgejo is a
while off. The map does not say so yet; recording it is the first edit.

## Done this session (PR #67, merged to `dev` as `7513e2c2`)

- **MAP-CLIENT-REQUIREMENTS-AND-FEEDBACK is `Blockers Clear`:** batches F and G settled (N-024 to
  N-027, N-035 to N-038) and F-15 answered. Only build nodes and slice-carried fog remain.
- **Edges recorded** on MAP-NATIVE-DESIGN-TIER, MAP-DESIGN-HANDOFF, MAP-CLAUDE-DESIGN-HANDOFF,
  MAP-PM-TOOL-NEUTRAL-SYNC and MAP-FRAMEWORK-NEUTRAL-FOUNDATION.
- **Dependency advisories cleared** in `pnpm-lock.yaml` and `code/src/rust/Cargo.lock` (`19787833`).
- **CI on PR #67:** no check had failed when this was written, but 2 of the 8 pending at the merge had
  not finished. Check with `gh pr checks 67`.

## In-flight

- `project-management/src/01-FEATURE-MAPS/MAP-NATIVE-MOBILE-SURFACE.md:183`: N-006, the macOS runner
  (owned Apple hardware or a hosted service). Open, blocked by `MAP-FORGE-MIGRATION`.
- `…MAP-NATIVE-MOBILE-SURFACE.md:184`: N-007, whether `INCLUDE_ANDROID` ships independently of any Mac
  decision. Open, same blocker. Standing preference 4 and S-03's "Linux CI only" already lean to yes.
- `…MAP-NATIVE-MOBILE-SURFACE.md:47`: standing preference 3, native after the forge migration. This is
  the source of both blockers.
- `…MAP-NATIVE-MOBILE-SURFACE.md:237`: F-04, a forge migration deferred indefinitely. Still in the fog.
- `GAPS.md:1832`: the forge migration has no map. Its action says to chart it
  **after** the P16 resolve pass, though nothing blocks it sooner.

## Next

Run `/wayfinder resolve MAP-NATIVE-MOBILE-SURFACE` with N-006 and N-007 as one batch, on today's forge
(GitHub Actions). Do not ask the route again. Re-measure first, then grill:

- **Standing preference 3:** its new wording, and what the CI built now owes a later forge move.
- **N-007:** Android on Linux CI, independent of any Mac decision.
- **N-006:** the macOS runner. GitHub-hosted macOS runners are a candidate the node does not list; look
  up their current terms and cost before the round.
- **F-04** (the migration deferred indefinitely) is probably answered by the same decision.
- **Follow the change through:** the Destination, the S-03 and S-04 rows, the gate checkbox,
  `GAPS.md:1832` and the S-03 and S-04 rows in `CUT-PLAN.md` all cite the forge dependency.

## Next skills

`wayfinder`, then `grill-with-docs` / `grilling`. Add `cicd` for the runner question, and
`completion` only if a status value is touched.

## How this session ran

- Two read-only survey agents in one Workflow re-measure a batch's claims; corrections open the round.
- One grilling round per frontier, every option recommended. Outcomes go into Resolved rows, slices,
  counts, the takeable edge and a Session log row, with an edge row on each other map touched.
- Then `format.sh --fix`, `lint.sh`, `pm-board.sh --write` and `--check`, and `doc-references.sh`. Sam
  approves each commit and push.
- An independent `code-reviewer` pass before the PR found that edges must reach the **slice rows**, not
  only the session logs, because `02-story-creation` cuts from slices.

## Artefacts

- Map: `project-management/src/01-FEATURE-MAPS/MAP-NATIVE-MOBILE-SURFACE.md`
- Cut order and P16: `project-management/src/02-STORIES/CUT-PLAN.md`
- Other maps with blocking nodes: MAP-GENERATION-COVERAGE (5), MAP-REPLIT-SURFACE (6, parked on first
  Replit use and the Cloudflare decision), MAP-PERCEIVED-PERFORMANCE (18), MAP-SLOP-GATING (24)
- Branch: `pm/resolve-native-mobile-surface-b`, cut from `dev` at `7513e2c2`
