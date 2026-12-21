# Your First Feature — Idea to Merged PR

**Last Updated**: 21/12/2026

A walk through the whole process once, so the numbered workflows stop being abstract. Assumes a
generated project with the stack running (`04-QUICKSTART.md`), and that you have read
`09-PROJECT-MANAGEMENT.md` for what the folders are.

---

## The shape

```text
chart (01)  →  specify (02–14)  →  decide & plan (15–17)  →  consolidate (18)  →  implement (19–21)  →  record & ship (22–24)
```

Three properties make this work, and all three are easy to get wrong:

- **Work starts with a feature, not a story.** `01-feature-map` charts the decision frontier and
  settles it. Stories are then _cut from_ the resolved map, which is why they stop rediscovering
  the same cross-cutting questions.
- **Cut and sprint in batches; specify per story.** Stories are cut a whole map at a time, and
  `03` builds every sprint once every map is cut. Then, sprint by sprint, one story goes through
  the design gates to `15-decisions` before the next begins, so each builds on what came before.
- **Sprint plans fire per sprint.** When a sprint's last story clears `15`, `16-sprint-plans` and
  `17-story-plans` run for it. The rule: `project-management/docs/planning/CADENCE.md`.

The rule underneath it all: **a code workflow is never entered directly from a design gate.**
Implementation is reached only through the PM build phases `19`–`21`, themselves gated on
`18-consolidate-design-work` having run.

If that is too much for what you are doing — a spike, a proof of concept, a question you want
answered in an hour — use `/prototype` instead. It exists so the process is not the only option.

---

## Before any of it — four passes, once per project

Four passes run **once per project**, upstream of the numbering above. They are
`how-to/workflows/01-first-time-setup/` Steps 7 to 10, and they run in that order because each
depends on the one before: the brief names the reader, the voice is written for that reader, the
visual direction is the same doctrine in composition rather than copy, and the sizing is done for
that project. They are the easiest things to skip and the most expensive to retrofit.

### Describe what this actually is

`CONTEXT.md` opens with the answer you gave to `PROJECT_DESCRIPTION` at generation. Expand it
into a real brief and confirm it:

- **What it does** — the capability, not the technology.
- **Who it is for** — the actual user, named.
- **What it replaces** — the process, tool, or spreadsheet being displaced.
- **What it deliberately is not** — the nearest thing it will be mistaken for.

That paragraph is the first thing every agent reads in every session, because
`.claude/CLAUDE.md` imports `CONTEXT.md`. Every scope argument you will have — is this in the
feature or not, is this story a Must or a Could — resolves against it. Leave it as a
generation-time one-liner and those arguments resolve against nothing.

### Settle how it speaks, and how it looks

`how-to/src/BRAND-VOICE.md` Section 3 settles the voice — tone, person, formality, the reader, the
never-this line, the say-this-not-that vocabulary. `code/docs/VISUAL-DESIGN.md` Section 3 settles the
visual direction and pins its six axes: alignment, rhythm, contrast, ornament, density, motion.

They are one decision expressed twice, in copy and in composition, and both are read by gates
downstream. Every skill that writes a user-facing string loads the first; every wireframe
(`08-WIREFRAMES/`), every component (`07-COMPONENTS/`) and every page is composed in the second.

**The visual one is the less obvious and the more load-bearing.** Naming a direction is what
makes `VISUAL-DESIGN.md` Section 4.2's ban list decidable — a centred hero is a defect under
`editorial` and correct under `classical-symmetric`. Leave it unnamed and there is nothing to
judge a screen against, which is the vacuum the generic AI look fills.

Settled after ten screens, both are retrofits onto work nobody will go back and redo.

### Size it before you build it

```text
/scale-planning
```

Regenerates `how-to/src/SCALE-ARCHITECTURE/` and `how-to/src/SERVER-ARCHITECTURE/`, which ship
as skeletons full of `TBD — regenerate via /scale-planning`.

The point is not the server tier. It is that this pass asks — while everything is still cheap to
change — how many users, what the read/write mix is, which scaling phase-gate the design must
not foreclose, and what the server and edge have to provide.

**And it is where "not required" gets written down.** The repo is deliberately anti-forecast:
you are not authorised to provision for a million users because you hope for a million users.
What you get instead is a trajectory the architecture must stay _able_ to follow, and an
explicit list of what that means you are **not** building now. That list is what stops the first
feature carrying machinery it will never use — and what stops the fifth one being cornered by a
schema decision made in week one.

Do it after ten features and you are not planning; you are auditing choices already made.

---

## 0. Chart the feature

```text
/wayfinder chart <feature>
```

Produces `project-management/src/01-FEATURE-MAPS/MAP-<FEATURE>.md` via
`project-management/workflows/01-feature-map/` — the open decisions in dependency order, each tagged
research / tracer / grilling / task.

Charting is **one session and settles nothing** beyond research nodes. You then run
`/wayfinder resolve` once per later session: take an unblocked node, settle it by its type,
graduate the answer to an ADR or a `GAPS.md` entry, and redraw the frontier.

Stories may start once every node marked **blocking** is resolved. Fog of war may stay open — a
feature that must be fully known before any story is written is a feature that never starts.

**Skip this only for a single, well-understood story.** If you cannot yet list the decisions the
work depends on, that _is_ the signal to chart it.

## 1. Cut the stories

Cut from the map — not from a conversation — and the whole map in one batch.

```text
Use the `story` skill to cut the stories from MAP-<FEATURE>.md.
```

Produces one `project-management/src/02-STORIES/US###.md` per slice (US001.md, for a first story)
via `project-management/workflows/02-story-creation/`, committed together.

It opens with **one grilling round** over what the map has not already answered, grouped by slice,
each question carrying a recommended answer — the specific role, the measurable benefit, the edge
cases, the MoSCoW split. Answer properly; everything downstream inherits these decisions.

A finished story has: role, goal, benefit, MoSCoW priority, Gherkin acceptance criteria, all 13
FLAGS rows, tasks, a **provisional** estimate, and a status.

## 2. Build the sprints

`project-management/workflows/03-sprint-planning/` → `src/03-SPRINTS/SPRINT-##.md` (SPRINT-01.md,
for a first sprint). It runs **once, after every map is cut**: one grilling round over the sprint
goals and any MoSCoW or dependency conflict, then the whole backlog slotted into numbered sprints
against the capacity ceiling.

For a first feature that is the only map, so you run it straight after the cut. The estimates are
re-checked at `15-decisions`; growth is absorbed by the sprint's grace first.

## 3. Work the design gates

Only the ones your story actually touches:

| Gate            | Workflow                | Needed when                                           |
| --------------- | ----------------------- | ----------------------------------------------------- |
| Database schema | `04-database-schema/`   | New models or a schema change                         |
| User flow       | `05-user-flow-design/`  | A multi-step journey                                  |
| Brand tokens    | `06-brand-guides/`      | A token is needed — usually "reused existing"         |
| Components      | `07-component-designs/` | A component is needed — usually "reused existing"     |
| Wireframes      | `08-wireframes/`        | New UI — **no frontend work starts without sign-off** |
| GDPR            | `09-gdpr-compliance/`   | Any personal data                                     |
| Security        | `10-security-checks/`   | Auth, permissions, or sensitive data                  |
| QA              | `11-qa-checks/`         | Always — test scenarios written before code           |
| SEO             | `12-seo-checks/`        | New public pages                                      |
| API design      | `13-api-design/`        | New or changed Ninja endpoints                        |

Each writes its artefact under the matching numbered `src/` folder, tied to US001. US001 clears
every gate it needs, through `15`, before US002 starts.

Specification is where thinking is cheapest — spend the effort here, before code exists.

## 4. Decide and plan

**ADRs** (`15-decisions/`) capture choices with consequences, so they are not re-litigated in
review six weeks later.

**Sprint plan** (`16-sprint-plans/`) — the definitive assignments and per-phase breakdown, written
once the sprint's last story clears `15`, because the gates constrain it.

**Story plan** (`17-story-plans/`) — `<exec-order>-STORY-PLAN-US001-<DESCRIPTOR>.md`; the 2-digit
prefix is the story's place in the settled build order across the backlog, so a first feature with
nothing built ahead of it is `01-`. **This is what you code from.** It references the sprint plan,
the decisions, and every specification above it.

**Manual testing guide** (same workflow) —
`project-management/src/18-TESTS/MANUAL/US###-MANUAL-TESTING.md`, written beside the plan from the
specifications alone, every result left blank. It says what the build should do before there is a
build to agree with. The Red phase turns every row a test can reach into one, and every row —
automated or not — is still walked by hand at the documentation gate (Section 8).

## 5. Branch

```bash
git switch -c us001/short-description
```

Branch naming is enforced: `us###/<short-desc>` for story work, `pm/<short-desc>` for process and
documentation. Full rules in `project-management/docs/GIT-GUIDE.md`.

## 6. Build

Three PM phases drive the code workflows:

| Phase               | Drives                                                                                                                                            |
| ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| `19-backend-code/`  | `code/workflows/01-implement-story/` **entered here**, plus `02-tdd-cycle/`, `03-database-migration/`, and `12-rust-extension/` on a Rust project |
| `20-api-code/`      | The same `01` pass continues — `04-api-design/`, `02-tdd-cycle/`, `08-security-hardening/`, and `05-mcp-server/` for an agent-facing surface      |
| `21-frontend-code/` | The same `01` pass closes here — `02-tdd-cycle/`, and `13-desktop-app/` on a desktop project                                                      |

**`01-implement-story` wraps all three; it does not sit under one of them.** Its own procedure runs
plan → red tests → models and migration → services → endpoints → frontend as one sequence, so it is
entered once at `19` and closed at `21`, never re-run per phase. The canonical map of which PM
workflow pairs with which code workflow is the cross-layer table in the root `REFERENCES.md` —
neither layer restates it.

Test-first throughout — Red, Green, Refactor:

```bash
bash code/src/scripts/tests/backend.sh            # full suite
bash code/src/scripts/tests/backend.sh -k test_x  # one test
bash code/src/scripts/tests/all.sh --coverage     # enforce the floor
bash code/src/scripts/tests/test-record.sh US###  # the story's test record — see Section 8
```

`test-record.sh` is deliberately **not** a runner — it reads the reports a run leaves in
`code/src/scripts/tests/reports/`, so a red run records as faithfully as a green one, and the
runners' exit codes stay untouched. It only sees a test that declares the story it belongs to:
tag each one as you write it — `@pytest.mark.story("US###")` on a pytest test (inheritable from
its class or module), `tags: [US###]` in a Bruno request's `meta` block. Nothing blocks on a
missing tag; `bash code/src/scripts/audits/story-markers.sh` lists them and exits 0. The cost is
silent — an untagged test is simply absent from the record. Full marker rules:
`code/docs/testing/TAXONOMY.md` — _Markers_.

Migrations:

```bash
bash code/src/scripts/database/migrate.sh make --app <app>
bash code/src/scripts/database/migrate.sh run
```

Coverage floors are 75 % line and branch, 90 % on auth. Stubs written to reach the floor are not
acceptable — the stub audit catches them.

## 7. Review

```text
Run a review pass on this branch before I raise a PR.
```

`code/workflows/07-review/` — OWASP coverage, coding principles, coverage floors. A separate
dispatch from the one that wrote the code.

For anything touching auth, permissions or personal data, also load the `security` skill.

## 8. Document — the hard gate

**Nothing commits until this is done.** `project-management/workflows/22-implementation-documentation/`
owns it:

- update the directory tree in every affected `CONTEXT.md`
- create `CONTEXT.md` + `CLAUDE.md` in every new directory
- write the implementation records — GDPR, security, QA, SEO, API, review
- write the automated test record,
  `project-management/src/18-TESTS/AUTOMATED/US###-TEST-STATUS.md`, whose suite, coverage and
  per-test tables `test-record.sh` generates between its `BEGIN GENERATED` markers, and **walk**
  the manual testing guide written at `17`,
  `project-management/src/18-TESTS/MANUAL/US###-MANUAL-TESTING.md`, a tester or Claude Chrome
  marking every row as it is executed. A row the build deliberately departed from is amended with
  its reason and recorded as a finding — never quietly rewritten to match. **Workflow `22` writes
  the one and walks the other**; `23-pr-and-review` only verifies them
- route findings: `20-FINDINGS/`, bugs to `21-BUGS/`, refactors to `22-REFACTORING/`
- update `GAPS.md` and `DEFERRED.md`
- refresh the code-review-graph, with graphify's code layer alongside (advisory); its doc layer
  is the developer's `/graphify --update`

## 9. Raise the PR

```text
Raise a PR for this branch.
```

`project-management/workflows/23-pr-and-review/`. The `pre-pr-check.sh` hook fires before
`gh pr create` and runs eight gates — format, lint, typecheck, tests, security, stubs, cloc,
lockfiles. It blocks the PR rather than letting CI find it later.

Feature branches are cut from `dev` and always target `dev`, never `testing`, `staging` or
`main` directly:

```text
us###/feature  →  dev  →  testing  →  staging  →  main
```

A second developer reviews on `dev`, the QA team checks on `testing`, and the client accepts on
`staging` — QA comes before the client sees anything.

## 10. Close the story

A story is not closed in one step. The `completion` skill records each transition on its
`**Status:**` line with a row in its _Status history_: `In Review` while review and QA run, then
`Accepted` once both pass — or `Rejected`, which sends it back to `Pending`. From `Accepted` it goes
to the customer on staging (`Customer Review`, then `Customer Accepted` or `Customer Rejected`),
unless its `Customer review` flag is `N/A`. It becomes `Completed` only once the feedback window
has elapsed, and `pm-archive.sh US###` then closes it and moves it, with its plan, into
`02-STORIES/archive/`. The boards regenerate when a commit
touches a PM artefact; the hook stops that commit once so you can stage the regenerated board. The statuses and the clock are the
`completion` skill's to define (`.claude/skills/completion/SKILL.md`).

---

## What this feels like the first time

Slow. You will write more specification than code, and the grilling passes will ask questions you
would rather have skipped.

The payoff is on the fifth story, not the first: the decisions are recorded, the agents have real
context to work from, and a review can check the code against something other than the reviewer's
memory of a conversation.

If it is genuinely too heavy for a given piece of work, that is what `/prototype` and
`/teach` are for. Reach for them rather than doing the process badly.

---

## Next

- Take it to a server → `13-DEPLOYMENT.md`
- Something went wrong → `15-TROUBLESHOOTING.md`
