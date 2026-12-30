# Handoff — MAP-API-VERSIONING resolve next — 30/12/2026

## Goal

Resolve `MAP-API-VERSIONING`, charted on 30/12/2026: one framework-neutral contract for how a project's API
works, converting between dated versions so older callers keep working. MAP-NATIVE-MOBILE-SURFACE S-05, and
through it the Android and iOS slices, wait on its S-01. This continues the `CUT-PLAN.md` P16 pass: every
map is resolved, as far as feasible, before any story is cut.

## Done this session (PR #68, merged to `dev` as `73e2b400`)

- **MAP-NATIVE-MOBILE-SURFACE is `Complete`:** N-006, N-007 and N-023 to N-028 settled, S-05 and S-06 opened.
- **MAP-API-VERSIONING charted:** 10 slices, 49 open nodes, 27 blocking. No node is settled.
- **MAP-REPLIT-SURFACE** gained N-027 and S-07 (offline support in React Native).
- **MAP-RETRY-AND-IDEMPOTENCY N-024 widened** to any write an installed app may retry or queue.
- **`GAPS.md`:** forge entry corrected; entries opened for the missing Mac and two wrong guide claims; the
  FastMCP 3.x to 4.x entry moved to the new map as S-04.
- **CI on PR #68:** nothing had failed at 22:41, with 1 check still pending. Check with `gh pr checks 68`.

## In-flight

All in `project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md`. Nothing is half-edited.

- `:29`, Notes: Sam's nine settled decisions, the facts measured, and the guidance the map changes. **Do
  not ask these again.**
- `:205`: the takeable nodes and the suggested first batch.
- `:155` N-001, `:201` N-047, `:188` N-034: research, none finished. Stripe's own pages were read; Cadwyn's
  limits and both licences were not.
- `:156` N-002: the Django Ninja spike. The survey read 1.8.0 as the locked version.
- `:140` S-07 is built before `:134` S-01.

## Next

Run `/wayfinder resolve MAP-API-VERSIONING`. First run the N-001 and N-047 research and the N-002 spike,
then settle N-040 with N-004, N-012, N-014, N-018 and N-028 in one grilling pass.

- **N-034** can run alongside, but only S-05 there needs it.
- **S-04, the FastMCP update,** needs no decision, but P16 holds cutting until the resolve pass ends.
- **Keep it framework neutral:** a node naming Ninja is about the Django implementation. N-041 holds which
  other frameworks follow, and when.

## Next skills

`wayfinder`, then `research` for N-001 and N-047, `prototype` for N-002, and `grill-with-docs` /
`grilling`. Add `stack-django`, `backend` and `security` for the request-handling nodes.

## How this session ran

- Read-only agents re-measured or surveyed first, then one grilling round per frontier, every option
  recommended. Sam answers by number and often widens the scope, so restate what an answer changes.
- **Check settled decisions on neighbouring maps before writing.** The retry map had already settled write
  keys and stale writes, and the first draft disagreed with it.
- **Do not write an open choice into a slice's acceptance.** The pre-PR reviews caught several.
- An independent content review and a hostile review ran before the PR. Both found real faults.
- `format.sh --fix --file-type markdown`, `pm-board.sh --write`, then lint, `pm-board.sh --check`,
  `doc-references.sh` and `doctrine-drift.sh` run in parallel. Each push takes about 2½ minutes.
- A shell command containing the word path followed by a colon can trip the Nix source guard. Reword it.

## Artefacts

- Map: `project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md`
- Neighbours it must agree with: `MAP-RETRY-AND-IDEMPOTENCY.md` (N-013, N-014, N-024),
  `MAP-NATIVE-MOBILE-SURFACE.md` (N-019, N-023 to N-028, S-05), `MAP-FRAMEWORK-NEUTRAL-FOUNDATION.md` (N-020)
- Current API guidance: `code/docs/api-design/`, `code/docs/MCP-SERVER.md`, `code/docs/DATABASE.md`
- Cut order and P16: `project-management/src/02-STORIES/CUT-PLAN.md`
- Other maps with blocking nodes, as the last handoff counted them: MAP-GENERATION-COVERAGE (5),
  MAP-REPLIT-SURFACE (6, parked), MAP-PERCEIVED-PERFORMANCE (18), MAP-SLOP-GATING (24)
- Branch: `pm/resolve-api-versioning`, cut from `dev` at `73e2b400`
