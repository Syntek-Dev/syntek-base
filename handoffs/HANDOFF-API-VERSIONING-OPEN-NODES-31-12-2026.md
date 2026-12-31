# Handoff — MAP-API-VERSIONING, the 20 open nodes — 31/12/2026

## Goal

Finish resolving `MAP-API-VERSIONING`: one framework-neutral contract for how a project's API works, converting
between dated versions so older callers keep working. This continues the `CUT-PLAN.md` P16 pass, where every map is
resolved, as far as feasible, before any story is cut.

## Done this session

The map went from 14 to 49 resolved nodes and has **no blocking node open** (`Blockers Clear`).

- **Round 4 handoff's corrections:** all applied, across the map, eight other maps, `GAPS.md`, the contract inventory
  and the comparison-tool note.
- **Rounds 4 to 9 (Sam):** N-003, N-005 to N-011, N-013, N-015, N-019 to N-022, N-024, N-025, N-041, N-049, N-053,
  N-057 to N-066, N-068 and N-069.
- **Three spikes, code discarded:** N-002 (Django Ninja), N-016 (the breaking-change gate) and N-067 (Go, Axum, Next,
  Nuxt, Angular SSR and Laravel, 28 of 28 cases each).
- **Two answers against the recommendation, both deliberate:** N-041, all seven frameworks at once; N-068, nothing
  behind S-01 starts until all seven pass, mobile included.
- **Independent reviews** of every round, with their findings applied. The last set of fixes was not re-read.

## In-flight

Nothing is half-edited. The open nodes are in
`project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md`, Frontier, `:255` to `:274`.

| Group                                   | Nodes                                                                                                  | What each needs                                        |
| --------------------------------------- | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------ |
| Holds a slice, needs no answer from Sam | N-055 `:274` (S-11, cut first) · N-033 `:262` (S-04) · N-029 `:259` (S-01)                             | Build nodes: specified onto the slice, never performed |
| Holds S-01                              | N-023 `:256`                                                                                           | Tracer: the cost of a long chain of versions           |
| Holds S-02                              | N-017 `:255`                                                                                           | Where the gate runs, and any override                  |
| Version numbers (S-10)                  | N-026 `:257` · N-027 `:258` · N-046 `:272`                                                             | Grilling                                               |
| Webhooks (S-03)                         | N-031 `:260` · N-032 `:261`, after N-031 · N-043 `:269`                                                | Grilling                                               |
| MCP (S-05)                              | N-035 `:263` · N-037 `:265` · N-054 `:273`, after N-035 · N-036 `:264`, a tracer after N-033 and N-035 | Grilling, then the tracer                              |
| Retiring a version (S-06)               | N-038 `:266` · N-039 `:267`, after N-038                                                               | Grilling                                               |
| Web pages (S-08)                        | N-042 `:268`                                                                                           | Grilling                                               |
| Migrations (S-09)                       | N-044 `:270` · N-045 `:271`, a tracer after N-044                                                      | Grilling, then the tracer                              |

A slice is cut only when every node it names is settled. Today that is S-07 alone, and P16 still holds all cutting.

## Next

Specify N-055, N-033 and N-029 onto their slices, then open round 10 with N-017, N-026, N-027, N-031, N-035,
N-037, N-038, N-042, N-043, N-044 and N-046.

## Open Questions

- **F-05:** N-009 rules that file contents never convert and that a breaking change to one gets a new endpoint. Does
  that cover the column layout of exports and reports? It is for Sam, and sits under Fog of war.
- **On MAP-NATIVE-MOBILE-SURFACE S-05:** what answers an app below its platform minimum while its API version is
  still supported? 410 covers a retired version only.
- **On MAP-FRAMEWORK-NEUTRAL-FOUNDATION:** N-022 (which check state "not implemented" maps to), N-063 (where the
  shared HTTP tests live) and N-065 (whether a headless CMS API is bound by the contract).

## Next skills

`wayfinder`, then `grill-with-docs` / `grilling` for round 10. Add `prototype` for the tracers N-023, N-036 and
N-045, `stack-fastmcp` for the MCP group, and `database` for the migrations group.

## How this session ran

- **Sam answers by number,** often without answering a separate commit question. An unanswered question is not a yes.
- **Sam's answer count can be short.** Check it against the number of questions before recording.
- **Framework neutral throughout:** a fact true of one library says so.
- **An independent check found something real every time,** twice changing the blocking count. Run one per round, on
  the uncommitted diff, before committing.
- **Django Ninja has not run the 28 shared cases,** only its own earlier 23. The cases were deleted with the spikes;
  the research note describes them.
- Before a push: `lint.sh`, `check.sh` and `all.sh --api`. The push hook takes about two and a half minutes.

## Artefacts

- Map: `project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md`
- Research: `API-VERSION-CONVERSION-BY-FRAMEWORK.md`, `OPENAPI-COMPARISON-TOOLS.md`, `API-CONTRACT-INVENTORY.md`,
  `API-VERSION-CONVERSION-PRECEDENTS.md` and `MCP-CLIENT-VERSION-SIGNALS.md` in `research/`
- Cut order and P16: `project-management/src/02-STORIES/CUT-PLAN.md`
- Branch: `pm/resolve-api-versioning`, pushed; no pull request opened this session
