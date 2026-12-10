# Handoff — PM archive readiness: grilling round 1 asked, awaiting Sam's answers — 10/12/2026

## Goal

Settle, through `/grill-with-docs`, the open decisions behind `## Archive readiness — 10/12/2026`
in the cut plan. The finished stories, sprints and plans can then be archived and cutting can
resume at RULE-OWNERSHIP S-02 (US015).

## Done

- **`ec9fcdb8`:** `code/src/scripts/audits/doc-references.sh` full run 471 s → 54 s. Record:
  `project-management/src/21-BUGS/BUG-DOC-REFERENCES-FULL-RUN-SLOW-10-12-2026.md`. The follow-on
  gate speed-ups are in `GAPS.md` (the last entry, 10/12/2026).
- **`4062705c`:** `code/src/scripts/syntax/lint.sh --path` no longer lints a non-Markdown file as
  Markdown. Record: `project-management/src/21-BUGS/BUG-US008-LINT-PATH-NON-MARKDOWN-16-11-2026.md`
  (`Fixed`).
- **`2080604d`:** the PR-gate speed handoff pruned. This handoff replaces
  `HANDOFF-PM-ARCHIVE-READINESS-10-12-2026.md`, which is pruned in the same commit.
- **None of the three commits is pushed** (`dev` is ahead of `origin/dev`).

## In-flight

**Round 1 is asked; no answers yet.** The questions are at `project-management/src/02-STORIES/CUT-PLAN.md:241`.

**Pre-answered, and shown to Sam as `Settled` lines:**

- **Restart point.** Cutting resumes at RULE-OWNERSHIP S-02 (US015), by P14 (`CUT-PLAN.md:88`).
  The cut plan's "archive-first?" question re-asks P14, and nothing contradicts P14.
- **Archive eligibility.** The rules are at `project-management/src/00-ASSETS/scripts/pm-archive.sh:10-25`.

**The questions put to Sam, with Claude's recommendation for each:**

| Q   | Question                                                                                        | Recommended                                                                                                                                                                                                                                     |
| --- | ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Q1  | The map order after RULE-OWNERSHIP S-02                                                         | **3:** finish RULE-OWNERSHIP's remaining slices, then follow the archive rank at `CUT-PLAN.md:204-214` (SUBDOMAIN-ROUTING → NAVIGATION → RETRY → CAP-POSTURE). The old map-order rule no longer ranks anything, because every story has shipped |
| Q2  | The `sprint_members()` parser defect (`project-management/src/00-ASSETS/scripts/pm-lib.sh:292`) | **1:** fix the parser so it accepts the `US### ✓` tick, through `bugfix` with a red probe first                                                                                                                                                 |
| Q3  | The four Owed rows whose targets archiving would freeze (`CUT-PLAN.md:228-233`)                 | **3:** fix US007's seven `:556`→`:610` citations and the SPRINT-05/06 precedent text, which should read SPRINT-02's, 07/09/2026. Discharge the SCRIPT-GUARDS counts as history. Move the `INCLUDE_MOBILE` row to NATIVE-MOBILE-SURFACE S-01     |
| Q4  | The retirement route for CLAUDE-DESIGN-HANDOFF                                                  | **3:** defer until the N-007 / N-014 sitting retires it                                                                                                                                                                                         |
| Q5  | When to archive the 13 stories and 8 sprints                                                    | **1:** now, after Q2's fix and Q3's edits, and before US015 is cut                                                                                                                                                                              |

**Untouched:** the stale line "No story has shipped" at `CUT-PLAN.md:159`. It may be corrected
as part of Q1's write-back.

## Next

Re-print round 1 for Sam, or take the answers if he gives them. Then write each decision into
`CUT-PLAN.md`'s _Archive readiness_ section and the rows it touches, and run the next round.

## Next skills

`grill-with-docs` + `grilling` for the decisions. Then, as the answers direct: `bugfix` for
`pm-lib.sh`, `completion` for status, `wayfinder` + `story` to cut US015, and `git` to commit
(push only on Sam's go-ahead).

## Artefacts

- `project-management/src/02-STORIES/CUT-PLAN.md`: P1 and P14 (`:76`, `:88`); _Proposed map
  order_ (`:154`); _Archive readiness_ (`:190-248`); _Owed_ (`:864`).
- `project-management/src/00-ASSETS/scripts/pm-archive.sh` and `pm-lib.sh` (`:292`).
- `project-management/src/03-SPRINTS/SPRINT-01.md` … `SPRINT-08.md`;
  `project-management/src/16-SPRINT-PLANS/`; `project-management/src/17-STORY-PLANS/`.
