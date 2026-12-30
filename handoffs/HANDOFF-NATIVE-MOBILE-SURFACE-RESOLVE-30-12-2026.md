# Handoff — MAP-NATIVE-MOBILE-SURFACE resolve next — 30/12/2026

## Goal

Resolve the last two blocking nodes on `MAP-NATIVE-MOBILE-SURFACE`, N-006 and N-007, so its S-03
(Android) and S-04 (iOS) can be cut. This continues the `CUT-PLAN.md` P16 pass: every map is resolved,
as far as feasible, before any story is cut.

**Read this first: neither node is takeable as recorded.** Both wait on `MAP-FORGE-MIGRATION`, which
has never been charted. See Next.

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

Run `/wayfinder resolve MAP-NATIVE-MOBILE-SURFACE`, and before any survey put the route to Sam:

1. **Re-open standing preference 3**, so N-007 (and perhaps N-006) settles without the forge map.
2. **Chart `MAP-FORGE-MIGRATION` first**, then return here. This changes the order `GAPS.md` records.
3. **Leave both nodes parked** until that map exists, and take MAP-GENERATION-COVERAGE instead.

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
