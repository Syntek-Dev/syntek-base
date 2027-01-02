@./CONTEXT.md

# CLAUDE.md — workflows/02-story-creation/

Read order: `.claude/CLAUDE.md` → `.claude/MEMORY.md` → this folder's `CONTEXT.md`
(when-to-use, key concepts — imported above) → this file.

## Purpose (one line)

The first PM gate after the map — cut every ready slice of **one** resolved map into
well-formed `US###` stories in one batch, before any design or code begins.

## How to work here

- **Routing:** run `STEPS.md` against `CHECKLIST.md`; load `story`
  for the drafting. Story creation is pre-code — no hard safety gates apply.
- **Input:** one resolved map (`src/01-FEATURE-MAPS/MAP-<FEATURE>.md`), the next in the cut
  order (`src/02-STORIES/CUT-PLAN.md`) — **every** Slices row still reading `—` whose nodes are
  resolved, each with its title, flag manifest and Carries cell. Stories are cut from the map,
  never invented from a conversation (`docs/planning/STORIES.md`).
- **No map, no cut:** an epic without a resolved map goes back to `01-feature-map/` to be
  charted with `.claude/skills/wayfinder/SKILL.md` before any `US###` is cut from it.
- **Model:** Opus throughout.
- **Concrete steps:** load every ready slice row of the map → **one** grilling round for the
  batch, grouped by slice → **one `story` dispatch per slice, in parallel** → fill each story's
  FLAGS table, surfacing GDPR, security, and SEO acceptance criteria per the `docs/` guides →
  number in slice and dependency order, across `project-management/src/02-STORIES/` and its
  `archive/` → save each `US###.md`, back-fill the map and `CUT-PLAN.md` →
  `pm-board.sh --write` once → **one commit per map**. Then the next map; `03` waits for the last.
- **Definition of done:** every ready slice of the map is a `US###.md` with testable acceptance
  criteria complete enough to seed `code/workflows/02-tdd-cycle/`, all 13 FLAGS rows filled, and
  a **provisional** estimate re-checked at `15-decisions` (`docs/planning/CADENCE.md` → _Then
  cut, then sprint, then specify story by story_); checklist satisfied.
- **Routing frontmatter:** this folder's `STEPS.md` and `CHECKLIST.md` carry `workflow`/`phase`/`skills`/`model` frontmatter — read it first (see `.claude/CLAUDE.md` Section 2.5).

## Guardrails

- **Acceptance criteria must be testable** — they become the QA scenarios
  (`docs/QA-GUIDE.md`) and the TDD cases; vague criteria block the story.
- Stories that touch personal data must capture the GDPR requirement
  (`docs/GDPR-GUIDE.md`); public-facing pages must carry SEO criteria
  (`docs/SEO-CHECKLIST.md`); security-relevant behaviour must be named
  (`docs/SECURITY-GUIDE.md`).
- This is documentation only — no code, secrets, or `.env` content.

## Output & naming

- **Hand-written:** the story file and any updates to `STEPS.md`/`CHECKLIST.md`.
- **Generated:** the story's row on `src/02-STORIES/STORIES-BOARD.md` (`pm-board.sh --write`).
- Stories `US###.md` — three-digit zero-padded (`US001.md`); template at
  `src/02-STORIES/US000-TEMPLATE.md`; dates DD/MM/YYYY.
