---
workflow: 02-story-creation
phase: design
skills: [story, global-workflow]
model: opus
---

# User Story Creation — Steps

**Last Updated**: <%DATE%> **Version**: 0.1.0 **Maintained By**: <%ORG_NAME%>
**Language**: British English (en_GB)

---

## Key references

Consult `project-management/REFERENCES.md` as you work through these steps:

| Step      | Section                                                                   |
| --------- | ------------------------------------------------------------------------- |
| All steps | **External — Agile & Project Management** → User Story format (Connextra) |
| 3–4       | **Internal — Live Artefacts** → src/02-STORIES/                           |

---

## Steps

**This workflow runs as a batch: one map at a time, every ready slice of it in one pass**, maps
taken in the backlog's cut order (`src/02-STORIES/CUT-PLAN.md`). Why it batches here and nowhere
in the specify tier: `project-management/docs/planning/CADENCE.md` → _Then cut, then sprint, then
specify story by story_.

### Step 0 — Load every ready slice row of one map

> **Model:** opus

Stories are cut from the resolved `MAP-<FEATURE>.md` (`src/01-FEATURE-MAPS/`), not invented from
a conversation — `project-management/docs/planning/STORIES.md`. Open the next map in the cut order
and take **every Slices row still reading `—` in its `Story` column**: each row's title, its
**flag manifest** and its **Carries** cell — the fog items whose trigger is that cut
(`.claude/skills/wayfinder/SKILL.md` → _Fog of war_).

Two things must be true of each row before it joins the batch:

- Every node the row names is resolved (`✅`), and every node the map marks **"blocking a story"**
  is resolved. A story whose shape is still an open node encodes a guess in its acceptance
  criteria — leave that row for a later batch.
- The slice has a flag manifest. If it does not, the map is unfinished — go back to
  `01-feature-map/` Step 8a rather than inventing one here.

Carried fog does **not** gate the cut — a slice depends on nodes only. It is input to Step 1.

_Done when every ready slice row of the map, with its flags, is in view._

### Step 1 — Grill once for the batch, then dispatch one story per slice

```text
story [the map, and one slice row per story]
```

> **↳ New dispatch, one per slice, in parallel:** `general-purpose` · **Skill:** `story` ·
> **Model:** opus · **MCP:** none

**Grill once** (`.claude/CLAUDE.md` Section 10): load `.claude/skills/grill-with-docs` and
interview <%DEVELOPER_NAME%> in **one round for the whole batch**, questions grouped under a
heading per slice — only the residue the map has not already answered: the specific user role,
the measurable benefit, the success signal, constraints and dependencies, priority, and at least
one edge/error case. Always grill where a slice touches personal data, permissions, or money.

**Recorded answers** (`.claude/skills/grilling/SKILL.md` → _A decision already recorded is a fact_):
each slice row's `Nodes` and `Acceptance`, the map's `## Resolved decisions`, `## Register claimed`
and `## Session log`, and `GAPS.md` / `DEFERRED.md`.

**Then dispatch one `story` per slice, in parallel**, each in a fresh context, each handed its
slice row and that slice's grilling answers. The resolved behaviour goes straight into the
story's Gherkin acceptance criteria.

**Every carried fog item lands in its story** — as an acceptance criterion where the grilling
settled it, otherwise as an **Open question** — citing its ID (`MAP-<FEATURE> F-01`). None is
dropped and none is left behind on the map as the only copy.

**The estimate is provisional.** Each story leaves `02` with a Fibonacci estimate; it is
re-checked at `15-decisions` (`CADENCE.md` → _Then cut, then sprint, then specify story by story_).

### Step 1a — Fill the FLAGS table, per story

> **Model:** opus

For each story, transcribe its slice's manifest into the 13-row FLAGS table, one row per gate,
filling `N/A` for every gate the story does not need. **The flag is that gate's entry
condition** — a row left blank silently skips a gate.

The manifest is a first pass, not the design: the gate owns the design, may add to a value, and
the story is updated to match when the gate closes. Sharpen a value here only where the grilling
in Step 1 settled it.

_Done when every story's 13 gate rows carry a value or a deliberate `N/A` (the optional
`Customer review` row is the 14th)._

### Step 2 — Review and edit each story

> **Model:** opus

Review every story in the batch for:

- Clear "As a [role], I want [goal], so that [benefit]" format
- Specific, testable acceptance criteria
- No ambiguity in scope, and no overlap with a sibling story in the batch
- `**Status:** Open` — every new story starts there (the lifecycle:
  `project-management/docs/planning/STORIES.md` → _Story statuses_; vocabulary owner:
  `.claude/skills/completion/SKILL.md`)
- An empty `## Status history` table, as the template ships it
- The FLAGS `Customer review` row left as the template documents it — absent or `Yes` means
  customer review applies; `N/A` only for a story no customer will review

### Step 3 — Assign story numbers

Allocate the batch's numbers in **slice and dependency order** — a slice another depends on takes
the lower number. Start from the next number free across `project-management/src/02-STORIES/`
**and** its `archive/` — an archived story keeps its number. Name each file `US###.md`, and
rewrite any intra-batch dependency to the allocated `US###`.

### Step 4 — Save, and back-fill the map

Save every story to `project-management/src/02-STORIES/US###.md`.

Then write each allocated `US###` into its **Slices** row `Story` column, so the map reads as a
progress view of what has been cut, and flip each row in `src/02-STORIES/CUT-PLAN.md` to `Cut`
with its number. That, and the two-map removal below, are the only edits
`02-story-creation` makes to a wayfinder artefact; it does not touch the frontier or the resolved
decisions.

**For each story, check every carried item arrived.** Each `F-NN` in its row's Carries cell must
appear in the story as an acceptance criterion or Open question — a missing one is a cut that lost
scope. **A two-map item** (`F-03 (…) ↔ MAP-OTHER S-02`) is carried by whichever cut comes first:
in the same change, delete it from the other map's Carries cell (`—` if that empties it). This
cut's own cell stays as written — it is the provenance record.

**A register entry a story carries leaves the register now** (`.claude/CLAUDE.md` Section 9).
One its map claimed is gone already (`01-feature-map` Step 2). Any other `GAPS.md` entry or
`DEFERRED.md` row a story takes on is written into its scope, acceptance criteria or a provenance
comment citing it (register, date, title), then removed in the same change. An entry a story only
mentions, without carrying, is not taken on and stays.

Then regenerate the board once for the batch:
`bash project-management/src/00-ASSETS/scripts/pm-board.sh --write`.

### Step 5 — Commit the batch

```text
git
```

> **↳ New dispatch:** `general-purpose` · **Skill:** `git` · **Model:** opus · **MCP:** none

**One commit for the map's batch** — every story, the back-filled map, any two-map Carries edit
and any register removal together. Then take the next map in the cut order; `03-sprint-planning`
waits until every map is cut.

---

## Update context files

If this workflow created new files, directories, or established new constraints:

1. Update the directory tree in the relevant `CONTEXT.md` to reflect any new files or folders
2. Update the `**Last Updated**` date at the top of any `CONTEXT.md` you modified
3. Add any new constraint, pattern, or decision to the relevant `CONTEXT.md`
4. If this workflow created a new directory, add a `CONTEXT.md` inside it describing its purpose, contents, and when to use it

---

## Completion

Run through `CHECKLIST.md` before marking this workflow complete.
