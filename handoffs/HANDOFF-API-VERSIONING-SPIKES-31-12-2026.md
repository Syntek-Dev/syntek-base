# Handoff — MAP-API-VERSIONING, three spikes and two questions — 31/12/2026

## Goal

Finish resolving `MAP-API-VERSIONING`: one framework-neutral contract for how a project's API works, converting
between dated versions so older callers keep working. This continues the `CUT-PLAN.md` P16 pass, where every map is
resolved, as far as feasible, before any story is cut.

## Done this session

The map went from 49 to 75 resolved nodes, with 5 open and none blocking. Commits `2f6ead24` and `591a9835`, both
pushed.

- **Build nodes specified:** N-029, N-033 and N-055, with the places each touches in
  `research/API-CONTRACT-INVENTORY.md`, Section 2.5.
- **Round 10 (Sam, 30 questions, all as recommended):** fourteen nodes, N-017 to N-072. F-05 is answered under N-009,
  and N-029 moved from S-01 to S-07.
- **Round 11 (Sam, 20 questions):** nine nodes, N-032 to N-078. Two answers went against the recommendation, both
  deliberate: Q11, an MCP action that must not run twice becomes a prepare tool and a carry-out tool (N-054); Q16, S-12
  covers all seven frameworks (N-073).
- **S-12 opened** for the trusted caller address. It claimed the `TRUSTED_PROXIES` entry from `GAPS.md`.
- **Edges added** on the subdomain-routing, Replit, PM-tool, retry, framework-neutral and native-mobile maps.
- **Three independent checks,** with their findings applied. The fixes after the last one were not re-read.

## In-flight

Nothing is half-edited. The open nodes are in
`project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md`, Frontier, `:291` to `:295`.

| Node         | What it needs                                                                                             | Holds       |
| ------------ | --------------------------------------------------------------------------------------------------------- | ----------- |
| N-079 `:294` | Question for Sam: S-02 builds the export-column check itself, or the first story that serves an export    | S-02 `:269` |
| N-080 `:295` | Question for Sam: how long an unreadable received webhook is kept, and what happens if that ends too soon | S-03 `:270` |
| N-023 `:291` | Tracer: the cost of a long chain of versions on large lists                                               | S-01 `:268` |
| N-036 `:292` | Tracer: how conversion attaches to MCP tools, on FastMCP 4.x                                              | S-05 `:272` |
| N-045 `:293` | Tracer: how CI stops a migration that breaks a supported version                                          | S-09 `:276` |

Every node is settled on S-04, S-06, S-07, S-08, S-10, S-11 and S-12. S-12 `:279` and S-01 wait for the starter
packages, S-11 on MAP-FRAMEWORK-NEUTRAL-FOUNDATION. P16 still holds all cutting.

## Next

Put N-079 and N-080 to Sam in one short round, then run the N-023 spike.

## Open Questions

None of these is a node on this map; each belongs to the map named.

- **MAP-NATIVE-MOBILE-SURFACE S-05:** what answers an app below its platform minimum while its API version is still
  supported? 410 covers a retired version only.
- **MAP-FRAMEWORK-NEUTRAL-FOUNDATION:** N-022 (which check state "not implemented" maps to), N-063 (where the shared
  HTTP tests live) and N-065 (whether a headless CMS API is bound by the contract). Its N-058 also offers proxies other
  than Nginx, which N-073 here covers only by its general rule.
- **MAP-PM-TOOL-NEUTRAL-SYNC:** the edge from N-043 is in its session log only. The Hive webhook entry in `GAPS.md`
  (26/12/2026) does not mention it.

## Next skills

`wayfinder` with `grill-with-docs` / `grilling` for the two questions, then `prototype` for the spikes, adding
`stack-fastmcp` for N-036 and `database` for N-045.

## How this session ran

- **Sam answers by number,** and an unanswered question is not a yes. Check the count of answers before recording.
- **An independent check found something real every time.** Run one per round on the uncommitted diff, and check its
  findings too: two reviewers miscounted the 18 fenced lines in Section 2.5, and 18 is right.
- **The map's table cells are heavily padded.** Read it through `sed -E 's/ {2,}/ /g'`, and format after each edit with
  `format.sh --fix --file-type markdown --path <file>`.
- **Before a push:** `lint.sh`, `check.sh` and `all.sh --api`, run side by side. The push hook takes about two and a half
  minutes.

## Artefacts

- Map: `project-management/src/01-FEATURE-MAPS/MAP-API-VERSIONING.md`
- Research, in `research/`: `API-CONTRACT-INVENTORY.md`, `API-VERSION-CONVERSION-BY-FRAMEWORK.md`,
  `API-VERSION-CONVERSION-PRECEDENTS.md`, `MCP-CLIENT-VERSION-SIGNALS.md` and `OPENAPI-COMPARISON-TOOLS.md`
- Cut order and P16: `project-management/src/02-STORIES/CUT-PLAN.md`
- Branch: `pm/resolve-api-versioning`, pushed; no pull request opened this session
