# Workflow: Sprint Planning

**Last Updated**: <%DATE%>

The sprint record fixes each goal and its member stories before design work starts, so that
design is bounded by a decision rather than the other way round.

## Directory Tree

```text
project-management/workflows/03-sprint-planning/
├── CHECKLIST.md             ← verification checklist before marking complete
├── CLAUDE.md                ← operating rules
├── CONTEXT.md               ← this file (when to use, key concepts, governing documents)
└── STEPS.md                 ← ordered steps to execute
```

## When to use this

Use this workflow **once, after every map is cut to stories**, to slot the whole backlog into
numbered sprint records — each with its goal, member stories, and MoSCoW scope — before any
design work begins. It re-runs only when a `15` re-estimate pushes a story across a dependency.
The cadence: `project-management/docs/planning/CADENCE.md`.

> **Note:** This workflow produces a high-level sprint record (`SPRINT-##.md`).
> The detailed sprint plan (story assignments, phase breakdown, GDPR/security/QA constraints)
> is written later via `workflows/16-sprint-plans/`, once the sprint's last story clears `15`.

## Key concepts

- Sprint records are saved as `SPRINT-##.md` in `project-management/src/03-SPRINTS/`
- Use MoSCoW prioritisation (Must / Should / Could / Won't) to order the backlog into sprints
- One grilling round, one `sprint` dispatch and one commit build every sprint at once
- This record captures intent; the definitive plan comes from `workflows/16-sprint-plans/`

## Cross-references

### Governing documents

- `project-management/docs/PLANNING-GUIDE.md` — MoSCoW format must be correct before writing any sprint record

### Related reading

- `project-management/docs/planning/CADENCE.md` — the cadence and the sprint capacity table
- `project-management/src/01-FEATURE-MAPS/` — every map's Slices must be cut before this runs
- `project-management/src/02-STORIES/` — story backlog
- `project-management/src/03-SPRINTS/` — sprint records
- `project-management/src/16-SPRINT-PLANS/` — detailed sprint plans (written after checks)
- `project-management/workflows/16-sprint-plans/` — detailed planning workflow
- `project-management/src/09-GDPR/` — GDPR reviews, run per story after this workflow
- `project-management/src/10-SECURITY/` — security assessments, run per story after this workflow
- `project-management/src/11-QA/` — QA plans, run per story after this workflow
