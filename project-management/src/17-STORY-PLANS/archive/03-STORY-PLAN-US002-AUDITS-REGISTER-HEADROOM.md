# STORY-PLAN-US002 — The audits register regains the headroom nine new gates need

| Field  | Value                              |
| ------ | ---------------------------------- |
| Date   | 02/09/2026                         |
| Branch | `us002/audits-register-headroom`   |
| Sprint | SPRINT-02 · Wave 0 · build order 1 |
| Author | <%ORG_NAME%>                       |
| Status | `Open`                             |

<!-- RENAMED 08/09/2026, by `git mv`: this file took its `03-` prefix that day and carried the
     same name without it before. The old name is not written out here, and no dead filename is
     backticked anywhere in this change — `code/src/scripts/audits/doc-references.sh` reads
     backticked tokens and would record every one as an unresolvable instance citation. The
     convention settled 08/09/2026 is `<exec-order>-STORY-PLAN-US###-<SCREAMING-KEBAB-DESC>.md`,
     the prefix 2-digit zero-padded. It is the story's position in the settled build order across
     the WHOLE backlog — US007, US001, US002, US003, US004, US005, US006 — not its sprint and not
     a per-sprint counter, so US002 is third, opening SPRINT-02. It is RENUMBERED whenever build
     order changes, which is the OPPOSITE of the sibling rule for the sprint plans: a sprint plan
     carries two numbers and a mismatch between them is information, while a story plan carries
     one, so its prefix must track build order or it says nothing. `../CLAUDE.md` owns the rule.
     Every story-plan citation in this file was repointed the same day. The `| Date |` row above
     is this plan's authoring date and is not bumped for a rename; the `| Sprint |` row is
     untouched — the prefix records build order, the row records the sprint, and the two are
     different facts. -->

<!-- The Sprint row read "SPRINT-01 · Wave 0 · build order 1" from 02/09/2026 until 07/09/2026.
     Superseded by the cascade re-plan the note below records. Wave 0 is the story's position in
     its feature map's cutting order (../../02-STORIES/archive/US002.md, its PROVENANCE comment and its
     Dependencies section) and does not move with the
     sprint; build order 1 is unchanged in figure — it was first of {US002, US001} and is now first
     of {US002, US003}. DE-NUMBERED 08/09/2026: this comment cited "../../02-STORIES/archive/US002.md:16, :98"
     until that day. On 08/09/2026 :16 is still the wave-0 sentence of that story's PROVENANCE
     comment and :98 its first Dependencies bullet ("Wave 0 of the cutting order"), so both
     resolved; named by section because a line number into a story file moves with every edit
     above it. -->

> **US002 moved from SPRINT-01 to SPRINT-02 on 07/09/2026, before any sprint was worked.** US007 —
> the story `**Status:**` vocabulary gets one owner, `Must Have`, 5 SP — was cut that day and has
> to ship **before** this story, because the `register-indexes.sh` fixtures this story's line of
> work unblocks are built against whichever vocabulary is canonical when they are written.
> <%DEVELOPER_NAME%> settled a full cascade rather than an execution reorder: US007 into SPRINT-01,
> this story to SPRINT-02, US003 back to SPRINT-02 as its `Should` stretch, US004 to SPRINT-03,
> US005 to SPRINT-04. Its `Must` tier, its wave-0 position and its content are unchanged — only the
> sprint moved, and **one ordering constraint arrived with the move: US007 (SPRINT-01) ships
> first.** That is an ordering, not a content dependency; the story's own Dependencies still read
> "No upstream dependencies", which `../../03-SPRINTS/archive/SPRINT-02.md` → _Dependencies_ records as true
> of content and owed a correction by `02-story-creation`. Consequences for this plan: the
> Dependencies table below is corrected in place for the new membership; the `Sprint plan` row
> names `02-SPRINT-PLAN-02.md`, rewritten the same day to {US002, US003} at 8 / 11 as the
> sprint-plan half of the six-artefact discipline — it opens its `Must` table with this story,
> indexes this plan, and mirrors `../../03-SPRINTS/archive/SPRINT-02.md`. A full `16-sprint-plans` pass,
> re-derived from the members' own gate artefacts with its own grilling, is the one thing still
> owed; where plan and record disagree before it runs, the record wins. `Date` above is this
> plan's authoring date and is deliberately not bumped, on the precedent
> `04-STORY-PLAN-US003-ABSENCE-GUIDE.md` set on 05/09/2026.

<!-- The note's sprint-plan sentence read, from 07/09/2026 until 08/09/2026: "the `Sprint plan`
     row names `02-SPRINT-PLAN-02.md`, which on 07/09/2026 still describes US004 alone and is owed
     a rewrite by `16-sprint-plans` — until it runs, `../../03-SPRINTS/archive/SPRINT-02.md` is the
     authoritative statement of this sprint and the plan on disk is not." Written while a sibling
     agent was rewriting that plan in the same pass; it described the file's 05/09/2026 state and
     was false by the time the change was committed. Corrected against the plan as it stands on
     disk. -->

Implements `../../15-DECISIONS/ADR-US002-SPLIT-TARGET-IS-A-BOUND-PATH-02-09-2026.md` <!-- doc-references: template-only -->
(a register under length pressure splits rather than relocating) and
`../../15-DECISIONS/ADR-US002-BLIND-GATE-LEAVES-THE-FLAG-02-09-2026.md` <!-- doc-references: template-only -->
(a gate that cannot read the files under test leaves the manifest).

> **Source authority.** Where this plan and `../../02-STORIES/archive/US002.md` <!-- doc-references: template-only --> differ on a line
> count, **this plan wins** — its figures are measured section by section and reconcile to
> `docs-length.sh`. Where they differ on what must survive, **the story wins**. On what a
> documentation file may weigh and which half of a pair a line belongs in,
> `code/docs/DOCUMENTATION-LENGTH.md` and `code/docs/DOCUMENTATION-PAIRING.md` win over both.

---

## Problem Statement

**Requirement confirmed 09/10/2026 (Q2):** the split target is the paired `slop-family/`
directory. Its governing ADR is now Accepted; every active destination and measurement below
uses that shape. The superseded bare sibling remains historical evidence only.

`code/src/scripts/audits/CONTEXT.md` is at **298 counted lines against a 300-line limit — two
lines of headroom**. It is the register for the audit suite, and every new audit script must add
**three rows** to it: a Directory Tree row, a script-inventory row and a Dependencies row.

**Nine audits are queued across eight slices and seven maps**, so 27 lines are due. The
Dependencies table is separately **four rows short for scripts that already exist** — 24 scripts,
20 rows. _(Figures as written, 02/09/2026. Re-cut 03/11/2026 at the build's first step — see
**The re-cut** under the arithmetic: 299 lines, eleven audits and 33 rows due, 27 scripts and 22
rows.)_ The next story to write a gate cannot register it, and an audit absent from the register
reads as a suite that is complete when it is not.

This story is wave 0 and Must because those nine stories all land red without it.

## Reference Documents (code/docs gate map)

| Concern                      | Document                                                                                             | What it binds here                                                                                                                                                                                                                                   |
| ---------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Length limit and the ratchet | `code/docs/DOCUMENTATION-LENGTH.md`                                                                  | The 300 limit, the 270 warn tier, the dated allowance, and Section 6 on relocation                                                                                                                                                                   |
| Which half a line belongs in | `code/docs/DOCUMENTATION-PAIRING.md`                                                                 | Orientation vs operating rules; `:62-64` names rationale as the highest-value orientation                                                                                                                                                            |
| Reporting a gate's result    | `code/docs/GATE-REPORTING.md`                                                                        | Two of this story's gates cannot see it; neither may be reported as a pass                                                                                                                                                                           |
| The register's own rules     | `code/src/scripts/audits/CLAUDE.md`                                                                  | "Add the row to `CONTEXT.md`'s inventory and requirements tables in the same change"                                                                                                                                                                 |
| Story                        | `../../02-STORIES/archive/US002.md` <!-- doc-references: template-only -->                                      | Nine scenarios, the acceptance the plan implements                                                                                                                                                                                                   |
| QA                           | `../../11-QA/PLANNING/QA-PLAN-US002-AUDITS-REGISTER-HEADROOM.md` <!-- doc-references: template-only --> | Eleven resolved AC-gaps and the scenario tables                                                                                                                                                                                                      |
| Sprint plan                  | `../../16-SPRINT-PLANS/archive/02-SPRINT-PLAN-02.md` <!-- doc-references: template-only -->                     | Build order, phase disposition, gate-honesty constraint. Rewritten 07/09/2026 to {US002, US003} as the mirror of `../../03-SPRINTS/archive/SPRINT-02.md`; a full `16-sprint-plans` pass is still owed, and the record wins where the two disagree until it runs |

<!-- The Sprint plan row named `../../16-SPRINT-PLANS/archive/01-SPRINT-PLAN-01.md` from 02/09/2026 until
     07/09/2026, when this story moved to SPRINT-02. On 07/09/2026 this comment went on: "That
     plan still lists US002 first in its build order and is itself stale against
     ../../03-SPRINTS/archive/SPRINT-01.md; rewriting it is a 16-sprint-plans pass that CADENCE.md's
     prerequisite — every member cleared 15 — does not yet license, US007 having cleared only 02
     and 03 on 07/09/2026. The row names the plan of the sprint the `| Sprint |` row names, and
     says in its own cell that the file on disk describes the previous membership, rather than
     pointing at a plan that names this story but not its sprint." CORRECTED 08/09/2026:
     01-SPRINT-PLAN-01.md was brought into line the same day, in the same pass — US007 then US001
     at 10 / 11, this story moved to its Won't list with a pointer here — as the mirror half of the
     six-artefact discipline. The CADENCE.md prerequisite that comment cites withholds only the
     FULL 16-sprint-plans pass, until US007 clears 15-decisions; that pass is still owed for
     SPRINT-01 and that plan's own header comment says so. The 07/09/2026 cell above read: "Build
     order, phase disposition, gate-honesty constraint — **owed a `16-sprint-plans` rewrite**; it
     describes US004 alone on 07/09/2026, and `../../03-SPRINTS/archive/SPRINT-02.md` is authoritative until
     it runs". -->

**Not applicable, and why:** `../../04-DATABASE/`, `../../05-USER-FLOW/`, `../../06-BRAND-GUIDE/`,
`../../07-COMPONENTS/`, `../../08-WIREFRAMES/`, `../../09-GDPR/`, `../../10-SECURITY/`, `../../12-SEO/`,
`../../13-API-DESIGN/`, `../../14-LOGGING/` — the story's corresponding flags all read `N/A`. It edits
Markdown in a scripts directory: no model, endpoint, screen, personal-data path, log line or
public page.

## Architecture Decision

**The rationale splits into its own file; it does not relocate into the operating-rules half.**
Settled at `../../15-DECISIONS/ADR-US002-SPLIT-TARGET-IS-A-BOUND-PATH-02-09-2026.md` <!-- doc-references: template-only -->,
which supersedes the first split record: the rule stands, the **target** moved to a bound path.

The measurement that forced it, reconciling exactly to `docs-length.sh`'s 298:

| Section                                                                       | Counted | Disposition                |
| ----------------------------------------------------------------------------- | ------- | -------------------------- |
| Directory Tree · Scripts · Common Flags · Exit Codes · Reports · Dependencies | 177     | Registers — cannot be cut  |
| _The AI-slop family — why four scripts and not one_                           | 70      | Rationale — must survive   |
| `security.sh` · _Markdown: two limits_ · _Cargo tree_ · TDD bypass            | 46      | The only unprotected prose |
| Preamble                                                                      | 5       | —                          |

**Deleting all 46 unprotected lines and adding the four owed Dependencies rows lands at 256, not 230.** The target is unreachable by deletion alone, which is why the story's approach is
structural rather than editorial.

## Approach

### Not applicable — Database, Service Layer, API, Frontend

This story adds no Python, no template and no component. The four layer sections the template
carries are dropped because the story touches none of them, not to dodge a gate.

### The one lane — documentation

**Step A: capture the baseline before touching anything.** Three measurements, recorded in
`../../18-TESTS/MANUAL/US002-MANUAL-TESTING.md`:

1. `bash code/src/scripts/audits/docs-length.sh --path code/src/scripts/audits --limit 1` — the
   `--limit 1` form is required, because a bare run prints only files at or above 270 and would go
   silent about this file the moment the shrink succeeds.
2. The register counts: 24 scripts, 26 Directory Tree rows, 24 inventory rows, 20 Dependencies rows
   as written; captured 03/11/2026 as 27 · 29 · 27 · 22.
3. `bash code/src/scripts/audits/doc-references.sh` — **the finding identities, not just the
   count**, per `../../15-DECISIONS/archive/ADR-US003-CITATION-GATE-BASELINE-DIFF-02-09-2026.md` <!-- doc-references: template-only -->,
   superseded 30/09/2026 by
   `../../15-DECISIONS/archive/ADR-US003-CITATION-GATE-BASELINE-DIFF-AFTER-TESTS-SPLIT-30-09-2026.md` <!-- doc-references: template-only -->,
   which restates it unchanged but for the manual testing guide's path.
   <!-- UPDATED 30/09/2026: successor added beside the superseded record, which the 18-TESTS split superseded for the manual testing guide's path alone (settled 30/09/2026, 16-sprint-plans grilling round 6 Q17; settled 30/09/2026, 16-sprint-plans grilling round 7 Q18). -->

**Step B: create a **slop-family** sub-folder under `code/src/scripts/audits/` with its `CONTEXT.md` + `CLAUDE.md` pair.**
The rationale lands in that `CONTEXT.md` — a basename `docs-length.sh` measures, unlike a bare
sibling file, which `is_instructional()` would never admit. The whole of `CONTEXT.md:59-146`
moves across intact — the four-scripts-by-input-language argument, the second-axis argument for
`render-slop.sh`, the design-time scope note, and the `slop-allow` annotation table. It carries routing frontmatter, and at ~70 lines is
well inside the 300 limit the gate now genuinely applies to it.

**Step C: leave a route, not a summary.** `CONTEXT.md` keeps roughly four lines naming the family,
its four members and the new file. A summary that restates the argument reintroduces the
duplication the split exists to remove.

**Step D: register the sub-folder.** About four Directory Tree lines — the folder and its pair,
matching how `rules/` and `reports/` are already shown. This is a line the story spends, and it
is counted in the arithmetic below rather than treated as free.

**Step E: route the restatements.** `## Markdown: two limits, two scripts, and the gap that
existed between them` (12 lines) restates `code/docs/DOCUMENTATION-LENGTH.md`; it becomes a
~3-line route. Any passage in `security.sh`, the Cargo-tree section or the TDD bypass that
restates a rule owned elsewhere goes the same way. **Facts with no other home stay.**

**Step F: complete the Dependencies register.** Add rows for the five scripts that have none
(four when written — re-cut 03/11/2026: `dependency-drift.sh`, `dict-discipline.sh`,
`doc-references.sh`, `doctrine-drift.sh`, `story-markers.sh`), so
"every register complete" is decidable rather than asserted.

**Step G: retire the allowance.** `CONTEXT.md:8`'s `docs-length-allow` comment is deleted — the
file no longer needs one. It must not be left asserting 298, nor rewritten to claim a remedy this
story did not use.

**Step H: repoint the eight citations no gate can check.** Four to `_The AI-slop family_`
(`.github/workflows/audit-css-slop.yml:2`, `audit-render-slop.yml:2`, `audit-style-check.yml:2`,
`code/src/scripts/desktop/CONTEXT.md:17`) now point at the new file. Three inside
`code/src/scripts/audits/CLAUDE.md` (`:35`, `:160`, `:168-169`) are re-resolved. The line anchor
at `project-management/src/01-FEATURE-MAPS/MAP-PROGRESSIVE-ENHANCEMENT.md` <!-- doc-references: template-only --> line 476 citing `CONTEXT.md:154` is re-pinned to whatever line the
`css-tokens.sh` inventory row ends up on.

**Step H, re-cut 03/11/2026 (Q1b, Q1c, Q4).** The text above is the plan as written. Re-measured,
Step H is three sets: (1) the section-name citations — the three workflow headers and the
desktop `CONTEXT.md`, now pointing at the new file, and `code/src/scripts/audits/CLAUDE.md` `:35`,
`:107`, `:121`, `:173`, `:181`, re-resolved; (2) every live line anchor into this file, replaced by
section name plus row name rather than re-pinned — MAP-PROGRESSIVE-ENHANCEMENT `:124` and `:477`,
MAP-SCRIPT-GUARDS `:104`, and the `negative-space.sh` row anchor across US008's story, plan,
threat model and assessment plan (story Scenario 7 lists each); (3) the seven baseline findings
citing the superseded bare "SLOP-FAMILY.md", repointed to the pair (story Scenario 8). Dated
history keeps its old anchor. Each site is read before it is edited: a line the grep calls live
can be history in prose.

### The arithmetic, stated so it can be checked

| Step                                        | Δ   | Running |
| ------------------------------------------- | --- | ------- |
| Baseline                                    | —   | **298** |
| B — the rationale leaves                    | −70 | 228     |
| C — the route stub                          | +4  | 232     |
| D — the Directory Tree row for the new file | +1  | 233     |
| F — four owed Dependencies rows             | +4  | 237     |
| E — _Markdown: two limits_ becomes a route  | −9  | 228     |
| G — the allowance comment retired           | 0   | **228** |

**231 against a target of 230, and a gate of 270.** The sub-folder costs three lines more than a
bare file would have — the price of a ceiling a script enforces. Step E takes the last one to three
lines from the remaining unprotected prose in `security.sh` and the Cargo-tree section, which holds
~30. The forward demand is 27, so even at 231 the file keeps 39 lines below the warn tier.

### The re-cut — 03/11/2026, at the build's first step

The table above is the plan as written against 298 and is kept as the record of that reasoning.
Re-measured at `357db65` before the first edit (Q1; captures in
`../../18-TESTS/MANUAL/US002-MANUAL-TESTING.md` → _Before the first edit_):

| Step                                                                                         | Δ   | Running  |
| -------------------------------------------------------------------------------------------- | --- | -------- |
| Baseline, by `docs-length.sh --limit 1`                                                      | —   | **299**  |
| B — the rationale leaves (Q3: the annotation section routes to `VISUAL-DESIGN.md` Section 6) | −70 | 229      |
| C — the route stub                                                                           | +4  | 233      |
| D — the folder and its pair in the Directory Tree                                            | +3  | 236      |
| F — five owed Dependencies rows                                                              | +5  | 241      |
| E — _Markdown: two limits_ (now 7) becomes a route                                           | −4  | 237      |
| E — restatements in `security.sh` and the Cargo section (Q2)                                 | ≥−7 | **≤230** |
| G — the allowance comment retired                                                            | 0   | —        |

**The forward demand is 33, not 27** — eleven audits across ten slices and nine maps, recounted
03/11/2026 (Q1a): the nine of 02/09/2026, all still unbuilt, plus MAP-PIN-DETECT-MOVE S-02
(`image-vulns.sh`) and MAP-SENTENCE-RULES S-03 (a changed-lines prose audit, blocked). Six
conditional rows elsewhere are named in the story and not counted. **At 230 the dry run lands at
263; at 237 it lands at exactly 270 and fails.** Q2's "hold 230" is therefore load-bearing, not
only a discipline: the story's 231–269 band is in practice 231–236, the highest landing from which
33 rows stay under the gate.

<!-- The allowance comment is a whole-line HTML comment, which cloc does not count as code, so
     deleting it changes the counted total by zero. Stated because it looks like a saving. -->

### Phase plan

One phase. The order above is a dependency chain, not a preference: the baseline (A) is
unrecoverable once editing starts, and the repointing (H) cannot be done until the new file exists
(B) and the inventory rows have settled (E, F).

## Key Decisions

| Decision                                          | Chosen                                    | Rejected                            | Why                                                                                               | Reference                                         |
| ------------------------------------------------- | ----------------------------------------- | ----------------------------------- | ------------------------------------------------------------------------------------------------- | ------------------------------------------------- |
| Where the last 26 lines come from                 | Split the rationale into its own file     | Relocate ~26 lines into `CLAUDE.md` | Relocation buys lines without reducing anything, and puts a why in the operating half             | `ADR-US002-REGISTER-SPLITS-RATHER-THAN-RELOCATES` |
| Whether to keep `doctrine-drift.sh` in the flag   | Remove it, record `N/A` with the cause    | Re-scope it as US001 did            | Its scan roots exclude `code/src/scripts/**`; there is no narrowed claim it could answer          | `ADR-US002-BLIND-GATE-LEAVES-THE-FLAG`            |
| How `doc-references.sh` is read                   | Identity diff against a captured baseline | Exit 0                              | The gate is red before the story starts, for 22 findings it does not own                          | `ADR-US003-CITATION-GATE-BASELINE-DIFF`           |
| Whether US002 fills the four owed Dependency rows | Yes                                       | Leave room for them as future work  | "Every register complete" is otherwise undecidable, and the two scenarios contradicted each other | `QA-PLAN-US002` AC-GAP-9                          |
| The `CLAUDE.md` ceiling                           | 200 counted lines                         | The 270 warn tier                   | 270 licenses filling the sibling from 165 to 269 — moving the wall rather than removing it        | `code/docs/DOCUMENTATION-LENGTH.md` Section 6     |

**Settled at a pre-build grilling, 03/11/2026** (Sam, during the US001 build). Recorded here
because the measurements this plan was written against have moved, and the build reads its scope
from this table before the re-cut below runs.

Measured 03/11/2026 on `testing` at `0d32a1d`, against the figures above:

| Fact                                               | Plan / story says         | Measured                                                                                                      |
| -------------------------------------------------- | ------------------------- | ------------------------------------------------------------------------------------------------------------- |
| `code/src/scripts/audits/CONTEXT.md` counted lines | 298                       | 299                                                                                                           |
| Scripts in the folder                              | 24                        | 27                                                                                                            |
| Dependencies rows owed                             | 4                         | 5 — `dependency-drift.sh`, `dict-discipline.sh`, `doc-references.sh`, `doctrine-drift.sh`, `story-markers.sh` |
| Sibling `code/src/scripts/audits/CLAUDE.md`        | 165                       | 178, against the 200 ceiling                                                                                  |
| _Markdown: two limits_ section                     | 12 counted                | 7 — compressed by three registering stories since                                                             |
| Unprotected prose (security, Markdown, Cargo, TDD) | 46                        | 35 (12 + 7 + 12 + 4)                                                                                          |
| `CLAUDE.md` citations into `CONTEXT.md`            | `:35`, `:160`, `:168-169` | `:35`, `:107`, `:121`, `:173`, `:181`                                                                         |
| The arithmetic                                     | ends 228 (prose says 231) | about 237: 299 − 70 + 4 route + 3 folder and pair + 5 rows − 4 Markdown route                                 |
| `docs-length-allow` expiry                         | 01/12/2026                | unchanged — four weeks out                                                                                    |

| Decision                                                | Chosen                                                                                                                                                                | Rejected                                                                                         | Why                                                                                                                                 |
| ------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------- |
| Q1 — the stale figures                                  | Re-cut the story's criteria and this plan's arithmetic at the build's first step, with dated trails; the forward demand ("nine audits, 27 rows") recounted then       | Build against today's figures and amend at the walk; a standalone `02-story-creation` pass first | Scenarios assert "298" and "24 scripts" literally; the US007 precedent re-cuts at the build's first step                            |
| Q2 — the 230 target, now about 7 lines short            | Hold 230 and find the lines in the `security.sh` and Cargo sections, restatements only; fall back to the story's 231–269 band, reason recorded, only if those run out | Take the band up front; lower the bar to under 250                                               | The band is licensed only once restatements genuinely run out — taking it first retires the discipline the target encodes           |
| Q3 — the `slop-allow` annotation section                | Reduce it to a route to `code/docs/VISUAL-DESIGN.md` Section 6, keeping only the scope table that guide lacks                                                         | Move it intact into the new slop-family CONTEXT.md; move it into the new slop-family CLAUDE.md   | It ends "Full rule: VISUAL-DESIGN.md Section 6" — Scenario 4 names that guide as an owner whose restatements become routes          |
| Q4 — the anchor at "MAP-PROGRESSIVE-ENHANCEMENT.md:477" | Drop the line number; keep the section name                                                                                                                           | Re-pin the line; leave it and record a finding                                                   | A section name survives the next registering story; a re-pinned line goes stale again with it                                       |
| Q5 — the story's status                                 | `Blocked` → `Pending` now, through `completion`                                                                                                                       | Wait for US001 to close and SPRINT-02 to open                                                    | The block's stated cause cleared: US007 Accepted, PR #20                                                                            |
| Q1a — the forward demand                                | Eleven audits across ten slices and nine maps, 33 rows; the six conditional rows named, not counted                                                                   | Ten firm audits, 30 rows                                                                         | The blocked prose audit names this file and its 01/12/2026 expiry; a dry run that omits it understates demand already on the record |
| Q1b — line anchors beyond the eight                     | Replace every live anchor into this file with section and row name                                                                                                    | Scope to the eight; record US008's anchors as a finding                                          | Q4's reason holds for every anchor: a re-pinned line goes stale with the next registering story                                     |
| Q1c — the superseded bare-file citations                | Repoint the seven `SLOP-FAMILY.md` findings to the pair                                                                                                               | Leave them red as pre-existing                                                                   | This story owns the design change that orphaned them; they clear from the baseline                                                  |

### Verification corrections, 03/11/2026 (QA triage)

The independent QA pass of 03/11/2026 found three manual-guide checks that cannot pass, or prove
nothing, as written. Each row below is the recorded decision the walker cites when amending that
check; the journey rows themselves are not edited by the build.

| Check     | As written                                   | Corrected to                                                                                                                       | Why                                                                                                                                                                                        | QA finding |
| --------- | -------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------- |
| DRYRUN-01 | 27 rows, nine each, boundary 243             | **33 rows, eleven each, boundary 236** — a landing above 236 would have reached 270                                                | The forward demand was re-cut to 33 at Q1a; a dry run of 27 understates it, and 236 is the highest landing from which 33 rows stay under 270                                               | M-2        |
| BITE-01   | Move `slop-family/CLAUDE.md` aside, unstaged | **Stage the deletion** (`git rm --cached`), then run `docs-pairing.sh`; expect exit 1 naming the missing `CLAUDE.md`, then restore | `docs-pairing.sh` reads the git index, so an unstaged move exits 2 with no finding naming the folder. That unstaged behaviour is filed as a bug at `22`, not fixed in this docs-only story | M-3        |
| BITE-03   | The bare `docs-length.sh` at 270/271         | **`docs-length.sh --since HEAD`**; expect exit 1, the file grown into the warn tier with no dated allowance                        | The bare form only warns ("approaching") and exits 0; the block is the ratchet, and `--since` is the form lefthook and CI run                                                              | L-4        |

## Dependencies

| Story | Relationship               | Detail                                                                                                                                                                                                                          |
| ----- | -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US007 | **Ordering, cross-sprint** | SPRINT-01, built first (settled 07/09/2026). The `**Status:**` vocabulary it makes canonical is the one `register-indexes.sh`'s fixtures — the line of work this story unblocks — are written against. Not a content dependency |
| US001 | Independent                | Shares no file. SPRINT-01 since 07/09/2026 — it lands a sprint **before** this story rather than beside it, and no order between the two is recommended any longer because none is needed                                       |
| US003 | Independent                | **Co-member since 07/09/2026** — SPRINT-02's `Should` stretch, built after this story; the committed `Must` is worked first so an overrun costs the stretch. Its baseline-diff ADR binds this story                             |

<!-- The Dependencies table read, from 02/09/2026 until 07/09/2026:
     "| US001 | Independent | Shares no file. Either order is correct; the sprint plan recommends
     US002 first on blast radius |
      | US003 | Independent | SPRINT-02. Its baseline-diff ADR binds this story |"
     Superseded by the cascade re-plan recorded in the note under the header: US001 is no longer a
     co-member, US003 is, and US007 — cut 07/09/2026 — is the one ordering constraint this story
     acquired. The US003 row's "SPRINT-02" was true on 02/09/2026, false from 05/09/2026 to
     07/09/2026 while US003 sat in SPRINT-03, and true again now; the cell is rewritten because
     "SPRINT-02" alone no longer says the two share a sprint. -->

- **Blocked by:** nothing, on content. Wave 0. **Ordered behind US007** (SPRINT-01) since
  07/09/2026 — see the note under the header; the reason is in
  `../../03-SPRINTS/archive/SPRINT-02.md` → _Dependencies_.

<!-- The bullet read "**Blocked by:** nothing. Wave 0." until 07/09/2026. True of content still;
     the ordering clause is added rather than the bullet replaced, so the wave-0 fact stays
     legible. -->

- **Blocks:** nine audit registrations across eight slices and seven maps — the table in
  `../../02-STORIES/archive/US002.md` <!-- doc-references: template-only --> names each.
- **Can be done now:** in content, yes, in full, once `pm/story-creation` is merged and the
  branch is cut — but **not before US007 has landed**. The ordering above is fixed: the
  `register-indexes.sh` status fixtures this story's line of work unblocks are written against
  whichever `**Status:**` vocabulary is canonical on the day they are written, and starting first
  would build them against the wrong one. An ordering, not a content dependency — US007 writes
  into none of the files this story edits.

<!-- The bullet read "**Can be done now:** yes, in full, once `pm/story-creation` is merged and
     the branch is cut." from 02/09/2026 until 08/09/2026. The cascade of 07/09/2026 added the
     ordering clause to the Blocked-by bullet above and left this one contradicting it; corrected
     08/09/2026 to depend on US007 having landed. -->

- **Known collision:** `project-management/src/01-FEATURE-MAPS/MAP-PROGRESSIVE-ENHANCEMENT.md` <!-- doc-references: template-only --> slice `S-01` owns a correction inside an
  inventory row this story moves. This story settles the row's final text; `S-01` inherits it.

## GDPR

**Not applicable.** The story's `GDPR` flag reads `N/A`. It creates and edits Markdown in a
scripts directory: no field, no store, no code path that could carry personal data, and no data
subject involved. Section dropped rather than filled with "none" per row.

## Security

**Not applicable.** The story's `Security` flag reads `N/A`. **It introduces no mutation**, so the
template's rule that every mutation carries an explicit permission check and ownership
verification has no subject here — there is no endpoint, no state change, no user-supplied ID and
no role boundary. Stated explicitly rather than by deleting the section, because a missing
Security section and a Security section that says "no mutations exist" read very differently.

## Logging & Observability

**Not applicable.** The story's `Logging` flag reads `N/A`. No runtime code, so no log line.

## Performance, Rendering, Responsive & Accessibility

**Not applicable.** No rendered surface. The output is Markdown read in an editor or on a
repository host, neither of which this project ships.

## Implementation Workflows & Standards

### PM workflow chain

`02-story-creation` ✓ → `03-sprint-planning` ✓ → `11-qa-checks` ✓ → `15-decisions` ✓ →
`16-sprint-plans` ✓ → **`17-story-plans` (this document)** → `22-implementation-documentation` →
`23-pr-and-review`.

Gates `04`–`10` and `12`–`14` were skipped on `N/A` flags, each with its reason in the story's
FLAGS table.

### Code workflows invoked

**None.** `19-backend-code`, `20-api-code` and `21-frontend-code` have no subject: the story ships
no Python, no endpoint and no template. This is the only story shape where the code-workflow chain
is legitimately empty, and the sprint plan records the same disposition.

### Standards gates

`docs-length.sh` · `docs-pairing.sh` · `doc-references.sh` (as a diff) · markdown lint and format.
`doctrine-drift.sh` is **declared blind** — its scan roots exclude this tree.

## Testing

**No automated test suite.** The story adds no code path, so there is no unit, integration, API,
contract or browser test to write, and **no coverage figure to report**. `code/docs/TESTING.md`'s
75%/90% floors bind code, and none is added — recorded here rather than left to be inferred as a
pass.

The verification is the audit suite plus a recorded human read-across. The read-across is not a
convenience: three of this story's acceptance criteria are decidable by nothing else.

| Check                           | How                                                                                                          |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| The target is met               | `docs-length.sh --path code/src/scripts/audits --limit 1`                                                    |
| The pair is intact              | `docs-pairing.sh` exits 0                                                                                    |
| No new citation broken          | `doc-references.sh` diffed by identity against Step A's baseline                                             |
| The rationale survived whole    | Human read-across of "code/src/scripts/audits/slop-family/CONTEXT.md" against the three enumerated arguments |
| Each route lands on a real rule | Human read-across — open each route's target and confirm it states the rule                                  |
| The register inventory balances | Before/after counts recorded in `../../18-TESTS/MANUAL/US002-MANUAL-TESTING.md`                                 |
| The forward demand fits         | 33 rows dry-run into the shrunk file; it stays under 270 (27 when written; re-cut 03/11/2026)                |

The rows a person walks for these checks are in `../../18-TESTS/MANUAL/US002-MANUAL-TESTING.md`,
authored from this plan before code (backfilled 30/09/2026) and walked at `22`.

## Documentation Write-Ups (Implementation Records)

Owned by `22-implementation-documentation`, which walks rather than writes this story's manual
guide: `../../18-TESTS/MANUAL/US002-MANUAL-TESTING.md` was authored before code from this plan
(backfilled 30/09/2026), and the walk records in it the baseline, the before/after register
inventory, the relocation-versus-deletion split required by `code/docs/DOCUMENTATION-LENGTH.md`
Section 6, the 33-row dry run (27 when written), and the read-across sign-off.

<!-- 30/09/2026: this section read "This story produces ../18-TESTS/US002-MANUAL-TESTING.md
     carrying ..." until the 18-TESTS folder split into MANUAL/ and AUTOMATED/ and the manual
     guide's authorship moved to 17-story-plans Step 7.2 (../../18-TESTS/CLAUDE.md -> The record
     lifecycle). -->

## CONTEXT.md & Index Updates

- `code/src/scripts/audits/CONTEXT.md` — the Directory Tree gains `slop-family/` and its
  `CONTEXT.md` / `CLAUDE.md` pair; the short route reaches the rationale in the orientation half.
- `code/src/scripts/audits/CLAUDE.md` — re-resolve its three citations into `CONTEXT.md`; do not
  let it absorb content, and confirm it ends at or under 200 counted lines.
- **The Plans Index row is declined, on the record — and since 08/09/2026 nothing asks for it.**
  Until that day `project-management/workflows/17-story-plans/STEPS.md` Step 10.2 required a row
  in `../CONTEXT.md` → _Plans Index_. **That section has never existed, and the
  row was never added.** `CONTEXT.md` is re-included by `copier.yml` <!-- doc-references: template-only --> and therefore **ships**, so an
  instance row naming a `STORY-PLAN-US###` would put a per-project citation in a shipped file —
  the same defect ten feature maps declined for `../../01-FEATURE-MAPS/CONTEXT.md`, and the reason
  that index still reads _"None charted yet"_ against twelve maps. `project-management/src/01-FEATURE-MAPS/MAP-REGISTER-INDEXES.md` <!-- doc-references: template-only --> slice
  `S-01` owns relocating these indexes into seeded files and its `N-003` gate names the
  folder-level index file — "STORY-PLAN-INDEX.md" — specifically. **The decline stands until that
  slice lands.** Step 10.2 was re-pointed on 08/09/2026 at where this plan is indexed today: its
  row in `../../16-SPRINT-PLANS/archive/02-SPRINT-PLAN-02.md` → _Story Plans — the code master_.
- **A new `slop-family/` directory is created**, so both `CONTEXT.md` and `CLAUDE.md` are
  owed and `docs-pairing.sh` must verify the pair. Both files are measured by `docs-length.sh`.

## Deferred Items

- **The `doc-references.sh` repair itself.** Owned by `project-management/src/01-FEATURE-MAPS/MAP-RULE-OWNERSHIP.md` <!-- doc-references: template-only --> slice `S-06` and blocked
  on that map's RESOLVE sitting. This story works around it by diff and does not touch the script.
- **Widening `doctrine-drift.sh`'s scan roots** to include `code/src/scripts`. Same owner, same
  blocker; recorded in `ADR-US002-BLIND-GATE-LEAVES-THE-FLAG` as the condition that retires it.

## Risks

| Risk                                                                                                                                                  | Likelihood | Impact | Mitigation                                                                                  |
| ----------------------------------------------------------------------------------------------------------------------------------------------------- | ---------- | ------ | ------------------------------------------------------------------------------------------- |
| Step E yields fewer lines than the 9 estimated, and the file lands above 230                                                                          | Medium     | Low    | ~30 further unprotected lines remain; and 270 is the gate, 230 the target, per the story    |
| The baseline is captured after the first edit and cannot distinguish new findings                                                                     | Low        | High   | Step A is first in a stated dependency chain, and the QA plan carries it as a separate task |
| The rationale is summarised into the route stub rather than moved                                                                                     | Medium     | Medium | The read-across checks all three arguments survive **in the new file**, not "somewhere"     |
| The four external workflow citations are missed because no gate checks them                                                                           | Medium     | Medium | All eight are enumerated in the story and in Step H; closed by recorded read-across         |
| `project-management/src/01-FEATURE-MAPS/MAP-PROGRESSIVE-ENHANCEMENT.md` <!-- doc-references: template-only --> `S-01` later reverts the inventory row | Low        | Low    | The collision is named in both the story and this plan; `S-01` inherits this story's text   |

## Definition of Done

- [ ] `code/src/scripts/audits/CONTEXT.md` at or under 230 counted lines, measured with `--limit 1`
- [ ] `slop-family/CONTEXT.md` exists, carries the three arguments whole, and is
      registered in the Directory Tree
- [ ] `code/src/scripts/audits/CLAUDE.md` at or under 200 counted lines
- [ ] The Dependencies register carries a row for all 27 scripts (24 when written)
- [ ] The `docs-length-allow` comment is retired
- [ ] All eight inbound citations re-resolved and repointed
- [ ] `docs-length.sh`, `docs-pairing.sh`, markdown lint and format all pass
- [ ] `doc-references.sh` shows no new finding against the recorded baseline
- [ ] `doctrine-drift.sh` recorded `N/A` with its cause — never as a pass
- [ ] `../../18-TESTS/MANUAL/US002-MANUAL-TESTING.md` carries the baseline, the inventory balance, the
      deletion/relocation split and the 33-row dry run
- [ ] A tester other than the author has signed the read-across off
- [ ] Story `**Status:**` moved to `Completed`; this plan's row in
      `../../16-SPRINT-PLANS/archive/02-SPRINT-PLAN-02.md` → _Story Plans — the code master_ mirrors it

<!-- 08/09/2026, later the same day: the two "Plans Index" sites in this plan were rewritten to
     describe what exists. Superseded text, preserved rather than deleted — the CONTEXT.md & Index
     Updates bullet opened "The Plans Index row is declined, on the record.", said that Step 10.2
     "requires a row in" the folder's `CONTEXT.md` → _Plans Index_ and that "That section does not
     exist, and the row is not added", and named the file the `N-003` gate creates,
     "STORY-PLAN-INDEX.md", in backticks; the Definition of Done ended "the Plans Index row
     updated". Why: no Plans Index exists — `../CONTEXT.md` → _The plans index_
     records its absence as a decision — and Step 10.2 stopped asking for the row on 08/09/2026,
     when the `17-story-plans` workflow files and `../CLAUDE.md` were re-pointed at
     where a plan is indexed today: its sprint plan's _Story Plans — the code master_ table. This
     plan's row is in `../../16-SPRINT-PLANS/archive/02-SPRINT-PLAN-02.md`. The decline itself stands and is kept; the
     backticks came off the index filename because the file exists nowhere yet and the citation
     gate reads backticked tokens. -->

<!-- CORRECTED 09/10/2026 after adversarial review: Paired-directory target and its pairing obligations reconciled with the accepted ADR. -->
