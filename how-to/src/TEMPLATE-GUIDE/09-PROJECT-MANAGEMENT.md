# The PM Layer — Using `project-management/src/`

**Last Updated**: 21/12/2026

Twenty-four numbered folders is a lot to meet at once. This explains what each is for, which ones
you will actually touch, and the two patterns that govern them — so the layer reads as a system
rather than a filing cabinet.

Read this before `10-FIRST-FEATURE.md`, which walks one feature through it end to end.

---

## The one thing to understand first

**`src/` is the living state of the project, not an archive.**

Every folder is written by a numbered workflow, and every story closes by recording not just what
was planned but **what actually shipped and where it diverged**. That makes `src/` the honest
answer to "what is this project?" — better than the plans alone, which lose the drift, and better
than the codebase alone, which loses the reasoning.

This is why `01-feature-map` reads the whole of `src/` before charting anything new: a feature mapped
against what was really built is mapped against reality.

**Finished work moves aside, not away.** A story, sprint or feature map that reaches `Closed` is
moved into its folder's `archive/` sub-folder, together with its plan — and it is still read. The
archive is frozen history inside `src/`, not a place outside it; every script looks an artefact up
by its ID across the folder **and** its `archive/`. See _Status and boards_ below.

---

## The five tiers

| Tier              | Folders | What happens                                                                |
| ----------------- | ------- | --------------------------------------------------------------------------- |
| **Reference**     | `00`    | Logos and export scripts. Not a workflow stage.                             |
| **Discover**      | `01`    | Chart the feature's decision frontier. Once per feature.                    |
| **Specify**       | `02–14` | Stories per map, sprints once, then the design gates **per story**.         |
| **Decide & plan** | `15–17` | ADRs, then the sprint plan, then the story plan.                            |
| **Record**        | `18–22` | Tests, reviews, findings, bugs, refactors. After code ships. **Per story.** |
| **Record**        | `23`    | Declared incidents. **Not** per story, and no workflow — see below.         |

```text
00-ASSETS      reference
01-FEATURE-MAPS     ← chart it (once per feature)
02-STORIES          ← cut: one batch per map
03-SPRINTS          ← every sprint built once, after every map is cut
04-DATABASE    ┐
05-USER-FLOW   │
06-BRAND-GUIDE │
07-COMPONENTS  ├─ specify: one story at a time, sprint by sprint
08-WIREFRAMES  │
09-GDPR        │
10-SECURITY    │
11-QA          │
12-SEO         │
13-API-DESIGN  │
14-LOGGING     ┘
15-DECISIONS   ← ADRs; end of the per-story loop
16-SPRINT-PLANS┐
17-STORY-PLANS ┘ ← fire when the sprint's last story clears 15
18-TESTS       ┐ ← bar the manual guide in MANUAL/, authored at 17 before code
19-REVIEWS     │
20-FINDINGS    ├─ records, written after the code ships
21-BUGS        │
22-REFACTORING ┘
23-INCIDENTS   ← the incident register; no story, no workflow, no PII
```

**`23-INCIDENTS/` breaks both rules on this page, on purpose.** Every other folder is entered
from a numbered workflow and anchored to a `US###`; this one is entered from a guide
(`how-to/docs/INCIDENT-PRACTICE.md`) and the `/incident` skill, because an incident is
**unplanned** — there is no gate to schedule it through — and it is not caused by, scoped to, or
owned by a story. It is also **PII-free by rule**: the row says an incident happened and how it
ended, while log excerpts, identifiers and any postmortem touching personal data go to the
tracker you named at generation time. Do not go looking for `workflows/23-incidents/`.

**Workflow numbers mirror `src/` numbers through `17`.** `workflows/04-database-schema` writes
`src/04-DATABASE`, and that holds all the way to `workflows/17-story-plans` → `src/17-STORY-PLANS`.
**After `17` the two sequences stop lining up**, and reading them as though they still do is the
usual way to look for a folder that does not exist: `workflows/18-consolidate-design-work` writes
into the design folders `04`–`08` rather than into a `src/18`, and `src/18-TESTS` … `src/22-REFACTORING`
are written by the build and record phases (`19`–`22`) rather than by the workflow sharing each
number. `src/18-TESTS` holds two records, and they do not even share a writer: the manual testing
guide in `src/18-TESTS/MANUAL/` is **authored** by `workflows/17-story-plans`, from the specs and
before any code, and walked at `workflows/22-implementation-documentation`; the automated record
in `src/18-TESTS/AUTOMATED/` is written at `22`; both are only **verified** at `23-pr-and-review`
(`project-management/src/18-TESTS/CLAUDE.md` → _The record lifecycle_).
`src/23-INCIDENTS` has no workflow at all, and `workflows/23-pr-and-review` and
`24-release` have no `src/` folder.

---

## The cadence, in one paragraph

Chart every map (`01`). Cut each map's stories in **one batch** (`02`); once every map is cut,
build **every sprint at once** (`03`). Then, sprint by sprint, take **one story** through the
gates its flags name, `04` to `15`, before starting the next — so each is planned against what
the previous ones settled. When a sprint's last story clears `15`, `16-sprint-plans` and
`17-story-plans` run for it. Once the last sprint clears `17`, `18-consolidate-design-work`
unifies the design work. Only then does code start.

Full rules: `project-management/docs/planning/CADENCE.md`.

---

## Two folder patterns

Most folders tie their artefacts to a story at both ends. The design folders carry an extra stage,
because design fragments across stories in a way compliance does not.

### Three-stage — `04-DATABASE` … `08-WIREFRAMES`

```text
USER-STORY-IDEAS/  →  CONSOLIDATED-IDEAS/  →  IMPLEMENTATION/
  per story             workflow 18              what shipped
  frozen once 18 runs   ← this is what gets built
```

Planning per story means each story designs the tables, flows, tokens, components, and screens it
needs **in isolation**. That is deliberate — it keeps each story thinking end-to-end — but it
guarantees drift: two stories will model the same entity differently or invent the same button
twice. `18-consolidate-design-work` reconciles it before any code.

Each of these folders also keeps one **cumulative** asset outside the stages — `ERD-DIAGRAMS/`,
`DIAGRAMS/`, `guide-build/`, `component-build/`, `SHARED/wireframe.css`. The brand and component
PDFs are regenerated **once**, at consolidation, not per story.

Two rules people get wrong:

- **Stage 1 is frozen, never deleted.** It records what each story asked for and why — the
  evidence when a consolidated decision is questioned later.
- **Build from `CONSOLIDATED-IDEAS/`.** A migration written from a stage-1 design reintroduces
  exactly the fragmentation consolidation removed.

### Two-stage — `11-QA`, `12-SEO`, `13-API-DESIGN`, `14-LOGGING`

```text
PLANNING/  →  IMPLEMENTATION/
```

A lawful basis or an API contract is genuinely per story and does not fragment a shared system, so
these need no consolidation pass. `PLANNING/` before code; `IMPLEMENTATION/` closes it with
evidence afterwards.

---

## Status and boards

Eight folders carry a lifecycle — `01-FEATURE-MAPS`, `02-STORIES`, `03-SPRINTS`, the two plan
folders `16-SPRINT-PLANS` and `17-STORY-PLANS`, and the three records `15-DECISIONS`,
`20-FINDINGS` and `21-BUGS`. Each artefact's `**Status:**` line is the **only**
source of truth for where it stands; the plans carry none of their own and show their parent's.

| You see                   | What it is                                                                    |
| ------------------------- | ----------------------------------------------------------------------------- |
| `STORIES-BOARD.md` etc.   | A generated kanban of that folder, one column per status — **committed**      |
| `stories-board.json/html` | The same board for tooling and the browser — **gitignored**, regenerated      |
| `archive/`                | Where finished artefacts and their plans live — **frozen**, never hand-edited |

A story moves `Open → Pending → In Progress → In Review → Accepted`, then through the customer
statuses unless its `Customer review` flag is `N/A`, and reaches `Completed` once the feedback
window has elapsed. Only then does `pm-archive.sh US###` close it and move it into `archive/`.
**Never hand-edit a board** — it is regenerated by `pm-board.sh --write`, which the pre-commit hook
runs for you — stopping the commit once if a regenerated board is not staged — and CI fails a
stale one. Stage with `git add <paths> $(bash …/pm-board.sh --boards-for <paths>)` and the boards
ride the same `git add`, so the hook never needs to stop. The vocabulary and every transition are owned by the
`completion` skill (`.claude/skills/completion/SKILL.md`); the planning rules behind them by
`project-management/docs/planning/STORIES.md`. The two scripts live in
`project-management/src/00-ASSETS/scripts/`.

---

## Which folders will I actually touch?

For a normal story, most of them are `N/A` — and recording that is the correct outcome, not a
shortcut.

| Folder            | You write here when…                                      |
| ----------------- | --------------------------------------------------------- |
| `01-FEATURE-MAPS` | Starting anything bigger than one story                   |
| `02-STORIES`      | Always                                                    |
| `03-SPRINTS`      | Always — every sprint built once, after all maps are cut  |
| `04-DATABASE`     | The story touches the schema                              |
| `05-USER-FLOW`    | It introduces or changes a user journey                   |
| `06-BRAND-GUIDE`  | It needs a token — usually "reused existing", in 3 lines  |
| `07-COMPONENTS`   | It needs a component — usually "reused existing"          |
| `08-WIREFRAMES`   | It introduces a screen                                    |
| `09-GDPR`         | It touches personal data                                  |
| `10-SECURITY`     | It ships a security surface                               |
| `11-QA`           | Always                                                    |
| `12-SEO`          | It adds a public URL — otherwise `SEO: N/A` with a reason |
| `13-API-DESIGN`   | It adds or changes Django Ninja surface                   |
| `14-LOGGING`      | It emits anything worth an operator seeing                |
| `15-DECISIONS`    | A choice is hard to reverse                               |
| `16`, `17`        | A sprint's last story clears `15` — `17` adds the guide   |
| `18`–`22`         | After the code ships                                      |
| `23-INCIDENTS`    | Something broke in staging or production — never a story  |

---

## Templates, everywhere

Almost every folder ships a `US000`/`000` template — `00-ASSETS/` is the exception, and in the
staged folders (`04`–`08`, `10`) the template sits inside the stage sub-folder rather than at the
folder root. **Copy it; never start from a blank file.** The
templates carry the sections that later gates check for — a hand-rolled artefact passes review and
then fails at the gate that needed the section you did not know about.

Naming is fixed per folder and documented in each `CONTEXT.md`. Descriptors are
`SCREAMING-KEBAB-CASE`; story numbers are zero-padded three digits; dates are `DD-MM-YYYY` in
filenames and `DD/MM/YYYY` in prose.

---

## Four mistakes worth avoiding

1. **Batching a specify gate across the backlog.** Stories are cut in batches and sprints built
   at once, but `04`–`15` are not: all the schemas, then all the flows, throws away the
   compounding the per-story loop exists for — and turns consolidation into a ten-way collision.
2. **Editing stage 1 after consolidation.** It is the audit trail. Corrections go to
   `CONSOLIDATED-IDEAS/`.
3. **Skipping a folder silently.** "No SEO here" is a legitimate answer, recorded as `SEO: N/A`
   with a reason. An absent record is indistinguishable from an overlooked one.
4. **Treating records as paperwork.** `20-FINDINGS` is what makes the next story better, and the
   `IMPLEMENTATION/` records are what make `src/` trustworthy for the next feature's map. Skip
   them and the layer degrades into a plan nobody believes.

---

## Next

- Walk one feature through all of it → `10-FIRST-FEATURE.md`
- The layer's own entry point → `project-management/CONTEXT.md`
- Cadence, stories, sprints → `project-management/docs/PLANNING-GUIDE.md`
- Skills that drive these workflows → `08-CLAUDE-CODE.md`
