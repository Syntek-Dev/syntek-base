---
type: guide
skills: [sprint, global-workflow]
model: opus
---

# Planning Cadence

**Last Updated**: <%DATE%> **Version**: 0.1.0 **Maintained By**: <%ORG_NAME%>
**Language**: British English (en_GB)

The order planning runs in, and the point ceiling every sprint is built against. Index:
[`../PLANNING-GUIDE.md`](../PLANNING-GUIDE.md).

---

## Why a human plans first

Every gate in this layer exists so that by the time implementation starts there is nothing left
to decide. Done properly, writing the code becomes the easy part — mechanical and unsurprising,
because every question that would have stalled it was answered upstream by a person.

It assumes real project-management and development knowledge. Someone without it can still work
the sequence: the numbered gates, their `STEPS.md` and `CHECKLIST.md` carry the questions you
would not have known to ask. You will move slower and lean harder on the grilling passes, and the
output is still a designed system rather than an accreted one.

---

## Map the feature first

`01-feature-map` charts the feature's decision frontier with wayfinder, then settles each node. The
resolved `MAP-<FEATURE>.md` is what the stories are cut from — and what stops every later
grilling pass re-asking the same cross-cutting questions.

Stories may start once every node marked **blocking** is resolved. Fog of war may remain open.

---

## Then cut, then sprint, then specify story by story

Planning runs in three passes, and only the third is per story.

1. **Cut in batches, one map at a time.** `02-story-creation` takes every ready slice of one
   resolved map in a single pass: one grilling round over the residue the map has not already
   answered, grouped by slice; one `story` dispatch per slice, run in parallel so each story is
   drafted in a fresh context; one commit for the batch. Maps are taken in the backlog's cut order.
   Each story leaves `02` complete — Gherkin acceptance criteria, all FLAGS rows, and a
   **provisional** story-point estimate.
2. **Build every sprint at once.** Only when every map is cut does `03-sprint-planning` run, once:
   one grilling round over the sprint goals and any MoSCoW or dependency conflict, one `sprint`
   dispatch that slots the whole backlog into numbered sprints against the capacity below, one
   commit.
3. **Specify one story at a time, sprint by sprint.** Each story in sprint 1 runs the gates its
   flags name, `04` through `15`, before the next story starts; when every story in the sprint has
   cleared `15`, `16` and `17` run for that sprint; then sprint 2 begins.

**Why the specify tier stays per story.** The compounding lives there. Story 2's schema, flows,
tokens and ADRs are designed with story 1's already in hand; batching a gate across the backlog
throws that away and re-litigates the same questions at every gate. Cutting and sprinting carry
little of that — a story's shape is already on its map — so they batch.

**The estimate is re-checked at `15`.** A story whose size moved is first absorbed into its
sprint's grace; only what overflows grace moves to the next sprint, pushing the tail. The sprint
is re-run through `03` only if that push breaks a dependency.

```text
01  chart and resolve every map (once)
     ↓
02  cut — one batch per map, until every map is cut
     ↓
03  build every sprint (once)
     ↓
for each sprint, in order:
     for each story, in sprint order:
          04 → 05 → … → 15   (the gates its flags name)
     16 → 17  (for that sprint's stories)
     ↓  (once the last sprint clears 17)
18  consolidate the per-story design work
     ↓
19 → 20 → 21  implement
```

---

## The flags are the gate entry conditions

Every story carries a 13-row FLAGS table, one row per gate, filled at `02-story-creation` from
the feature map's slice row. **A flag reading `N/A` means that gate is skipped for that story;
any other value means it runs.** That is the whole routing mechanism — the loop above is the
running order, and the flags decide which of its gates a given story actually enters.

| Flag       | Gate                   |     | Flag     | Gate                |
| ---------- | ---------------------- | --- | -------- | ------------------- |
| DB         | `04-database-schema`   |     | SEO      | `12-seo-checks`     |
| User Flow  | `05-user-flow-design`  |     | API      | `13-api-design`     |
| Brand      | `06-brand-guides`      |     | Logging  | `14-logging-checks` |
| Components | `07-component-designs` |     | Backend  | `19-backend-code`   |
| Wireframes | `08-wireframes`        |     | Frontend | `21-frontend-code`  |
| GDPR       | `09-gdpr-compliance`   |     |          |                     |
| Security   | `10-security-checks`   |     |          |                     |
| QA         | `11-qa-checks`         |     |          |                     |

Three rules follow, and each closes a way the mechanism fails quietly:

- **A blank row is not `N/A`.** `N/A` is a decision with a reason; blank is an unanswered
  question that skips a gate without anyone choosing to. All 13 rows are filled or the story is
  not written.
- **The flag is a manifest, never the design.** It says which gates run and gives them their
  first-pass values. The gate owns the design, may add to a value, and the story is updated to
  match at gate close. Treating the flag as authoritative and skipping the gate is the failure
  this table invites.
- **A downstream checklist reads the flag.** Any box demanding a gate's artefact is written
  "for every in-scope story whose <flag> is not `N/A`" — an unconditional demand cannot be
  ticked by a story that correctly skipped the gate.

Each gate states its own condition in its `CONTEXT.md` → _When to use this_. This table is where
the rule lives; those are the local facts.

---

## Sprint capacity — the ceiling

| Figure       | Value                       | Meaning                                                        |
| ------------ | --------------------------- | -------------------------------------------------------------- |
| **Capacity** | `<%SPRINT_CAPACITY_SP%>` SP | The sprint is full; `03` opens the next one for the next story |
| **Grace**    | `<%SPRINT_GRACE_SP%>` SP    | Hard ceiling: a badly-splitting story, or a `15` re-estimate   |

Set at generation time (`SPRINT_CAPACITY_SP` / `SPRINT_GRACE_SP` in `copier.yml`) and editable <!-- doc-references: template-only -->
here afterwards — **this table is the canonical statement of both**.

**Reading the ceiling:**

- Capacity is a **ceiling**, not a target to fill exactly. A sprint that lands on 10 SP because
  the next story is a 5 is a correct sprint, not an under-filled one.
- Grace exists for two situations: the next story would overshoot at `03` and splitting it would
  produce two halves that make no sense alone, or a story's estimate grew at `15`. Grace is not a
  routine allowance — a sprint that habitually runs to it means the capacity figure is wrong.
- **Never split a story badly to hit the number.** A story split along an artificial seam costs
  more in rework than an oversized sprint costs in schedule.
- Revisit both figures after two sprints against measured velocity. A ceiling that does not match
  what the team delivers makes every sprint either starve or overrun.

---

## When a sprint plan is written

When the last story in its sprint clears `15-decisions` — not at the end of a backlog-wide checks
phase. The sprint already exists from `03`; what `16` waits for is its stories' specify tier,
which each story has run individually, so the pre-sprint checks are complete **by construction**.

**Prerequisites** — all must hold for **every story in the sprint being planned**:

- The story has cleared `15-decisions` — the gates its flags name are done for it, and its
  estimate has been re-checked
- GDPR review complete (`src/09-GDPR/PLANNING/`)
- Security threat model and assessment complete (`src/10-SECURITY/`)
- QA plan exists with no unresolved `AC-GAP` entries (`src/11-QA/PLANNING/`)
- SEO plan exists, or the story records `SEO: N/A` with a reason (`src/12-SEO/PLANNING/`)
- API contract designed, or the story adds no Ninja surface (`src/13-API-DESIGN/PLANNING/`)
- `US###.md` has complete acceptance criteria and a story-point estimate

A story that cannot satisfy these is not ready to be counted towards the sprint — resolve it or
move it to a later sprint rather than planning the sprint around it.

---

## Then consolidate

Specifying per story means design arrives per story, and it drifts by construction. Once **every**
sprint has cleared `17` — its story plans and blank manual testing guides written —
`18-consolidate-design-work` reconciles the accumulated schema, flows, tokens, components, and
screens into one coherent design. Implementation starts after that, never before.

---

## Related

- [`STORIES.md`](STORIES.md) — story format, statuses, and per-story plans
- [`SPRINTS.md`](SPRINTS.md) — MoSCoW, phases, and the sprint plan format
- `project-management/workflows/CONTEXT.md` — the workflow index
