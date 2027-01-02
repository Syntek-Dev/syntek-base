# Workflow: Sprint Plans

**Last Updated**: <%DATE%>

The sprint plan is where capacity meets the specs — the point at which a set of
well-specified stories becomes an ordered, sized piece of work someone can actually start.

## Directory Tree

```text
project-management/workflows/16-sprint-plans/
├── CHECKLIST.md             ← verification checklist before marking complete
├── CLAUDE.md                ← operating rules
├── CONTEXT.md               ← this file (when to use, key concepts, governing documents)
└── STEPS.md                 ← ordered steps to execute
```

## When to use this

Run it once per sprint, when the **last** story in that sprint clears `15-decisions` — the
sprint itself already exists from `03-sprint-planning`, built once for the whole backlog, and
every member has run its own gates `04`–`15`, so the pre-sprint checks are complete by
construction (trigger and prerequisites: `project-management/docs/planning/CADENCE.md` →
_When a sprint plan is written_). It produces a sprint plan document that:

- Confirms the MoSCoW order of the stories `03` slotted into the sprint
- Assigns each story to a development phase (backend → API → frontend)
- Records acceptance criteria, QA scenarios, and definition of done per story
- Captures any outstanding design or security constraints developers must respect

## Key concepts

- Sprint plan documents live in `project-management/src/16-SPRINT-PLANS/`
- Naming: `<exec-order>-SPRINT-PLAN-<sprint-number>.md`, both segments 2-digit zero-padded —
  the prefix is build order, the suffix the sprint (`src/16-SPRINT-PLANS/CLAUDE.md` owns the rule)
- Each plan records: goal, stories (MoSCoW), phase breakdown, and definition of done
- Development phases within a sprint: backend → API → frontend → PR & review
- The sprint plan is the single source of truth for what is in scope and how it is sequenced

## Cross-references

### Governing documents

- `project-management/docs/PLANNING-GUIDE.md` — MoSCoW format and phase breakdown must be correct before writing any sprint plan

### Related reading

- `project-management/src/16-SPRINT-PLANS/` — sprint plan documents
- `project-management/src/02-STORIES/` — story backlog
- `project-management/src/09-GDPR/` — GDPR review output
- `project-management/src/10-SECURITY/` — security review output
- `project-management/src/11-QA/` — QA scenario documents
- `project-management/src/12-SEO/` — SEO docs required per CHECKLIST before sprint planning
- `project-management/src/13-API-DESIGN/` — API design docs required per CHECKLIST
- `project-management/docs/GIT-GUIDE.md` — branch strategy and PR gates that govern the sprint's development phase
- `project-management/docs/VERSIONING-GUIDE.md` — version bump on release
