# Handoff — PM archive readiness and the resolve order — 10/12/2026

## Goal

Settle the three open decisions behind the new _Archive readiness_ section of the cut plan through
a `/grill-with-docs` pass, so the finished stories, sprints and their plans can be archived and the
next maps resolved towards `Closed`.

## Done

- `project-management/src/02-STORIES/CUT-PLAN.md` — added `## Archive readiness — 10/12/2026`
  (:190-248); header bumped to 0.2.8, Last Updated 10/12/2026. Uncommitted on `dev`.
- Format check (`code/src/scripts/syntax/format.sh --file-type markdown`) and
  `pm-board.sh --check` both pass.
- Measured by `pm-archive.sh <ID> --dry-run`, nothing archived:
  - **Maps:** none eligible. Nine read `Complete` but have uncut slices.
  - **Stories:** all 13 live stories (US001-US010, US012-US014) eligible, each moving with its
    story plan.
  - **Sprints:** SPRINT-01 to SPRINT-08 all refused (parser defect, below).
- Confirmed v7.11.0 is on `origin/main` (`9ff04ced`, PR #47), so P14's pause condition is met.

## In-flight

- `project-management/src/02-STORIES/CUT-PLAN.md:241` — _Questions for Sam_, three open. **These
  are settled by `/grill-with-docs`** (Sam, 10/12/2026), which writes each answer back into this
  section and the rows it touches:
  1. Resolve order: archive-first (SUBDOMAIN-ROUTING → NAVIGATION → RETRY-AND-IDEMPOTENCY →
     CAP-POSTURE) or P14's restart at RULE-OWNERSHIP S-02 (US015, provisional).
  2. CLAUDE-DESIGN-HANDOFF retires into MAP-DESIGN-HANDOFF, but `pm-archive.sh` archives only
     with every slice cut. Does it get marked slices retired, or a retirement route in the script?
  3. Four Owed rows target files that archiving freezes (US007 citations; SPRINT-05/06 CLOSED
     paragraphs; MAP-SCRIPT-GUARDS counts at eight sites; `INCLUDE_MOBILE` criteria in
     US009-US012). Do each now, or drop them as discharged?
- `project-management/src/00-ASSETS/scripts/pm-lib.sh:292` — `sprint_members()` full-matches the
  cell against `US\d{3}`, so the `US### ✓` completion tick on every Story Summary row hides all
  members. Not yet fixed; Sam was asked and has not answered.
- The cut plan's line "No story has shipped — US001 to US014 all read `Open`" under _Proposed map
  order_ is stale. The new section says so; the line itself is untouched.

## Next

Run `/grill-with-docs` on the three questions at `CUT-PLAN.md:241`, starting with Q1, the resolve
order.

## Next skills

`grill-with-docs` (+ `grilling`) for the decisions; `wayfinder` and `story` once cutting resumes;
`completion` for status semantics; `git` to commit. A `pm-lib.sh` parser fix goes through `bugfix`.

## Artefacts

- `project-management/src/02-STORIES/CUT-PLAN.md` — P1, P2, P4, P5, P11, P12, P14 (:75-88); map
  sections; _Owed_.
- `project-management/src/01-FEATURE-MAPS/` — the 25 live maps; `FEATURE-MAPS-BOARD.md`.
- `project-management/src/00-ASSETS/scripts/pm-archive.sh` (eligibility rules :10-25) and
  `pm-lib.sh` (:292, :490-512).
- `project-management/src/03-SPRINTS/SPRINT-01.md` … `SPRINT-08.md`;
  `project-management/src/16-SPRINT-PLANS/01-` … `08-SPRINT-PLAN-*.md`;
  `project-management/src/17-STORY-PLANS/01-` … `14-STORY-PLAN-*.md`.
- Release: tag `v7.11.0`, `origin/main` `9ff04ced`.
