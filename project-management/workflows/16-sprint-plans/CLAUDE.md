@./CONTEXT.md

# CLAUDE.md — workflows/16-sprint-plans/

Read order: `.claude/CLAUDE.md` → `.claude/MEMORY.md` → this folder's `CONTEXT.md`
(when-to-use, key concepts — imported above) → this file → `STEPS.md`
then `CHECKLIST.md`.

## Purpose (one line)

The detailed sprint-planning workflow — once the sprint's last story clears `15`, confirm and
sequence the stories `03` slotted into it as a `<exec-order>-SPRINT-PLAN-<sprint-number>.md` in
`src/16-SPRINT-PLANS/`, assigning each to the backend → API → frontend phase chain. It never
selects (`docs/planning/CADENCE.md` → _When a sprint plan is written_).

## How to work here

- **Routing:** run `STEPS.md` in order; drive with the `sprint`
  skill. The hard gate `docs/PLANNING-GUIDE.md` (MoSCoW + phase
  breakdown) must be read before Step 1. Prerequisites: every story in the sprint has cleared
  `15-decisions` — so GDPR (`workflows/09-gdpr-compliance`), security (`10`) and QA (`11`) are
  complete wherever its flags name them — and carries full acceptance criteria.
- **Model:** Opus throughout — the plan is substantive judgement; version-header bumps and
  status flips are mechanical touches.
- **Concrete steps:** grill <%DEVELOPER_NAME%> on the Step 0 questions
  (`.claude/skills/grill-with-docs`), drawing the round from the recorded answers
  (`.claude/skills/grilling/SKILL.md` → _A decision already recorded is a fact_)
  → read `docs/PLANNING-GUIDE.md` → confirm the slotted stories, prioritise
  MoSCoW, record goal, phase breakdown, acceptance criteria, QA scenarios, and
  definition of done per story → write `<exec-order>-SPRINT-PLAN-<sprint-number>.md` into
  `src/16-SPRINT-PLANS/` → satisfy `CHECKLIST.md`.
- **Definition of done:** the plan is the single source of truth for what is in scope
  and how it is sequenced; it unlocks story planning and the development phases
  (`workflows/17`→`23`).
- **Routing frontmatter:** this folder's `STEPS.md` and `CHECKLIST.md` carry `skills`/`model` frontmatter — read it first (see `.claude/CLAUDE.md` Section 2.5).

## Guardrails

- **A feature is not codeable until workflows 02–17 are complete** — this plan and the
  story plan that follows it close the design phase and open implementation.
- Pre-development artefacts (SEO, API design) required per `CHECKLIST.md` must exist
  before a story enters the plan.
- Development phases run in strict order: backend → API → frontend → PR & review.
- Documentation workflow — no code here. Instructional `.md` files ≤ 300 code lines.

## Output & naming

- **Hand-written:** `STEPS.md`, `CHECKLIST.md`; the plan
  `<exec-order>-SPRINT-PLAN-<sprint-number>.md` (both segments 2-digit zero-padded — rule:
  `src/16-SPRINT-PLANS/CLAUDE.md`) under `src/16-SPRINT-PLANS/`, cross-linked to its
  `SPRINT-##` and constituent `US###`.
- Documentation `SCREAMING-SNAKE-CASE.md`; workflow folders `NN-kebab-case/`; dates
  DD/MM/YYYY.
