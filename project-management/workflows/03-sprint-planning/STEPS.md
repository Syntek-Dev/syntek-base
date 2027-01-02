---
workflow: 03-sprint-planning
phase: design
skills: [sprint, global-workflow]
model: opus
---

# Sprint Planning — Steps

**Last Updated**: <%DATE%> **Version**: 0.1.0 **Maintained By**: <%ORG_NAME%>
**Language**: British English (en_GB)

---

## Key references

Consult `project-management/REFERENCES.md` as you work through these steps:

| Step | Section                                                                                                                   |
| ---- | ------------------------------------------------------------------------------------------------------------------------- |
| 2–3  | **External — Agile & Project Management** → MoSCoW prioritisation, Story point estimation (Fibonacci), Definition of Done |
| 0–1  | **Internal — Live Artefacts** → src/01-FEATURE-MAPS/, src/02-STORIES/                                                     |
| 1, 4 | **Internal — Live Artefacts** → src/03-SPRINTS/                                                                           |

---

## Steps

**This workflow runs once, for the whole backlog** — every sprint is built in one pass, after
every map is cut. The cadence, and the one case that re-runs it (a `15` re-estimate whose push
breaks a dependency): `project-management/docs/planning/CADENCE.md` → _Then cut, then sprint,
then specify story by story_.

### Step 0 — Confirm every map is cut

> **Model:** opus

**Precondition: no ready slice is left without a story.** Every Slices row of every
`MAP-*.md` in `project-management/src/01-FEATURE-MAPS/` carries a `US###` in its `Story` column —
maps under its `archive/` are excluded. A row still reading `—` means `02-story-creation` is not
finished: go back and cut that map's batch rather than sprinting around it.
`src/02-STORIES/CUT-PLAN.md` reading `Cut` on every row is the same check from the other side.

_Done when no live map has an uncut slice._

### Step 1 — Review the backlog, then grill once

> **Model:** opus

Read every open story in `project-management/src/02-STORIES/` (`Closed` stories sit in its
`archive/` and are never scheduled, though a dependency is still resolved by ID there), any
existing `SPRINT-##.md` in `project-management/src/03-SPRINTS/`, and the capacity table in
`project-management/docs/planning/CADENCE.md` → _Sprint capacity — the ceiling_. **Capacity is a
fact read from that table, not a question.**

**Then grill once** (`.claude/CLAUDE.md` Section 10): load `.claude/skills/grill-with-docs` and
interview <%DEVELOPER_NAME%> in **one round for all sprints** — each sprint's goal, any release
deadline, and every MoSCoW or dependency conflict the backlog raises.

**Recorded answers** (`.claude/skills/grilling/SKILL.md` → _A decision already recorded is a fact_):
any existing `SPRINT-##.md` record, each story's `## MoSCoW Priority` and `## Dependencies`, and
the capacity table in `project-management/docs/planning/CADENCE.md`.

### Step 2 — Generate every sprint

```text
sprint [the whole backlog, the sprint goals, and the capacity]
```

> **↳ New dispatch:** `general-purpose` · **Skill:** `sprint` · **Model:** opus · **MCP:** none

**One dispatch builds every `SPRINT-##.md`** — the whole backlog slotted into numbered sprints in
dependency order, each to capacity.

### Step 3 — Review and balance across all sprints

Check the generated sprints, together, for:

- Each sprint at or under capacity; grace used only where a story would split badly
- MoSCoW applied — Must-Have led, Won't Have documented and never scheduled
- No story scheduled before its blocker, within a sprint or across sprints
- Build order consistent across every record, and each sprint a coherent slice

A story's estimate is provisional until `15-decisions` re-checks it; the re-estimate rule is
`CADENCE.md`'s, not this workflow's.

### Step 4 — Save

Save each record to `project-management/src/03-SPRINTS/SPRINT-##.md`, numbered after every
`SPRINT-##` in that folder **and** its `archive/`, with `**Status:** Planned` — the sprint
lifecycle (`Planned` → `In Progress` → `Done` → `Closed`) is `.claude/skills/completion/SKILL.md`'s.
Write the backlog register identically into every copy (`docs/planning/SPRINTS.md` → _The backlog
register_). Then regenerate the board once:
`bash project-management/src/00-ASSETS/scripts/pm-board.sh --write`.

### Step 5 — Commit

```text
git
```

> **↳ New dispatch:** `general-purpose` · **Skill:** `git` · **Model:** opus · **MCP:** none

**One commit for every sprint record and the board.** Then sprint 1's first story enters `04`.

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
