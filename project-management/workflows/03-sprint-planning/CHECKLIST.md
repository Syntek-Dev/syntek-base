---
workflow: 03-sprint-planning
phase: design
skills: [sprint, global-workflow]
model: opus
---

# Sprint Planning — Checklist

**Last Updated**: <%DATE%> **Version**: 0.1.0 **Maintained By**: <%ORG_NAME%>
**Language**: British English (en_GB)

---

> **See** `project-management/REFERENCES.md` → **External — Agile & Project Management** (MoSCoW, Definition of Done) · **Internal — Live Artefacts** (src/03-SPRINTS/) for supporting references.

## Precondition

- [ ] **Every map is cut** — every Slices row of every live `MAP-*.md` (excluding `archive/`)
      carries a `US###` in its `Story` column
- [ ] One grilling round covered every sprint; one `sprint` dispatch built every record

## Flags

- [ ] Each sprint's FLAGS table is the **union** of its member stories' flags, computed from the
      Story Summary
- [ ] No row is narrower than a member story's, except for an explicit Part A / Part B split
- [ ] All 13 rows carry a value or `N/A`

## Execution Checklist

- [ ] Every sprint goal is clear and achievable
- [ ] Every open story is in exactly one sprint; stories are MoSCoW prioritised
- [ ] Every sprint is at or under capacity, grace used only where a story would split badly
- [ ] No story is scheduled before its blocker, within or across sprints
- [ ] Every sprint saved at correct path: `project-management/src/03-SPRINTS/SPRINT-##.md`,
      numbered across `03-SPRINTS/` and its `archive/`
- [ ] The backlog register is identical in every `SPRINT-##.md`
- [ ] `**Status:** Planned`; board regenerated (`pm-board.sh --write`)

---

## Context

- [ ] Directory trees in relevant `CONTEXT.md` files reflect any new files or folders created during this workflow
- [ ] `**Last Updated**` date is current in any `CONTEXT.md` modified
- [ ] New constraints, patterns, or decisions are documented in the relevant `CONTEXT.md`
- [ ] Every new directory created during this workflow has a `CONTEXT.md` inside it

---

## Definition of Done

- [ ] Every sprint record committed as **one** commit, and pushed
- [ ] Team has reviewed and agreed on scope
