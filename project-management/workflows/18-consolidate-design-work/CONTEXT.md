# Workflow 18 — Consolidate Design Work

**Last Updated**: <%DATE%>

Per-story design is correct per story and incoherent across the set — five stories produce
five schemas, five palettes and five flows. Consolidation happens once, before any code,
because it is the last moment the divergence is free to fix.

## Directory Tree

```text
project-management/workflows/18-consolidate-design-work/
├── CHECKLIST.md             ← verification checklist before marking complete
├── CLAUDE.md                ← operating rules for this workflow
├── CONTEXT.md               ← this file (when to use, key concepts, governing documents)
└── STEPS.md                 ← ordered steps to execute
```

## Purpose

Turn the design and schema work that accumulated **one story at a time** into a single
coherent system. Workflows `04`–`15` run per story, sprint by sprint, so each story
produces its own tables, flows, tokens, components, and screens in the `USER-STORY-IDEAS/`
folder of `src/04-DATABASE` … `src/08-WIREFRAMES`. That is deliberate — it keeps each story
thinking end-to-end — but it guarantees drift: two stories will name the same concept
differently, invent the same button twice, or model the same entity two ways.

This workflow is the second half of that bargain. It runs **once, after the last sprint
clears `17-story-plans`**, reconciles the accumulated per-story work into
`CONSOLIDATED-IDEAS/`, and produces the design a developer actually builds against.

## When to use this

- The **last** sprint has cleared `17-story-plans/` — every story in every sprint planned
- Before `19-backend-code/` — no implementation starts from unconsolidated design

## When NOT to use this

- Mid-cycle, with a sprint still to plan — consolidating early means doing it twice
- For a single story's design work — that belongs in its `USER-STORY-IDEAS/` pass
- To add new scope — this workflow unifies what exists; new capability is a new story

## Key concepts

- **Two stages, one design.** Stage 1 is per story and provisional; stage 2 is this
  workflow. Neither is optional — stage 1 without stage 2 ships five stories' worth of
  near-duplicate components.
- **Stage 1 is frozen, not deleted.** `USER-STORY-IDEAS/` files stay exactly as written
  once consolidation runs. They record what each story asked for and why, which is the
  evidence trail when a consolidated decision is later questioned.
- **Collisions are the output.** The value here is finding that two stories both
  designed a status badge, or that three stories each added a `created_by` column with a
  different delete behaviour. Finding none is a signal the pass was shallow, not that the
  design was clean.
- **Consolidation can invalidate a story plan.** If unifying changes a shape a
  `<exec-order>-STORY-PLAN-US###-*.md` assumed, that plan is corrected here — before code, not
  after.
- **The manual testing guides meet their flows here.** Each story's guide was authored beside its
  plan, before any consolidated flow existed, so its `Flow` column reads `—` until this workflow
  cites the consolidated step each row exercises — and a row the consolidation invalidated is
  corrected in the same pass as the plan.
- **Hard-to-reverse resolutions become ADRs.** A consolidation choice that a later
  decision would need to explicitly supersede goes to `15-decisions/` as a new record.
- **Schema consolidation is the expensive one.** Visual drift is cheap to fix after the
  fact; a fragmented schema is not (`code/docs/DATABASE.md`). Do `04-DATABASE` first.

## Scope — the five folders

| Folder            | Stage 1 produces                       | Consolidation resolves                        |
| ----------------- | -------------------------------------- | --------------------------------------------- |
| `04-DATABASE/`    | Per-story tables, columns, constraints | One schema: shared entities, consistent FKs   |
| `05-USER-FLOW/`   | Per-story journeys                     | Whole journeys, with per-story flows as stubs |
| `06-BRAND-GUIDE/` | Per-story token needs                  | One token set; the generator re-run           |
| `07-COMPONENTS/`  | Per-story component needs              | One component set; duplicates merged          |
| `08-WIREFRAMES/`  | Per-story screens                      | One screen set on the consolidated components |

## Cross-references

### Governing documents

- `code/docs/DATABASE.md` — the data-layer rules a consolidated schema must satisfy:
  database-level constraints, scope columns, lock-safe migration shape
- `code/docs/DESIGN-TOKENS.md` — token-first: consolidated values are DB-canonical and
  enter via the editor or a migration, never as literals

### Related reading

- `project-management/src/17-STORY-PLANS/` — the plans this workflow may have to correct
- `project-management/src/18-TESTS/MANUAL/` — the manual testing guides whose `Flow` column this
  workflow sets, and whose invalidated rows it corrects
- `project-management/src/15-DECISIONS/` — where a hard-to-reverse resolution lands
- `project-management/docs/planning/CADENCE.md` — the cadence this closes (_Then consolidate_)
- `code/docs/ACCESSIBILITY.md` — WCAG 2.2 AA on the consolidated component set
- `project-management/workflows/19-backend-code/` — the downstream phase this unblocks

<!-- UPDATED 08/09/2026. The story-plan filename pattern in _Consolidation can invalidate a story
     plan_ gained its `<exec-order>-` prefix; superseded form, quoted without backticks so no
     dead name is recorded as a fresh citation: "STORY-PLAN-US###-*.md". The prefix tracks build
     order and is renumbered when it changes — unlike the two-number sprint-plan form, where a
     mismatch is deliberate. Rule: `project-management/src/17-STORY-PLANS/CLAUDE.md`. -->
