@./CONTEXT.md

# CLAUDE.md — project-management/workflows/

Read order: `.claude/CLAUDE.md` → `.claude/MEMORY.md` → this folder's `CONTEXT.md`
(the why, the planning cadence, and the 24-step index, imported above) → this file →
the target `NN-…/` workflow's `CONTEXT.md`/`CLAUDE.md`.

## Purpose (one line)

The ordered PM playbook — twenty-four numbered procedures (`01-feature-map` …
`24-release`) that carry a feature from its decision map and a written story, through
design, GDPR, security, QA, SEO and API gates, into code, documentation, PR, and release.

## How to work here

- **Routing:** never freehand a PM task — open the matching `NN-…/` folder and run its
  `STEPS.md` against its `CHECKLIST.md`. The numbering is the running order. Load the
  matching skills (`story`, `sprint`, `planner`, `gdpr-mechanics`, `security`,
  `qa-tester`, `seo`, `git`, `version`, `completion`) for the heavy steps.
- **Cut, then sprint, then specify story by story** (`CONTEXT.md` → _The planning cadence_;
  owner: `project-management/docs/planning/CADENCE.md`): `02` runs as one batch per map;
  `03` runs once, after every map is cut; each story then runs `04`→`15` before the next,
  sprint by sprint; `16` and `17` run when a sprint's last story clears `15`; `18` runs once,
  after the last sprint clears `17`.
- **Grill first:** every substantial workflow — design, code, test, QA, review, refactor —
  opens with a grilling pass; the owning skill loads `.claude/skills/grill-with-docs` and
  interviews <%DEVELOPER_NAME%> before producing the artefact (`.claude/CLAUDE.md` Section 10).
  Only trivial/mechanical steps skip it.
- **Model:** Opus throughout — authoring a procedure is substantive judgement; fixing a
  checklist typo, bumping a `Last Updated` date, or renumbering a step is a mechanical touch.
- **Concrete steps:** read the workflow `CONTEXT.md` → follow `STEPS.md` in order →
  write the artefact into the matching `src/NN-…/` folder and phase sub-folder → satisfy
  every `CHECKLIST.md` item before marking the step done.
- **Definition of done:** the workflow's checklist is fully ticked, the artefact
  landed in the correct numbered `src/` folder, and the next workflow's prerequisites
  are met.
- **Routing frontmatter:** every `STEPS.md`/`CHECKLIST.md` here carries `workflow`/`phase`/`skills`/`model` frontmatter — read it first and route accordingly (see `.claude/CLAUDE.md` Section 2.5).

## Guardrails

- **The gates bite in order:** no sprint is built until every map is cut; a sprint is not
  planned until its last story clears `15`; **no code starts until `18` has consolidated the
  design**; a PR is not mergeable until `23-pr-and-review/` is signed off; a release follows
  `24-release/` only. Do not skip forward.
- **Do not batch the specify tier.** Only `02` and `03` batch. Running `04` for ten stories,
  then `05` for ten stories, defeats the compounding the loop exists for and guarantees a
  consolidation pass with ten-way collisions instead of two-way ones.
- **Stage-1 design artefacts are frozen once `18` runs** — `USER-STORY-IDEAS/` is the
  audit trail of what each story asked for, never rewritten in place.
- **These are instructional files** — each `CONTEXT.md`, `STEPS.md`, and `CHECKLIST.md`
  stays **≤ 300 code lines**; split an oversized one and make the entry point a thin
  index.
- Every workflow folder keeps its four-file shape (`CONTEXT.md` + `CLAUDE.md` +
  `STEPS.md` + `CHECKLIST.md`).
- **These numbers are a sequence, not a catalogue.** Unlike `code/workflows/` and
  `how-to/workflows/`, inserting one mid-sequence means renumbering everything after it
  and sweeping every reference — including `.claude/skills/`, where a stale number is a
  silent routing failure.
- **Never renumber a `project-management/src/NN-…/` folder to match.** Workflow folders are
  documentation the template owns; `src/` folders hold artefacts a developer wrote. Copier
  cannot move those on update — it relocates its own scaffolding and silently strands the
  developer's files in a folder nothing references. `src/` numbers are **frozen, append only**;
  when the mirroring breaks, the mirroring gives way (`CONTEXT.md` → _…but `src/` numbers are
  frozen_). The sole exception is a release that ships a `.copier/migrations/` script moving the <!-- doc-references: template-only -->
  files across in the same commit — v2.0.0 and v7.0.0, deliberately, not as a routine.
- British English throughout; dates DD/MM/YYYY.

## Output & naming

- **Hand-written:** `STEPS.md` and `CHECKLIST.md` in each folder; `CONTEXT.md` is the
  orientation file (holds the tree).
- **Nothing here is generated** — the artefacts these workflows produce live under
  `project-management/src/`, not in this tree.
- Workflow folders `NN-kebab-case/`; documentation files `SCREAMING-SNAKE-CASE.md`.
