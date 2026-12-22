@./CONTEXT.md

# CLAUDE.md — workflows/03-sprint-planning/

Read order: `.claude/CLAUDE.md` → `.claude/MEMORY.md` → this folder's `CONTEXT.md`
(when-to-use, key concepts — imported above) → this file.

## Purpose (one line)

Run **once, after every map is cut**, and slot the whole backlog into numbered
`SPRINT-##.md` records — goal, member stories, MoSCoW scope — before any design work begins.

## How to work here

- **Routing:** run `STEPS.md` against `CHECKLIST.md`; use `sprint`.
  **Hard gate:** read `docs/PLANNING-GUIDE.md` before writing — the MoSCoW
  format must be correct.
- **Charting is upstream:** an uncharted epic goes back to `01-feature-map` (wayfinder) and
  `02-story-creation` — this workflow never decomposes one into stories.
- **Model:** Opus throughout.
- **Concrete steps:** confirm every map is cut — every `MAP-*.md` Slices row outside
  `archive/` carries a `US###` → one grilling round over the sprint goals and any MoSCoW or
  dependency conflict → **one `sprint` dispatch** that slots every story into numbered sprints
  against the capacity in `docs/planning/CADENCE.md` → write each `SPRINT-##.md` in
  `project-management/src/03-SPRINTS/` with its goal, Story Summary and MoSCoW scope → compute
  each FLAGS table as the **union** of its member stories' flags → **one commit** for the set.
- **The flags are computed, not authored** — the union of the Story Summary's stories, narrowed
  only for an explicit Part A / Part B split. Rule: `docs/planning/SPRINTS.md`.
- **Definition of done:** every story sits in exactly one `SPRINT-##.md`, no sprint exceeds its
  grace, and no story precedes a dependency; the definitive per-sprint plan is
  `workflows/16-sprint-plans/`, written once the sprint's last story clears `15` — do not write
  phase breakdowns here.
- **Re-runs:** only when a `15` re-estimate pushes a story across a dependency
  (`docs/planning/CADENCE.md` → _Then cut, then sprint, then specify story by story_).
- **Routing frontmatter:** this folder's `STEPS.md` and `CHECKLIST.md` carry `skills`/`model` frontmatter — read it first (see `.claude/CLAUDE.md` Section 2.5).

## Guardrails

- **This record slots; `16` sequences.** Phase breakdown and the GDPR/security/QA constraints
  belong to `workflows/16-sprint-plans/` — those gates run after `03`, per story — so keep the
  two distinct.
- Check every slotting against its dependencies and its MoSCoW priority before committing — a
  story never lands in an earlier sprint than one it depends on.
- Documentation only — no code.

## Output & naming

- **Hand-written:** the sprint record and `STEPS.md`/`CHECKLIST.md` updates.
- **Generated:** the sprint's row on `src/03-SPRINTS/SPRINTS-BOARD.md` (`pm-board.sh --write`).
  A sprint starts `Planned`; `Done` and `Closed` are recorded by `completion` and
  `pm-archive.sh SPRINT-##` (which moves the record and its plan into `archive/`).
- High-level records `SPRINT-##.md` in `src/03-SPRINTS/`; detailed plans
  `<exec-order>-SPRINT-PLAN-<sprint-number>.md` live under `src/16-SPRINT-PLANS/` (rule:
  `src/16-SPRINT-PLANS/CLAUDE.md`); dates DD/MM/YYYY.
